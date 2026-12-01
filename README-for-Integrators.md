# aGTM — Data Contract for sGTM & webGTM Integrators

> **Audience:** developers and AI agents building **web GTM** tags/variables/templates or
> **server-side GTM (sGTM)** clients/handlers around aGTM. This document describes the
> **data surface** — what aGTM writes into the global `aGTM` object, what it emits into the
> dataLayer, what it sends to the server, and how you read/set session, consent, and
> attribution data. It is a companion to:
>
> - [`README.md`](README.md) — end-user setup / CMP list / config reference
> - [`README-for-Developers.md`](README-for-Developers.md) — internal workings, extending the library (call graphs: [`ARCHITECTURE.md`](ARCHITECTURE.md))
> - [`SESSION-REDESIGN.md`](SESSION-REDESIGN.md) — architectural rationale for the v1.5 session/consent model
> - [`PRIVACY-DATAFLOW.md`](PRIVACY-DATAFLOW.md) — the same surface seen from the outside:
>   which request goes where, under which setting, before or after the consent decision
>
> **Version:** aGTM 1.5 · **Scope:** the public runtime contract only (no internal server API specifics).

---

## Table of Contents

1. [Mental model — who writes, who reads](#1-mental-model--who-writes-who-reads)
2. [The `aGTM` global at a glance](#2-the-agtm-global-at-a-glance)
3. [`aGTM.d` — runtime data reference](#3-agtmd--runtime-data-reference)
4. [Reading aGTM data in webGTM and sGTM](#4-reading-agtm-data-in-webgtm-and-sgtm)
5. [Session data](#5-session-data)
   - [Bot-check verdict](#5b-bot-check-verdict)
6. [Consent data — reading and setting](#6-consent-data--reading-and-setting)
7. [Sources & Attribution](#7-sources--attribution)
8. [DataLayer events the client observes](#8-datalayer-events-the-client-observes)
9. [Sending events & POST transport (webGTM → sGTM)](#9-sending-events--post-transport-webgtm--sgtm)
10. [The sGTM side — endpoints aGTM talks to](#10-the-sgtm-side--endpoints-agtm-talks-to)
11. [Cheat sheet](#11-cheat-sheet)

---

## 1. Mental model — who writes, who reads

aGTM sits between the page, the CMP, Google Tag Manager, and your server-side GTM Client.
There are **three data channels** you will integrate against:

| Channel | Direction | What flows | Who reads it |
|---|---|---|---|
| **The `aGTM` object** (`window.aGTM`) | in-browser, synchronous | session, consent, attribution, event log | **webGTM** via JavaScript Variables |
| **The dataLayer** (`window[aGTM.c.gdl]`) | in-browser, event-driven | lifecycle events (`aGTM_ready`, `aGTM_consent_update`), replayed user events, per-event `aGTMparams`/`aGTMconsent` | **webGTM** via triggers/variables |
| **HTTP POST** | browser → server | events (`_post`), consent diffs (`/aGTMconsent`) | **sGTM** endpoints/handlers |

Two producers feed session/attribution data **into** aGTM:

- **The sGTM Client** injects `aGTM.f.config({ session: {…} })` into the `/aGTM.js` response. This is
  how `sid`, `uid`, GA4 IDs, server-known `consent`, `source`, and `attribution` reach the browser
  **without any client-side fetch**. See [§5](#5-session-data) and [§7](#7-sources--attribution).
- **The CMP** (via the `cmp/cc_<name>.js` `consent_check` function) writes the live consent state
  into `aGTM.d.consent`. See [§6](#6-consent-data--reading-and-setting).

**Golden rule for reading:** everything under `aGTM.d.*` is written by the library, may be absent
on standalone setups, and must be **defensively accessed** (see [§4](#4-reading-agtm-data-in-webgtm-and-sgtm)).

---

## 2. The `aGTM` global at a glance

`window.aGTM` has a fixed set of namespaces. Integrators read from `aGTM.d` and (rarely) call
functions on `aGTM.f`. Never mutate `aGTM.d` directly — go through the documented `aGTM.f.*` entry points.

| Namespace | Purpose | You interact with it… |
|---|---|---|
| `aGTM.c` | **Config** — everything passed to `aGTM.f.config()` | write once at setup (integration code), then read-only |
| `aGTM.d` | **Runtime data** — session, consent, attribution, queues, counters | **read** from webGTM JS Variables |
| `aGTM.f` | **Functions** — the API surface (`fire`, `run_cc`, `config`, `resolveAttribution`, …) | **call** the documented entry points |
| `aGTM.l` | **Log array** — encoded log lines (decode with `aGTM_debug.js`) | debugging only |
| `aGTM.n` | Internal name fragments (anti-adblock string splitting) | do not touch |

---

## 3. `aGTM.d` — runtime data reference

These are the keys initialized by `aGTM.f.objinit()` plus those populated at runtime. **This is the
authoritative shape** an integrator can rely on.

| Key | Type | Written by | Meaning |
|---|---|---|---|
| `aGTM.d.version` | string | objinit | Library version (e.g. `"1.5"`) |
| `aGTM.d.session` | object | `config()` from `cfg.session` | Session & user data from the sGTM Client (`{}` if none). See [§5](#5-session-data). |
| `aGTM.d.session_status` | string | `config()` / `run_cc()` | Consent-sync lifecycle. See [§6 lifecycle](#session_status-lifecycle). |
| `aGTM.d.consent` | object | CMP `consent_check` / preset | Current consent state. `.gtmConsent` gates GTM injection. See [§6](#6-consent-data--reading-and-setting). |
| `aGTM.d.consent_hash` | string | `run_cc()` | Serialized consent at the **last successful** consent-store POST (diff gate). |
| `aGTM.d.last_consent_hash` | string | `run_cc()` | Serialized consent from the **previous** `run_cc()` (event/callback gate). |
| `aGTM.d.consent_store_try` | object | `run_cc()` | Retry budget of the consent-store POST: `{hash, n, busy}` — 3 POSTs per consent state, none in parallel for the same state; a 4xx other than 408/429, and 501, ends it after one POST. |
| `aGTM.d.attribution` | object | `config()` via `resolveAttribution` | Keyed-by-method attribution (`{}` if none). See [§7](#7-sources--attribution). |
| `aGTM.d.bot` | object | `config()` from `cfg.bot` | Bot-check verdict from the sGTM Client (`{}` if the check is off). See [§5b](#5b-bot-check-verdict). |
| `aGTM.d.f` | array | `fire()` / `inject()` | Queue of events fired **before** consent; handed to GTM once as `hastyEvents` in `aGTM_ready`. Not replayed by itself — see [§8](#agtm_ready--gtm-was-injected). |
| `aGTM.d.dl` | array | `fire()` | Internal log of the events `aGTM.f.fire()` actually dispatched, including `_noDLPush` events — events still waiting in `aGTM.d.f` are not in it. |
| `aGTM.d.init` | boolean | `inject()` | `true` once `inject()` has run the GTM load (container script injected, or the lifecycle run without a container). |
| `aGTM.d.config` | boolean | `config()` | `true` once config has been applied. |
| `aGTM.d.is_iframe` | boolean | objinit | `true` if the page runs inside an iframe. |
| `aGTM.d.gtmLoaded` | array | `config()`/`gtm_load` | Container IDs aGTM has run `gtm_load` for. Since v1.5 the entry is written *before* the script tag is inserted, so it records the attempt rather than a confirmed injection — and a container-less instance records the literal `'no_gtm_id'` (see *lifecycle without a container*). |
| `aGTM.d.timer` | object | listeners/polls | Active `setInterval` handles (`consent`, `consent_poll`). |
| `aGTM.d.errors` | array | `jserrors()` | Messages of captured JavaScript errors (not capped; also carried in `aGTM_ready`). |

> **Do not** read `aGTM.d.f`/`aGTM.d.dl` to drive tags directly — use the [DL-Repeat engine](README-for-Developers.md#dl-repeat--late-enrichment-agtmfdlrepeat) or your own code reading `aGTM_ready`'s `hastyEvents`. `aGTM.d.dl` contains **only** events that went through `aGTM.f.fire()` (raw `dataLayer.push` never enters it).

---

## 4. Reading aGTM data in webGTM and sGTM

### webGTM — the "JavaScript Variable" pattern

The simplest and preferred way to expose any `aGTM.d.*` value to your tags is a GTM **JavaScript
Variable** (dot-path), or a **Custom JavaScript Variable** with a defensive guard. Because
`aGTM.d.*` can be absent on a standalone or degraded setup, **always defensive-check**:

```javascript
// Custom JavaScript Variable — affiliate source (empty string if unavailable)
function() {
  return (window.aGTM && aGTM.d && aGTM.d.session && aGTM.d.session.source) || '';
}
```

```javascript
// Custom JavaScript Variable — attribution last-touch source
function() {
  var a = window.aGTM && aGTM.d && aGTM.d.attribution && aGTM.d.attribution.last_touch;
  return a ? a.sou : '';
}
```

Plain **"JavaScript Variable"** (not custom) also works for simple dot paths like
`aGTM.d.session.ga4sid` or `aGTM.d.session_status`, but returns `undefined` when any hop is missing —
prefer the defensive Custom JavaScript Variable if a tag branches on the value.

### sGTM — you are the *producer*, not the reader

On the server side you are almost always the **sGTM Client** that **writes** `cfg.session` into the
`/aGTM.js` response (session, consent, source, attribution) and that **implements the endpoints**
aGTM POSTs to. You do not read `aGTM.d` server-side — the browser object doesn't exist there. See
[§10](#10-the-sgtm-side--endpoints-agtm-talks-to) for the endpoint contracts, and [§5](#5-session-data)
for the `cfg.session` shape you emit.

---

## 5. Session data

### What it is

`aGTM.d.session` is a verbatim deep-copy of whatever the sGTM Client injected as `cfg.session`.
The library **stores every field as-is** and branches only on a few known ones. This means you can
add custom fields to `cfg.session` server-side and read them in webGTM without any library change.

### The `cfg.session` shape (produced by the sGTM Client)

```javascript
aGTM.f.config({
  session: {
    sid:     's-abc',                          // session ID
    uid:     'C.…',                            // user ID (C.* = cookie user, F.* = server-side fingerprint id)
    ga4sid:  '17163412742',                    // GA4-compatible session ID → use as GA4 `sid`
    muidga4: 'ga4.e739429c6b5210.6c68813e',    // GA4-compatible user ID → GA4 `cid`, only with GA consent
    vct:     3,                                // requests within this session (Session API "counter"), NOT visits — server-side auto-denial input
    sessionCount: 2,                           // visits across sessions
    source:  'it_webgains',                    // flat affiliate source (last-cookie-wins) — see §7
    consent: { /* see §6 preset */ },          // optional server-known consent → synchronous GTM injection
    attribution: { /* see §7 */ }              // optional keyed-by-method attribution
    // …any extra field is copied verbatim into aGTM.d.session
  }
});
```

The preset is **accepted** when `cfg.session` is an object carrying at least one of `sid`, `consent`,
`attribution`, or a **non-empty** `source`. That last rule matters: even a degraded server response
that only carries an affiliate `source` still populates `aGTM.d.session.source` for webGTM.

### Recognized session fields

| Field | Type | Description |
|---|---|---|
| `sid` | string | Session ID. Included in the consent-store POST. Not required for the preset gate. |
| `uid` | string | User ID. Prefix `C.*` marks a stable cookie user (the cookie carries it); `F.*` is the server-side fingerprint id of a visitor without such a cookie — not stored in a cookie, not unique per visitor, and never given a stored consent preset. Included in the consent-store POST; the library adopts a `C.*` value returned by the server. |
| `ga4sid` | string | GA4-compatible session ID — usable **as-is** for the GA4 `sid` parameter. |
| `muidga4` | string | GA4-compatible user ID — usable **as-is** for the GA4 `cid` parameter. Derived by the Session API from the user ID: with a `C.*` cookie it stays linkable for the cookie's lifetime (up to 365 days), with a fingerprint id it changes daily. Send it to Google **only with GA consent**; without it, use an id that is random per session and has no link to the user (the Session API's `uidga4`, where your API returns it). |
| `vct` | number | The Session API's `counter` under its aGTM name: requests **within the current session**, not visits. Consumed **server-side** (auto-denial decision); no client-side branch. |
| `ret` | boolean | `vct > 0` — not the first request of this session. Drives the server-side consent auto-denial. |
| `sst` | boolean | Always `true` — marks the session block as server-set. |
| `created` | number | Unix seconds — when the current session record was created. |
| `lastInteraction` | number | Unix seconds — last interaction recorded for this session. |
| `pvCount` | number | Pageviews counted in the current session. |
| `eventCount` | number | Events counted in the current session. |
| `sessionCount` | number | **Visit** counter across sessions — this, not `vct`, is what "returning visitor, nth visit" means. |
| `source` | string | Flat affiliate source (last-cookie-wins). See [§7](#7-sources--attribution). |
| `consent` | object | Server-known consent. If valid, seeds `aGTM.d.consent` and triggers **synchronous** GTM injection. See [§6](#preset-consent-returning-visitors). |
| `attribution` | object | Keyed-by-method attribution object. Re-activates the library's HYBRID merge. See [§7](#7-sources--attribution). |
| *(any)* | * | Stored verbatim in `aGTM.d.session`. |

### Reading session data in webGTM

```javascript
aGTM.d.session.sid        // session ID
aGTM.d.session.uid        // user ID
aGTM.d.session.ga4sid       // → GA4 `sid`
aGTM.d.session.muidga4      // → GA4 `cid` (only with GA consent)
aGTM.d.session.source       // affiliate source
aGTM.d.session.sessionCount // visit count (NOT vct — see the table above)
aGTM.d.session_status       // lifecycle (see §6)
```

Wrap each in the [defensive JS Variable pattern](#webgtm--the-javascript-variable-pattern).

---

## 5b. Bot-check verdict

`aGTM.d.bot` carries the verdict of the sGTM Client's optional bot check (an
`api4filter`-style service). It is a deep-copy of `cfg.bot` and is `{}` when the
check is off, not exposed (`botCheckExpose`), or the page is a foreign (cross-site)
embed. A filter that did not answer usably gives `band: "unknown"` with a `reason`
(see below), not `{}`.

**You only ever see a verdict as a non-blocked visitor.** A definitive bot is
answered with HTTP 403 and never receives the library at all, so `aGTM.d.bot`
exists exclusively in the "clean or borderline" case. Its purpose is *marking*,
not blocking: a borderline visitor (e.g. a request from an ASN with a bot-pool
reputation) is served normally, and you decide in webGTM what to do with that —
typically a `traffic_type` dimension towards GA4.

| Field | Type | Meaning |
|---|---|---|
| `isBot` | boolean | The definitive verdict. Under the Client's default `block` mode this is effectively always `false` in the browser (see above); under `mark` nothing is blocked, so `true` can and does appear. |
| `score` | number | 0–100 integer. Higher = more suspicious. Never blocks on its own. **The field can be absent** — a value the filter sent outside 0–100 is a contract violation and is dropped rather than clamped, so `score` missing is not the same as `score: 0`. |
| `band` | string | `"clean"`, `"suspicious"` or `"bot"` from the filter; `"bot"` holds exactly when `isBot === true`. Two values the Client itself can produce: **`"unknown"`** — the filter did not answer usably, i.e. an outage, *not* a clean visitor (see `reason`); and **`"other"`** — the filter sent something outside the vocabulary the Client knows, which means the service contract has moved. Branch on all of them, not just `"bot"`. |
| `primarySignal` | string | Category of the highest-scoring signal, e.g. `"asn_spam"`, `"known_bot"`. Absent when nothing triggered, `"other"` when the service sent an unknown category. |
| `signals` | array | One entry per evaluated signal: `{type, category, score, confirmed?}`. Empty array when nothing triggered; capped at 10 entries. |
| `mode` | string | `"block"` or `"mark"` — what the Client does with a positive verdict. Under `"mark"` it reports but never blocks, so `isBot: true` legitimately appears in the browser. |
| `reason` | string | Only alongside `band: "unknown"`: `"no_answer"`, `"bad_answer"` or `"no_client_ip"`. The three call for different responses — a filter outage is not an IP-header problem. |

`category` is a stable, language-neutral key — branch on it rather than on any
display text.

```javascript
// webGTM JS Variable — "traffic type" dimension
function() {
  var b = (window.aGTM && aGTM.d && aGTM.d.bot) || {};
  // Handle the non-verdict cases FIRST. Without these lines a filter outage —
  // or a vocabulary change at the service — answers 'regular' for 100% of
  // traffic and looks exactly like a healthy day.
  if (b.band === 'unknown') return 'unknown';   // outage; b.reason says which kind
  if (b.band === 'other') return 'other';       // service sent an unknown value
  if (b.band === 'bot') return 'bot';
  if (b.primarySignal === 'asn_spam') return 'spam';
  return 'regular';
}
```

> **Measuring it:** `aGTM.d.bot` is written while `/aGTM.js` executes, i.e. before
> any consent decision, so the value exists for every visitor. Whether your
> analytics sees all of them depends on what carries it out: a consent-gated GTM
> tag only fires after the CMP is answered, which most non-human traffic never
> does. A consent-free sender (a cookieless analytics call in the page, or a
> container configured `noConsent`) closes that gap.

> **Not forwarded on purpose:** each signal's `detail` block (ASN number, ASN
> org, unique-IP and request counts) stays server-side. Those are tenant-wide
> aggregates about *other* visitors' traffic and have no business being readable
> by every script on the page. If you need them, read them in sGTM, not here.

---

## 6. Consent data — reading and setting

### The consent object (`aGTM.d.consent`)

Written by the CMP-specific `consent_check` (from `cmp/cc_<name>.js`) and/or a preset. Canonical shape:

| Field | Type | Meaning |
|---|---|---|
| `hasResponse` | boolean | `true` once the CMP (or preset) has produced a decision. |
| `services` | string | Granted services, comma-wrapped, e.g. `,ga4,gads,` (order as the CMP reports it; compare by membership, not by string). |
| `purposes` | string | Granted purposes, comma-wrapped, e.g. `,analytics,`. |
| `vendors` | string | Granted vendors, comma-wrapped. |
| `consent_id` | string | CMP-issued consent ID (CCM19/Cookiebot/Sourcepoint/…). A new value = a real re-consent event. |
| `serviceIDs` | string | CMP-specific service IDs (e.g. CCM19). |
| `feedback` | string | Human-readable note from the CMP path. |
| `gtmConsent` | boolean | **Derived.** `true` ⇒ aGTM injects GTM. Computed from `gtmServices`/`gtmPurposes`/`gtmVendors` config vs. the granted values. |
| `blocked` | boolean | **Optional, server-set.** Fallback for `gtmConsent` when service checks fail (used by server-side auto-denial). |

> `gtmConsent` is the single boolean that governs whether GTM loads. `services`/`purposes`/`vendors`
> are the raw grant strings — use `aGTM.f.chelp(requirement, granted)` semantics (comma-membership)
> if a tag needs to check a specific service itself.

### Reading consent in webGTM

Two ways, pick per need:

1. **From the object** (any time after `run_cc`):

   ```javascript
   function() {
     var c = window.aGTM && aGTM.d && aGTM.d.consent;
     return c ? !!c.gtmConsent : false;   // GTM-load decision
   }
   ```

2. **From the dataLayer** — every aGTM lifecycle event carries a snapshot under `aGTMconsent`
   (see [§8](#8-datalayer-events-the-client-observes)). Trigger on `aGTM_ready` /
   `aGTM_consent_update` and read `{{DLV - aGTMconsent.services}}` etc. This is the recommended way to
   **react to consent changes** because it is event-driven.

### `session_status` lifecycle

`aGTM.d.session_status` tells you *where in the consent-sync lifecycle* the visitor is. Branch on it
to distinguish a fresh visitor from a returning one with cached consent.

| Value | Meaning |
|---|---|
| `""` | No `cfg.session` supplied and no consent-store exchange yet (initial / standalone). |
| `"preset"` | `cfg.session` accepted but no usable consent block — the CMP path runs normally. |
| `"preset_with_consent"` | `cfg.session.consent` was valid and seeded; `call_cc()` runs synchronously at the end of `config()`. GTM injects on this tick if a `consent_check` is already defined and the preset satisfies the consent condition — **not** for the Client's auto-denial preset (`services: ",aGTMconsent,"`), where the CMP is asked first for ~1.5 s. |
| `"synced"` | The current decision was POSTed to `consent_store_url` and the server answered 2xx. Usually lasts only until the next `run_cc()` (the poll, every `consent_poll_ms`), which turns it into `"confirmed"`. |
| `"confirmed"` | The current decision equals the last state the store has (it matched the preset, or was synced earlier on this page) — no POST needed. Also set when the server-side auto-denial stood because the CMP gave no decision (`services: ",aGTMconsent,"`) — check that before treating it as consent. |

### Preset consent (returning visitors)

When the sGTM Client injects a **valid** `cfg.session.consent`
(`hasResponse === true` AND `typeof services === 'string'`), the library:

1. deep-copies it into `aGTM.d.consent`,
2. seeds `aGTM.d.consent_hash` via `aGTM.f.consent_serialize()`,
3. sets `session_status = 'preset_with_consent'`,
4. calls `aGTM.f.call_cc()` **synchronously at the end of `config()`** → GTM injects immediately,
   **without** waiting for the live CMP — provided a `consent_check` is already defined and the preset
   satisfies the consent condition. Exception: the Client's auto-denial preset (`services: ",aGTMconsent,"`)
   does not inject on this tick; the CMP is asked first for ~1.5 s.

> ⚠️ **Integration prerequisite (Consent Mode v2).** Because GTM injects under the *cached* consent
> before the live CMP responds, a later correction arrives via the `aGTM_consent_update` event. **All
> tags must be gated through Google Consent Mode v2 / consent signals** so a later update actually
> changes tag behavior (drop the hit, redact PII, ping-mode). Tags with a hard-coded "fire if service
> X granted" trigger will mis-fire during the preset window. To opt out, don't ship preset consent.
> Full rationale: [`README-for-Developers.md` §Integration prerequisite](README-for-Developers.md#integration-prerequisite--consent-mode-v2--consent-signals).

### Setting / updating consent

There are four ways consent gets **set** in aGTM. Pick by where the signal originates:

#### a) The CMP does it (normal path)

The `cmp/cc_<name>.js` file's `consent_check(action)` reads the live CMP state and writes
`aGTM.d.consent`. You don't call anything — aGTM polls (`consent_listener`, every 500 ms by default)
or listens (`useListener: true`) and runs `run_cc('init')` → injects GTM once `gtmConsent` is true.

#### b) Tell aGTM a consent-relevant event happened (`consent_events`)

If your CMP pushes a specific dataLayer/`fire()` event when the user decides, configure:

```javascript
aGTM.f.config({
  consent_events: 'cmpEvent[userChoiceType:useraction],cmpUpdate'
});
```

Any matching event passing through `aGTM.f.fire()` triggers `run_cc('update')` — aGTM re-reads the
CMP state and, if it changed, updates `aGTM.d.consent`, emits `aGTM_consent_update`, and (if
configured) POSTs the diff. Bracket syntax lets you require an attribute value:
`cmpEvent[userChoiceType:useraction]` fires only when `event=='cmpEvent'` **and**
`userChoiceType=='useraction'`.

#### c) Force a re-read manually

From your own CMP callback (any time):

```javascript
aGTM.f.run_cc('update');   // re-read CMP → update aGTM.d.consent → emit/diff if changed
// or, for the initial decision:
aGTM.f.call_cc();          // run_cc('init') → inject GTM if granted
```

Most CMPs emit updates via **direct `dataLayer.push()`** (bypassing `fire()`), so aGTM also runs an
**adaptive poll** (`start_consent_poll`, default every `consent_poll_ms = 2000` ms) that calls
`run_cc('update')` for you — but **only when `consent_store_url` is set** (otherwise there's nothing to
push), `consent_poll_ms > 0` **and `useListener` is off**. With `useListener: true` (or `cmp: 'none'`)
there is no poll at all — call `aGTM.f.run_cc('update')` from your CMP callback. Set
`consent_poll_ms = 0` to disable and drive updates manually via (c).

#### d) Bypass the consent gate for a single event (`_noConsent`)

For functional/legal events that must fire regardless of consent, set `_noConsent: true` on the event
(see [§9](#9-sending-events--post-transport-webgtm--sgtm)). This does **not** change `aGTM.d.consent`;
it only lets that one event through the gate.

### What happens when consent changes (the diff/store flow)

At the end of **every** successful `run_cc()` (both `init` and `update`):

1. `new_hash = aGTM.f.consent_serialize(aGTM.d.consent)` — stable, sorted serialization that
   **excludes** `gtmConsent`, `blocked`, and empty/null values.
2. If `consent_store_url` is set **and** `new_hash !== aGTM.d.consent_hash` → POST
   `{ uid, sid, consent: <without gtmConsent/blocked/empty> }` to `consent_store_url`. On 2xx:
   `consent_hash = new_hash`, `session_status = 'synced'`. On non-2xx: hash unchanged → retried on the
   next tick — **3 POSTs per consent state at most** (a return to an earlier state re-arms it), and
   none for the same state while one is still in flight. A 4xx other than 408/429, and 501, is
   final: no retry. Giving up is logged once as
   `e_consent_store_gave_up`. `/aGTMconsent` answers with the Session API's real status (not a constant 200)
   and logs a refused write at `warn` (a `404` for an `F.*` fingerprint uid also carries
   `x-agtm-consent: not-persisted-fingerprint`). For a cookie-bound `C.*` uid a `404` "no active session" is
   healed server-side (session GET — which, per the api4sgtm maintainer, starts a new session — plus one rewrite).
3. If the hash matches: `session_status = 'confirmed'` (no POST).

The `aGTM_consent_update` dataLayer event + `consent_callback` are gated on `last_consent_hash`, so a
stable poll tick emits nothing — you only see real state changes.

```javascript
// React to consent changes in the browser:
aGTM.f.consent_callback = function(action) {   // action: 'init' | 'update'
  // aGTM.d.consent is current here
};
```

---

## 7. Sources & Attribution

Two related but distinct pieces of data, both produced server-side by the sGTM Client and injected
via `cfg.session`:

### a) Flat affiliate source — `aGTM.d.session.source`

A single last-cookie-wins string (e.g. `"it_webgains"`), captured by the Sources API and passed
through verbatim. Read it with a plain JS Variable — no attribution machinery involved:

```javascript
function() { return (window.aGTM && aGTM.d && aGTM.d.session && aGTM.d.session.source) || ''; }
```

### b) Structured attribution — `aGTM.d.attribution[method]`

When the sGTM Client requests attribution, `cfg.session.attribution` arrives keyed by method, e.g.
`{ last_touch: { sou:'google', … } }`. At the end of `config()`, the library resolves **each** present
method through `aGTM.f.resolveAttribution(method)` (a **HYBRID merge**) and stores the result on
`aGTM.d.attribution[method]`.

**Available methods** (whichever the Client requested): `last_touch`, `first_touch`, `last_click`,
`first_click`, `last_non_direct_click`.

**Resolved fields per method** (this is exactly what `resolveAttribution` returns):

| Field | Source priority | Notes |
|---|---|---|
| `sou` | URL `utm_source` → API → `""` | source |
| `cam` | URL `utm_campaign` → API → `""` | campaign |
| `med` | URL `utm_medium` → API → `""` | medium |
| `camid` | URL `utm_id` → API → `""` | campaign ID (string) |
| `cli` | first click-ID param value → API → `""` | scans `gclid, fbclid, msclkid, ttclid, gbraid, wbraid` (first match wins) |
| `clp` | name of the matched click-ID param → API → `""` | e.g. `gclid` |
| `cls` | derived from `clp` → API → `""` | `gclid/gbraid/wbraid`→`Google Ads`, `fbclid`→`Meta`, `msclkid`→`Microsoft Ads`, `ttclid`→`TikTok Ads` |
| `sre` | `document.referrer` → API → `""` | referrer of the current page view — on a follow-up page of the session that is your own previous page, which then replaces the session's referrer from the API |
| `afs` | **API only** | Affiliate Source (last-cookie-wins, user-scoped, server-persisted) |
| `lcs` | **API only** | last click source across sessions |
| `fss` | **API only** | first session source ever for this user |

**Why HYBRID:** the server-side attribution data can be slightly stale (backend propagation lag). The
**current page's URL is always freshest**, so URL wins for browser-derivable fields; the API fills
cross-session memory the URL can't provide (`afs`/`lcs`/`fss`). **Caveat:** `afs`/`lcs`/`fss` have no
URL fallback and can lag on the very first request of a new session's source.

**Reading attribution in webGTM:**

```javascript
function() {
  var a = window.aGTM && aGTM.d && aGTM.d.attribution && aGTM.d.attribution.last_touch;
  return a ? a.sou : '';
}
```

`aGTM.d.attribution` is `{}` when no preset is supplied — **always defensive-check**.

**Standalone (no sGTM Client):** call `aGTM.f.resolveAttribution('any-name')` directly to build a
URL-only attribution view from the current page (source/medium/campaign/click-IDs), even without any
API data. `aGTM.f.parseUrlParams(qs)` is the exposed ES5 query-string helper it uses.

> **SPA note:** attribution reflects the **session source** captured at the `/aGTM.js` request. SPA
> virtual pageviews mid-session are not re-captured in v1.5.

---

## 8. DataLayer events the client observes

aGTM pushes these into `window[aGTM.c.gdl]` (default `dataLayer`). webGTM triggers/variables key off them.

### `aGTM_ready` — GTM was injected

Fired **once per page**, with the first container that loads (or once without a container). If a
`noConsent` container is configured, that one `aGTM_ready` is usually pushed before the consent decision
(a visitor who has already decided can get it after the decision — see README §gtm → noConsent) —
consent-gated containers then see the same event later, with `aGTMconsent.hasResponse` still `false`. Read
the current state from `aGTM_consent_update` / `aGTM.d.consent`, not from `aGTM_ready`. Carries the
queued pre-consent events and a small library-state object:

```javascript
{
  event: 'aGTM_ready',
  aGTMts: 1714900000000,
  aGTMconsent: { hasResponse:true, services:',ga4,', gtmConsent:true, … },  // consent snapshot
  aGTM: {
    version: '1.5',
    is_iframe: false,
    hastyEvents: [ /* events fired before consent (the queue aGTM.d.f) */ ],
    errors: [ /* messages of captured JavaScript errors */ ]
  }
}
```

`hastyEvents` is the queue (`aGTM.d.f`). **Nothing replays it by itself:** use the GTM tag
**"aGTM - DL Repeat"** (its default source is `aGTM.d.f`) or your own code reading `aGTM.hastyEvents`.
Without one of them, events fired before consent never reach the dataLayer — and a parked `_post`
event is never sent.

> **`noConsent` containers** receive `aGTM_ready` **before** any consent decision — `aGTMconsent.hasResponse`
> may be `false`. Don't use them for anything requiring consent.

### `aGTM_consent_update` — consent changed after load

Emitted from `run_cc('update')` **only when the consent hash changed** (so the adaptive poll doesn't
flood the dataLayer):

```javascript
{
  event: 'aGTM_consent_update',
  aGTMts: 1714900005000,
  aGTMconsent: { hasResponse:true, services:',ga4,gads,', gtmConsent:true, … }
}
```

Use this as the **trigger for consent-aware re-evaluation** — e.g. update Consent Mode signals, unblock
previously-denied tags.

### Per-event enrichment on user events

Events dispatched through `aGTM.f.fire()` (non-`aGTM*`) get a deep copy of the final event object
attached as **`aGTMparams`** before the dataLayer push, so GTM variables can read individual fields
from `{{DLV - aGTMparams.<field>}}` without dataLayer-scoping surprises.

---

## 9. Sending events & POST transport (webGTM → sGTM)

`aGTM.f.fire(obj)` is the **single entry point** for all page/user events. It handles consent gating,
queuing, dataLayer push, and optional direct HTTP POST to your sGTM endpoint. Never call
`sendnaus()` directly.

```javascript
aGTM.f.fire({ event: 'purchase', revenue: 99.90 });
```

### Event properties you can set

| Property | Type | Effect |
|---|---|---|
| `event` | string | Event name. If it starts with `aGTM`, the consent gate is bypassed (internal lifecycle event). |
| `_noConsent` | boolean | `true` bypasses the consent gate — pushed to dataLayer and POSTed immediately, no consent wait. The flag stays visible in the dataLayer event. |
| `_post` | boolean \| object | `true` = POST with global `transport_*` defaults. Object `{ url, enc, salt, consent }` overrides per event. POST respects the consent gate unless `_noConsent` is also set: an event parked before consent is POSTed only if it is replayed through `fire()` later (DL-Repeat tag). |
| `_noDLPush` | boolean | `true` skips the GTM dataLayer push (no `sendnaus`/`iFrameFire`). Event is still logged in `aGTM.d.dl`/`aGTM.l`, POST still fires, `sendnaus_callback` still runs. |
| `_post_sent` | boolean | If already `true`, the POST step is skipped (dedup guard; set by aGTM after sending). |

**Do not set** `aGTMts` or `eventModel` yourself — their presence makes `fire()` skip the event
(loop/ping guards).

**Sending events out of an iFrame?** The "aGTM iFrame Support" tag in the top frame filters
the message before it reaches `fire()`, and it filters by **namespace, not by a list of
flags**:

- **Every key with a leading `_` is dropped.** That covers `_post`, `_post_sent` and
  `_noDLPush` always, and `_noConsent` unless the operator switched on "Allow `_noConsent`
  from iFrames" (off by default) — but it equally covers *your own* fields. Do not use a
  `_` prefix for payload you need on the other side.
- Every key starting with `gtm.` is dropped, as are `aGTMts`, `aGTMparams`, `aGTMchk`,
  `aGTMdl` and `eventModel` (they are GTM's or the library's own control fields).
- Event names starting with `aGTM`, `gtm.`, `aDOMready`/`vDOMready` or
  `aPAGEready`/`vPAGEready` are rejected outright.
- The top frame must allow-list your iFrame's hostname, otherwise nothing arrives at all.

Everything else passes through unchanged. Note that values the top frame reads from its own
dataLayer ("dataLayer Variables" in the tag) are still overwritten by a key of the same name
in your message — the additional parameters configured in the tag are not.

### POST transport contract

Global defaults:

```javascript
aGTM.f.config({
  transport_url:  'https://sgtm.example.com/collect',
  transport_enc:  true,   // Base64 + Caesar-shift obfuscation (NOT real crypto)
  transport_salt: 42
});
```

POST body shape your sGTM endpoint must decode:

```jsonc
// plain (enc:false)
{ "e": { "event": "purchase", "revenue": 99.9, "…": "…" } }
// obfuscated (enc:true) — same Base64+Caesar as the aEvents tag
{ "q": "<obfuscated string>" }
```

`transport_enc` only takes effect with a salt ≥ 1 (`_post.salt`, `transport_salt` or `session_salt`);
without one the body is sent as plain `{"e":…}`.

`_post_sent: true` is set on the event after sending; the webGTM Community Tag checks this flag and
**skips its own `sendPixel`** to avoid double-sending during replay.

### Google-independent tracking

Combine the three flags to send an event **only to your server**, never to the Google dataLayer:

```javascript
aGTM.f.fire({
  event: 'purchase', revenue: 99.90,
  _noConsent: true,   // don't wait for consent
  _noDLPush:  true,   // skip GTM dataLayer
  _post: { url: 'https://your-server.example.com/ae' }
});
```

---

## 10. The sGTM side — endpoints aGTM talks to

If you build the server-side counterpart, these are the two browser→server contracts. Only the
**browser-observable** surface is documented here — how you persist, store, or resolve the data behind
the endpoint is your implementation's concern.

### Producing `cfg.session` on `/aGTM.js`

Your `/aGTM.js` handler serves the library **and** injects an `aGTM.f.config({ session: {…} })` call
(or merges into the integrator's config) carrying `sid`, `uid`, GA4 IDs, optional `consent`, `source`,
and `attribution`. Shape: [§5](#5-session-data). When you serve the library, also auto-fill
`consent_store_url` browser-side from `document.currentScript.src`: the sGTM Client replaces everything
from `/aGTM.js` on by `/aGTMconsent`, so a reverse-proxy prefix is kept. (It sets nothing for a
cross-site embed or when its consent-store route is off.)

### The consent-store endpoint (`/aGTMconsent`)

aGTM POSTs a consent diff whenever the CMP state changes:

```jsonc
POST <consent_store_url>
Content-Type: text/plain;charset=UTF-8      // sent with credentials (withCredentials)
{ "e": {                              // the payload is wrapped in "e" (xsend envelope)
  "uid": "<user id>",                 // from aGTM.d.session.uid, if present
  "sid": "<session id>",              // from aGTM.d.session.sid, if present
  "consent": {                        // blacklist: no gtmConsent/blocked; empty values are omitted, not sent as ""
    "hasResponse": true,
    "services": ",ga4,gads,",
    "purposes": ",analytics,",
    "feedback": "…"
  }
} }
```

**Transport (v1.5, F-160).** The body is JSON but declared `text/plain`, and the request carries
credentials. That keeps it a CORS *simple request* — no OPTIONS preflight — when the endpoint sits on
another origin than the page (typically a sibling subdomain), and it lets your user-id cookie travel.
For your endpoint that means:

- **Read the body as text and `JSON.parse` it**; do not rely on the Content-Type (a framework JSON
  parser that keys on `application/json`, such as Express `json()`, sees an empty body).
- **Cross-origin, answer with the exact origin**: `Access-Control-Allow-Origin: <the request Origin>`
  plus `Access-Control-Allow-Credentials: true`, and `Vary: Origin`. A wildcard `*` is not allowed with
  credentials — the browser hides the response, the library sees status 0, sends the POST at most three
  times and never reaches `synced`. Allow only origins you operate.
- **Refuse cross-site writes**: CORS only governs reading. A foreign page can still deliver this POST
  (`mode: 'no-cors'`), with the visitor's cookie if it is `SameSite=None`. The sGTM Client answers a
  request marked `Sec-Fetch-Site: cross-site` from an origin outside its allow-list with `403` before
  reading the body (F-238); do the same. This only works if every proxy in front of the endpoint
  passes `Sec-Fetch-Site` through — test it with a cross-site request through the real proxy.

Handler responsibilities (the parts the **library** observes or depends on):

- Persist the consent however your session store works (the payload uses **full-replace** semantics —
  same blacklist as the diff hash, so the record can be replaced wholesale).
- Respond `{ ok: true }` (or `204`) on success, and a **non-2xx** status when the consent was not
  stored: only then does the library keep its diff hash and retry (3 POSTs per consent state at
  most; a 4xx other than 408/429, and 501, counts as final and is not retried — answer 5xx for a
  transient failure). A backend that answers 2xx on failure switches that retry off — which is exactly what
  the sGTM Client did before v1.5 (F-236). If your backend re-issues the user ID, you may return
  `{ ok:true, uid:"…" }`; the library adopts a returned `uid` into `aGTM.d.session.uid` **only when it
  starts with literal `C.`** (an upgrade marker — the library never downgrades an already-upgraded ID
  to an echoed fallback).
  The sGTM Client mints a `C.*` only when the consent grants its configured cookie requirement
  (*Consent Service / Purpose / Vendor*). With all three empty it mints nothing and answers with
  `x-agtm-uid-cookie: no-consent-requirement` — if `aGTM.d.session.uid` never turns `C.*` after a
  consent, check that header first (F-165).
- **Obfuscated bodies** (`{"q":"…"}`, i.e. `consent_store_enc:true`) require a symmetric server-side
  decoder. It is not part of v1.5 — the reference handler responds `501` and stores nothing, so the
  option silently disables consent persistence. Keep `consent_store_enc` off until full-stack
  encryption support ships. Note the payload transform is Base64 + Caesar shift (`aGTM.f.enc`) —
  obfuscation, not encryption.

### The `gtm.js` request: `uidc` (v1.5)

When the served config carries `uidc` (the aGTM Client sets it from *Consent Service / Purpose /
Vendor*, see README §uidc), every `gtm.js` request aGTM makes to a configured `gtmURL` ends in
`&uidc=1` or `&uidc=0`. It answers one question for the container that serves `gtm.js` — typically a
GTM Client with a user-ID template — which otherwise has no consent signal on that request: *is the
consent requirement for the user-ID cookie granted?*

- `1`: the consent the library holds grants the requirement (literal match of one name, as the aGTM
  Client does it).
- `0`: not granted, no decision yet (a `noConsent` container loading before the banner), or the aGTM
  Client's auto-denial.
- **missing**: no requirement configured, *Cookie Mode: Never*, or no `gtmURL` set (the library then
  loads Google's `gtm.js` without it) — treat it as **not granted**.
- ⚠️ If `gtmURL` points at Google's address (the aGTM Client pre-fills *GTM Container URL* with it),
  Google receives the parameter too. Enter your own server-side URL or clear that column.
- **A snapshot** at the moment of the request. A later decision on the same page does not update
  it, so use it for this request only and never store it for later hits.

---

## 11. Cheat sheet

**Read in webGTM (all defensive):**

```javascript
aGTM.d.session.sid / .uid / .ga4sid / .muidga4 / .source   // session & IDs
aGTM.d.session.sessionCount / .pvCount / .eventCount        // Session API counters (vct = requests, NOT visits)
aGTM.d.session_status                                       // "", preset, preset_with_consent, synced, confirmed
aGTM.d.consent.gtmConsent                                   // GTM-load decision (boolean)
aGTM.d.consent.services / .purposes / .vendors              // grant strings (comma-wrapped)
aGTM.d.attribution.<method>.sou / .cam / .med / …           // structured attribution
aGTM.d.bot.band / .score / .primarySignal                   // bot-check verdict (marking, never blocking)
```

**React in webGTM (dataLayer triggers):**

```
aGTM_ready            → once per page, first container; hastyEvents = queued pre-consent events
                        (replayed only by the "aGTM - DL Repeat" tag or your own code);
                        aGTMconsent may predate the decision (noConsent container)
aGTM_consent_update   → consent changed; re-evaluate Consent Mode signals
{{DLV - aGTMconsent.*}} / {{DLV - aGTMparams.*}}   → per-event snapshots
```

**Set/update consent:**

```javascript
aGTM.f.config({ consent_events: 'cmpUpdate' });   // auto-trigger on a fire() event — part of your one config() call; a second config() is ignored
aGTM.f.run_cc('update');                          // manual re-read
aGTM.f.call_cc();                                 // initial decision → inject
aGTM.f.fire({ event:'x', _noConsent:true });      // bypass gate for one event
```

**Send to your server:**

```javascript
aGTM.f.fire({ event:'purchase', revenue:99.9, _post:true });                 // POST + dataLayer
aGTM.f.fire({ event:'purchase', _noConsent:true, _noDLPush:true, _post:{…}}); // server-only
```

**Always guard `aGTM.d.*` reads** — it can be `{}`/absent on standalone or degraded setups.

---

**License:** Apache 2.0 · **Repository:** <https://github.com/Andiministrator/aGTM> · **Author:** Andi Petzoldt
</content>
</invoke>
