# aGTM Client into Server-Side Google Tag Manager

**An Client Template for the server-side Google Tag Manager**
This guide explains how to use the aGTM Client inside a Server-Side Google Tag Manager container.

> Answering a privacy review? Every request this Client makes — bot check, Session API,
> Sources API, the user-id cookie, what the response publishes into the page — is listed
> with its trigger, recipient, governing field, delivered default and consent timing in
> [PRIVACY-DATAFLOW.md](../PRIVACY-DATAFLOW.md).

## Table of Contents

- [What is it for? - General Information](#what-is-it-for----general-information)
- [How it works](#how-it-works)
- [Requirements](#requirements)
- [Usage](#usage)
- [Configuration Options](#configuration-options)
  - [Server-Side Session](#server-side-session)
  - [Sources API](#sources-api)
  - [POST Transport](#post-transport)
- [Testing](#testing)
- [Contact and more Information](#contact-and-more-information)
- [Changelog](#changelog)

---

## What is it for? – General Information

The **aGTM Client** is part of the [aGTM project](https://github.com/Andiministrator/aGTM), a flexible and privacy-focused enhancement layer for Google Tag Manager.
It provides advanced functionality like consent-aware tracking, tag queuing, auto-events and cross-tag communication.

The **server-side client** allows easy integration of aGTM into server-side GTM containers (ssGTM), enabling reliable communication between client-side GTM and the server.

For full context of the aGTM ecosystem, visit the [aGTM README](https://github.com/Andiministrator/aGTM/blob/main/README.md).

## How it works

1. A lightweight script is loaded on the client via your `<head>` tag.
2. This script communicates with your server-side GTM endpoint.
3. The aGTM client in your sGTM instance parses and handles incoming requests.
4. Events are processed and forwarded to other tags (e.g., GA4, custom endpoints).

More details on the internal data structure and behavior can be found in the [aGTM Documentation](https://github.com/Andiministrator/aGTM).

## Requirements

- A working [Server-Side Google Tag Manager setup](https://developers.google.com/tag-platform/tag-manager/server-side).
- The aGTM Client template (`template.tpl`) imported into your ssGTM container.
- A domain/subdomain set up to serve the ssGTM (e.g., `https://sgtm.yourdomain.com`).
- The Implementation Code script must be embedded on your website (see next section).

---

## Usage

### 1. Embed the aGTM Script on your Website

Insert the following into your site’s `<head>`:

```html
<script>
(function(){
  var src='https://sgtm.yourdomain.com/aGTM.js?id=GTM-XYZ123';
  var d='doc',f='ref',l='loc',s=document.createElement('script');
  s.src=src+'&c='+btoa(JSON.stringify({u:window[l+'ation'].href,r:window[d+'ument'][f+'errer']}));
  document.head.appendChild(s);
})();
</script>
```

Replace:
- `sgtm.yourdomain.com` with your sGTM endpoint.
- `GTM-XYZ123` with a GTM ID that is listed in the Client's container table (or leave it empty, keeping `?id=`). An `?id=` that matches no row is not answered by the Client at all — see *GTM Container Setup*.

The sGTM Client reads the `c` parameter (Base64-encoded JSON with current URL and referrer) server-side, fetches session data, and appends `aGTM.f.config({...}); aGTM.f.init();` to the returned JavaScript. **No separate config or init call is needed** in your integration code.

### 2. Import the Client Template

- Open your sGTM container.
- Go to Templates > Clients.
- Import template.tpl.

### 3. Create and Configure a New Client

- Go to Clients > New and select the aGTM template.
- Set the GTM ID to match the one from your embed code.
- Save and publish the client.

### 4. Three checks — two before publishing, one right after

1. **Consent requirement for the user-ID cookie:** fill in *Consent Service* (usually your CMP's analytics service), exactly as it appears in `aGTM.d.consent.services` (case-sensitive). Left empty, no user-ID cookie is created.
2. **Site on another domain than the sGTM host?** Put its hosts into *Additional CORS Origins*. Same registrable domain (`www.` / `rp.`) needs nothing (with *Cookie Domain* left on `auto`).
3. **Does your proxy pass `Sec-Fetch-Site` through?** After publishing, run (with a browser user agent — some CDNs block curl's default):
   `curl -s -o /dev/null -D - -A '<browser UA>' -H 'Sec-Fetch-Site: cross-site' -H 'Sec-Fetch-Mode: cors' -H 'Origin: https://evil.example' -H 'Referer: https://evil.example/' 'https://<sgtm-host>/aGTM.js?id=<GTM-ID>'`
   Expected: `x-agtm-preset: withheld-cross-site`. Without that header the cross-site protection is silently off — fix the proxy.
   First check that the response carries `x-agtm-version`, though. If it does not, the request never reached the aGTM Client (wrong path, or an `id` that is not in the container table) — that is not a proxy problem.

Public bodies, or a strict reading of the ePrivacy rules: untick *Allow server-side fingerprint as fallback user ID* (on by default) — it derives a user ID from IP and browser signals before any consent. Know the cost: the user-ID cookie is only ever minted from a fingerprint ID, so without it no visitor gets a user-ID cookie, a session preset or a stored consent — even after consenting.

---

## Configuration Options ⚙

The aGTM client in sGTM provides some different configuration areas to control its behavior.
This documentationis structured like the sections from the sGTM Config Dialog and the containing options.

**Minimal Configuration:**
You'll need at least one entry for the GTM Container Setup.
And if you set the Consent Check to "Yes" you'll need to select a CMP in Consent Check and at least one Consent Check Condition for the Google Tag Manager to fire.

### GTM Container Setup

**"Fire only GTM container matching the ID in URL"** decides what the `?id=` parameter does
to the table below:

- **unchecked (default):** `?id=` only has to name a container from the table; then every
  container configured in the table is served. This is the setting you want when one
  request should load several containers.
- **checked:** `?id=` additionally *filters* the table — only the container whose ID matches
  is served. A request that carries no `?id=` at all then matches nothing and loads no
  container; the Client writes a warning to the server console when that happens.

In **both** settings an `?id=` that matches no row of the table is not answered by this Client
at all (server console: `✗ No matching GTM ID`): sGTM answers it like any request no Client claims, no library
loads and the response carries none of the `x-agtm-*` headers. An empty `?id=` skips this check.

You need to configurate one or more clientside GTM Containers. There are 5 columns per container:

- **GTM Container ID**
  The ID of the clientside GTM Container, e.g.: `GTM-XYZ123`.
  You can use GTM variables here. So you could configure a variable for the URL Query Parameter `id` to send the GTM Container ID with the URL of the integration code, e.g.: `https://ssgtm.yourdomain.com/aGTM.js?id=GTM-XYZ123`
- **Consent Check**
  If you set this to `Yes`, the clientside GTM will only fire, if the user has given a consent to fire the GTM.
- **URL Parameters**
  Which parameters of the `/aGTM.js` request are appended to this container's URL — the
  way you load a specific GTM *environment*. Three fixed options, and the column also
  accepts a **variable**:

  | Option | Appended to the container URL |
  |---|---|
  | `no` (default) | nothing |
  | `env from URL` | `gtm_auth`, `gtm_preview` and `gtm_cookies_win` from the request, if present |
  | `all from URL` | every query parameter except the ones aGTM owns (`id`, `c`, `l`) |
  | *a variable* | if it resolves to none of the three above, **its value IS the parameter string** |

  So with `env from URL` on the container, an integration code pointing at
  `…/aGTM.js?id=GTM-XYZ123&gtm_auth=ABC123xyz&gtm_preview=env-1&gtm_cookies_win=x` loads
  that container's `env-1` environment. For a fixed string instead, point the column at a
  **Constant** variable holding e.g. `&gtm_auth=ABC123xyz&gtm_preview=env-1` — a leading
  `?`/`&` is optional. There is deliberately no second column: one field carries both the
  choice and, in that case, the value.

  Guardrails, because that value goes verbatim into the address the page loads GTM from:

  - A resolved value is **refused whole** — with the reason on the server console — when it
    is no `k=v` parameter string, when it sets one of aGTM's own parameters (`id` selects the
    container, `c` carries the page payload, `l` names the dataLayer), or when it is longer
    than 1000 characters. A renamed or failing variable would otherwise change which
    environment loads without leaving a trace anywhere. **Refused means the *live* container
    loads** — not that nothing happens.
  - An **empty** value means "not configured" and appends nothing; that is what an
    untouched row looks like, so it is not reported as an error.
  - Values taken from the request are URL-encoded, so a parameter cannot smuggle in further
    parameters. A parameter the caller repeated (`?a=1&a=2`) is reproduced in full rather
    than guessed at. Repetitions are capped at 10 and the whole string at 1000 characters —
    a parameter is dropped whole rather than cut in half, and the three `env` parameters are
    all-or-nothing (a request carrying `gtm_preview` without `gtm_auth` is one GTM answers
    with a stub, so half a set is worse than none).

  `all from URL` forwards whatever a caller puts in the URL into the address the page loads
  GTM from — prefer `env from URL` unless you need it.
- **Container URL**
  You can use this option to overwrite the Standard GTM URL (`https://www.googletagmanager.com/gtm.js`) with your own Container URL.
  New rows are pre-filled with Google's URL. Whatever the column holds is handed to the library as `gtmURL` — including Google's URL — and that decides where the `uidc` parameter goes (see *[Consent Service / Purpose / Vendor](#consent-service--purpose--vendor)*). An empty column loads from Google's URL without `uidc`.
- **Comment**
  Free text. Only for you — e.g. to tell several containers apart.

**One row per container.** If two rows end up with the same container ID — typically
because the ID column is a variable and two rows resolve to the same value at request
time — the row **with** *Consent Check* wins, and it wins as a whole: its *URL Parameters*
and *Container URL* apply, nothing of the other row is merged in. Between two rows with the
same *Consent Check* setting the later one wins. Either way the server console gets a `warn`
line `✗ GTM container listed more than once …` naming the ID and which row was dropped.
Up to v1.5 development the last row always won, so a row without *Consent Check* could
silently replace the one that gated the container. **Careful with the `noConsent` CMP loader:**
if a gated row resolves to the same ID as the container that loads your CMP, that container now
waits for consent — the CMP never loads and no decision can be made. Give it an ID that cannot
collide.

### Consent Check

Here you need to specify which Consent Tool you use and under what conditions the GTM should fire.

#### Used CMP

Select the Consent Tool what you use. The Client embeds the matching `consent_check` into `/aGTM.js`.

**Custom CMP Check / Your Code for CMP Check:** for a CMP without a built-in check choose *Not set / Custom*,
tick *Custom CMP Check* and paste your `aGTM.f.consent_check = function(action){…}` into the code field
(ES5). It must fill `aGTM.d.consent.purposes` / `services` / `vendors` as comma-wrapped strings, set
`hasResponse = true` once the visitor has decided and return `true` (`false` while no decision exists) —
see `cmp/README-cmp.md`. The code is used only while *Used CMP* is *Not set / Custom*. The delivered
default is a placeholder that reports a decision with empty lists, so containers with *Consent Check* =
yes stay unloaded until you replace it. The code is inserted verbatim — a syntax error breaks the whole
`/aGTM.js` script.

#### Consent Check Conditions

Defines what has to be granted before aGTM loads GTM. Depending on which CMP you selected, it provides
the given consent for Purposes, Services and/or Vendors. You can say here that GTM should only fire if
the user consented to the category "Statistics" — and (in addition) to the specific service
"Google Tag Manager".

- **Type**
  Select what you want to check (e.g. Services).
- **Value**
  The Value (String/Text) the selected Type has to contain (e.g. ",Google Tag Manager,").

> **An empty table means no GTM at all (changed in v1.5).** With no row, aGTM loads no container —
> the gate is closed, not open. Up to v1.4 the opposite applied: the check passed for every visitor
> and GTM loaded even after *Deny all*, and since this table **ships empty**, that was the delivered
> default. If you deliberately want no consent gate, tick *Load GTM without any consent gate* below;
> leaving the form blank no longer expresses it. See *When aGTM loads GTM without a consent decision*
> in the main [README](../README.md#consent-handling).

Four things decide whether this table actually closes the gate:

1. **Type** — pick the one your CMP adapter really fills; not every adapter fills all three
   (*purposes* only: cookiebot, onetrust, orestbida, shopify, clickskeks · *services* only: ccm19,
   shopware6, acris, perspectivefunnel · *purposes* + *vendors*: consentmanager, sourcepoint).
   A type your adapter never fills means GTM never loads at all.
2. **Value** — the exact string the CMP emits (Cookiebot: the keys of `Cookiebot.consent`, e.g.
   `statistics`; CCM19: the embedding name from the CCM19 backend), not a free-text label.
   **Two very different jobs — pick deliberately.** If this table is meant to *gate* (no GTM unless the
   visitor agreed to something), **do not name the essential/necessary category**: many CMPs report it even
   after *Deny all*, which leaves the gate open just as an empty table does. If instead you deliberately load
   GTM as an **essential service** — regardless of what the visitor chooses, but only once a choice exists
   — then the non-selectable category is exactly the right entry, and the table means *wait for a decision*
   rather than *wait for a yes*. That is a legitimate setup: it keeps tags from firing against a
   default-denied consent state, which is what happens when GTM loads before the banner is
   answered. It only holds as far as the CMP adapter does — the table is never consulted until
   the adapter reports a decision, so "wait for a decision" is that adapter's promise, not the
   table's (see `cmp/README-cmp.md`).
3. **One row per type** — put several requirements comma-separated into a single value; they are
   combined with AND. Up to v1.4 a second row of the same type silently overwrote the first: the
   gate that ran was weaker than the one on screen, and nothing said so. As of v1.5 the values are
   **merged**, so an older configuration that still carries such a pair now requires **both** — and
   the Client writes one `warn` line per affected type, with the resulting value:

   ```
   ✗ Consent condition type listed more than once - the values are combined with AND,
     which is STRICTER than before v1.5. Merge them into a single comma-separated row:
     gtmServices = ga4,meta
   ```

   That is the line to look for if GTM stopped loading after the update. Merge the rows into one
   and it goes away.

   The *Type* column also carries `isUnique`, so a **new** duplicate cannot be entered. That is the
   UI half only, and it cannot replace the merge: the column accepts a **variable**, so two rows can
   still resolve to the same type at request time without the UI ever seeing it.

   > **Not verified against the GTM UI:** we have not tested what `isUnique` does to a
   > configuration that *already* contains a duplicate — whether GTM merely refuses the next new
   > row, or flags the stored configuration when you open or save it. If you carry such a pair,
   > merge the rows **before** re-importing the template, and you never find out. Tell us if you
   > hit it and this paragraph gets replaced by a fact.

   Rows that cannot carry a requirement are refused rather than written, each with its own `warn`
   line naming the type: a value that is not a string (a variable resolving to a number would break
   the consent check for every visitor), a type outside the six known keys, and a row that adds
   nothing — empty, blank, or a repetition of a value already required. Values are normalised, so a
   stray trailing comma or surrounding spaces cannot turn into a requirement nobody can satisfy.
4. **Scope** — three states, and they are not symmetric:
   - **Empty (the delivered default):** no GTM for anybody, on either path. The library
     refuses before the auto-denial fallback is ever reached.
   - **Empty + the opt-out below:** GTM loads for everybody, and
     *[Load GTM even under server-side auto-denial](#load-gtm-even-under-server-side-auto-denial-auto_deny_load_gtm)*
     becomes powerless too — the granted result is decided before it is consulted.
   - **Filled:** this table gates the normal CMP path (a visitor who actually decided),
     while the auto-denial path is governed by that checkbox. Only here are the two an AND
     over two different visitor populations.

Accept the configuration like this: click *Deny all*, then read `aGTM.d.consent.gtmConsent` in the
browser console — it must be `false`.

#### Load GTM without any consent gate (`allow_empty_consent_conditions`)

Checkbox, default **off**. Restores the pre-v1.5 behaviour for an *empty* condition table: GTM loads
regardless of what the CMP reports. Only tick it if you deliberately run no consent gate — a container
that carries nothing requiring consent, for example — and note the reason somewhere, because the
setting is indistinguishable from an oversight later.

It cannot weaken a gate you did configure: with at least one row in the table above, the checkbox has
no effect at all. It reaches the library as `allowEmptyConsentConditions: true`, and only ever as
`true` — a container that never saw this field keeps the safe default.

**If GTM stopped loading after the v1.5 update, this is not the fix.** The cause is almost always a
condition table that was empty all along and was silently passing everybody through. aGTM writes one
log entry (`m_consent_no_conditions`) when it closes the gate for that reason — visible in the aGTM
Inspector or via `aGTM_debug.js`.

#### Advanced CMP Settings

This options are more for experts, e.g. if a seperate Consent Event has to be send.

- **Use Event Listener (instead of a Timer)** (`useListener`, default off): aGTM then runs no
  consent poll of its own — your CMP's event listener has to call `aGTM.f.call_cc()` (returns `true`
  once the consent info could be read). With it on, the Client builds no server-side auto-denial
  (see *Server-Side Session*, step 5). Leave it off unless you know you need it.
- **Consent update events** (`consent_events`, default empty): comma-separated event names that make
  aGTM run the consent check again, e.g. `cmpEvent,cmpUpdate`; `cmpEvent[attr:value]` only when the
  event's `attr` equals `value`, `cmpEvent[attr]` when `attr` exists. Only events that go through
  `aGTM.f.fire()` count — an event your CMP pushes straight into the dataLayer is not seen. With
  *Enable Consent Store route* on, the library also polls the CMP every 2 seconds, so the field is
  usually not needed.

#### ⚠ No effect – do not use (`ck_consent`)

The table *Consent-based GTM URL Parameter Handling* has no effect: the library does not read
`ckPurposes` / `ckServices` / `ckVendors` and never appends a `ck` parameter to `gtm.js`. It is kept
only so existing configurations survive a re-import. Which consent allows the user-ID cookie is set
in *[Consent Service / Purpose / Vendor](#consent-service--purpose--vendor)*.

### aGTM Options

#### Fire GTM dataLayer Event "aPageview"

If ticked, aGTM pushes one dataLayer event `aPageview` per page load, directly after `aGTM_ready` and `gtm.js` when the first GTM container loads. It is not queued for consent: if a container with *Consent Check* = no loads before the decision, `aPageview` is pushed at that moment.

#### Send Virtual Pageviews

If ticked, aGTM sends virtual pageviews (as Event "vPageview", with `oldURL`, `newURL`, `newTitle`) if the URL changes (HistoryChange), but the page doesn't reload. These events go through `aGTM.f.fire()` and therefore wait for consent.

#### Fire GTM dataLayer Event "vPageview" (deprecated)

Fires the same one-time pageview event as *aPageview* under the older name `vPageview`. Keep it only for
containers whose triggers still listen to `vPageview`. *Send Virtual Pageviews* uses the same event
name, so with both ticked a `vPageview` trigger fires for both.

#### Fire GTM dataLayer Events "aDOMready" and "aPAGEready"

If ticked, aGTM pushes the dataLayer events `aDOMready` (DOM content loaded) and `aPAGEready` (page fully loaded), once per page each. They are only generated once GTM is injected after consent — then right away if the DOM/page is already loaded — so their timing is the injection, not the real DOM-ready.

#### Send a dataLayer Event ("aGTM_consent") for Consent Data

If ticked (default off), aGTM pushes one `aGTM_consent` event carrying the consent object
(`aGTMconsent`) after injection, once the consent info is available (library option `sendConsentEvent`).

#### Capture JavaScript errors as "exception" events

Ticked by default. aGTM turns JavaScript errors of the page into `exception` dataLayer events —
message, script URL, line/column and `navigator` details (`appVersion` is effectively the
User-Agent). Capture starts with the library; the events wait for consent — with one exception: `aGTM_ready` carries the queued events (`hastyEvents`) and every error message (`aGTM.errors`, not capped), and a `noConsent` container usually receives it before the decision (F-253). Untick to
install no error listener at all (library option `jsErrors: false`). A container saved before this
field existed keeps it on.

### Other aGTM Settings

You'll find different configuration options here:

#### Name of GTM Datalayer

If you need a diffrenet name (as "dataLayer") for the GTM Datalayer, you can specify the Datalayer Name here.

#### Action for dataLayer.push Hook

The dataLayer.push function is the connection from the dataLayer Array to the Google Tag Manager. If this function is changed, the connection can be lost. With this feature you can decide, what to do in this case.

Every option except "Do Nothing" pushes an `exception` event once per page. Its `fct_hook_src` names the script that replaced the function (URL without query string; `inline` for an inline script of the page, empty if unknown). "Use" and "Restore" cut the hooking script off from the dataLayer — it then no longer sees aGTM's events.

#### Client Detection (Fingerprint & Bot Check)

- **Client IP Address** (`client_ip`): the visitor IP for the fingerprint and the bot check. Use the same
  variable as in your `serverside_fingerprint` template, taken from a trusted header (see
  *[Fingerprint Allowed](#fingerprint-allowed)*). Left empty, the Client falls back to `getRemoteAddress()`.
- **sGTM Hostname (for Fingerprint)** (`sgtm_host`): part of the fingerprint; must match the value in your
  `serverside_fingerprint` template.
- **Enable Bot Check** (default off) + **API URL for Bot Check**: on every `/aGTM.js` request the Client sends a
  GET to `{URL}/{base64url of {"UserAgent":…,"ClientIP":…}}` and reads `isBot` (true/false) from the JSON
  body, whatever the HTTP status. The response to the visitor waits for it, up to 5 seconds. With the
  checkbox on and no URL, nothing is checked (warn line per request). No answer, a failed call or no
  boolean `isBot` serves the visitor normally (verdict `band: 'unknown'`).
- **Bot Check Mode** (`botCheckMode`): `block` (default) — a bot gets 403 and no library; so does every request
  for which no client IP can be determined. `mark` — nothing is blocked; the verdict goes to the browser
  (`aGTM.d.bot`) and the Client writes a `warn` line per detected bot. A blocked visitor is invisible
  (no library, no `aGTM.d.bot`), so on an existing site run `mark` first, count
  `aGTM.d.bot.isBot === true` for a while, then switch to `block`. Under `mark` bots run through the
  whole pipeline (session record, cookie, Sources POST, GTM). A consent-gated tag only counts visitors
  who answered the CMP — measure with a consent-free sender or the `warn` lines.
- **Pass the verdict to the browser (aGTM.d.bot)** (`botCheckExpose`, default on): the verdict of a served
  visitor becomes `aGTM.d.bot` — `isBot`, `score`, `band`, `primarySignal`, `signals[]` (`{type, category,
  score, confirmed}`), `mode`, and for a missing verdict `reason` (`no_answer`, `bad_answer`,
  `no_client_ip`). Any other field of the answer is dropped. `aGTM.d` is readable by every script on the
  page and is written before any consent decision — untick it for filtering without publishing the
  classification (then `mark` has no visible effect in the browser).
- **Block these ASNs** (`asn_block`): see *[Server-Side Session](#server-side-session)*, step 0. Works
  without *Enable Bot Check*.

#### Nonce Value (for Content Security Policy)

Only for a **fixed** nonce. The Client sees nothing but the request for `/aGTM.js`: a nonce
that your site generates per page view is in none of its headers, so a GTM variable cannot
read it here — and a wrong nonce on the GTM `<script>` tag gets it blocked.

**Per-page-view nonce (the usual CSP):** leave this field empty and pass the nonce on in the
loader. Since v1.5 aGTM takes the nonce of the `<script>` element that loaded it and sets it on
every script it injects (GTM, CMP check):

```html
<script nonce="PAGE_NONCE">
(function(){
  var src='https://sgtm.yourdomain.com/aGTM.js?id=GTM-XYZ123';
  var d='doc',f='ref',l='loc',s=document.createElement('script'),me=document.currentScript;
  s.src=src+'&c='+btoa(JSON.stringify({u:window[l+'ation'].href,r:window[d+'ument'][f+'errer']}));
  if (me && me.nonce) s.nonce=me.nonce;
  document.head.appendChild(s);
})();
</script>
```

A policy with `'strict-dynamic'` additionally allows **external** scripts (with `src`) that a
nonce-carrying script adds, without a nonce on them. It does **not** cover inline scripts
added at runtime — aGTM's inline GTM code (`gtmJS`) or GTM's Custom HTML tags still need the
nonce. Pass the nonce on in the loader as above in either case. A value in this field wins
over the loader's nonce.

#### aGTM Debug Mode

If this is ticked, this Client writes its debug log. It also sets the library's `debug` flag — whose
only effect in the library is that it ignores the opt-out (`aGTMoptout`) — but never for a visitor
the Client sees as opted out. It sees an objection only as a cookie under the registrable domain
of its own host, or as `?aGTMoptout` in the page URL passed in `?c=`: a Client on another
registrable domain, or a host-only cookie written by a library before v1.5, is not seen, and then
the library gets `debug` and ignores the objection. Do not tick it on a live site.

---

### Server-Side Session

The aGTM sGTM Client Template (v1.5 redesign, Phase 1) handles session management entirely server-side via a **single Session API call**. The earlier two-step presession + session model has been collapsed. When a browser requests `/aGTM.js`, the sGTM client:

0. **ASN block list** (`asn_block`, empty = off): if the visitor's network — header `X-Geo-ASN`, fallback `x-geoip-asn` — is on the list, returns 403 without a library (header `x-agtm-block: asn`) and stops, before the bot check. Applies to `/aGTM.js` only, not to the consent POST. Entries one per line or separated by commas/semicolons, `AS` prefix optional, words that are not an ASN are skipped — but a bare number in such a comment counts as an ASN; an entry with no ASN is announced in `x-agtm-asn-ignored`. Meant for rotating cloud scraper pools that carry no bot string. The gateway must set the header from the visitor's address and overwrite a value the visitor sends; check that a visitor cannot choose that address (on the measured setup a forged `X-Forwarded-For` had no effect through the CDN, but did on the directly called sGTM host). A missing header blocks nobody. Cloud and CDN networks also carry VPN exits and privacy relays — list only networks without real visitors.
1. Bot check (only with *Enable Bot Check* and a URL, see *[Client Detection](#client-detection-fingerprint--bot-check)*): with *Bot Check Mode* `block` (default) a bot — and any request without a resolvable client IP — gets 403 and no library; with `mark` it is served and the verdict goes to `aGTM.d.bot` (unless *Pass the verdict to the browser* is off).
   **Opt-out:** with the `aGTMoptout` cookie (or `?aGTMoptout=1` on the page that loads the library) the Client stops here: it serves the library without session data, calls neither the Session API nor the Sources API, sets no user-ID cookie and deletes one that already exists — independent of *Delete Cookie if Consent is denied*. The bot check above still runs, and so does the code under *Enable Pre-aGTM Init Script* (it is prepended to the served script either way — assess it on its own). Details: [README §Optout](../README.md#optout).
2. Resolves a user ID: existing cookie wins; otherwise a server-side fingerprint (`F$1$tenant$<hash>.<date>`). That uid is the Session API key, so consent persisted under it is found on the next load. It is **never** written into the cookie — the fingerprint is derived from IP, user agent, language and ASN/geo and is therefore not per-visitor; only a minted `C.*` may become a cookie value (see *Cookie Mode*).
3. Calls the Session API (`GET /tp/session/{tenant}/{uid}`). The response includes `sessionId`, `counter`, `ga4sid`, `muidga4` and — once consent has ever been written for this user — a `consent` object. The counters `created`, `lastInteraction`, `pvCount`, `eventCount` and `sessionCount` are passed on under their API names as well.
4. **Consent passthrough**: if the response carries a valid `consent` object (`hasResponse: true`), the uid is cookie-bound (a `C.*` cookie) and the consent store is live (*Enable Consent Store route* on, *consent_store_enc* off), it is forwarded into `cfg.session.consent` for aGTM to consume. A cookieless visitor with a stored decision gets no preset (the CMP decides) — and no auto-denial either.
5. **Server-side auto-denial**: if no consent is on file but the user is returning (`counter > 0` — for a cookieless visitor that counter belongs to the shared fingerprint session), the Client constructs a denial-consent block (`hasResponse: true`, `services: ',aGTMconsent,'`, `gtmConsent: <auto_deny_load_gtm>`) and embeds it in `cfg.session.consent`. This replaces the old client-side `session_apply_denial()`. Built only where the library can later replace it with the CMP's own answer — *Enable Consent Store route* on, *consent_store_enc* off, *useListener* off. Otherwise there is no auto-denial and the CMP decides; with the store off or *consent_store_enc* on, a decision stored earlier is not preset either (F-251).
6. **No lazy promotion of an `F.*` cookie** (since v1.5): a fingerprint is a hash without a secret, so an `F.*` cookie gets no stored consent and is not promoted on `/aGTM.js`; it is cleared in step 7. The visitor reaches a `C.*` id through the next consent POST that grants the requirement (see below). The `C.*` format is `C.1{lim}{tenant}{lim}{rand12}.{ms}`, where `{lim}` is the configured *User ID Separator* (`fip_limiter`, default `$`); the literal `C.` two-character prefix is mandated by api4sgtm.
7. Sets the user-ID cookie via `Set-Cookie` — but only ever with a minted `C.*` value, and only if the resulting consent state grants the required services (or if `cookie_mode: always`, which refreshes an existing `C.*`; minting one always needs the consent requirement, see *Consent Service / Purpose / Vendor*). A visitor still on a fingerprint uid receives no cookie; theirs is minted at the moment they consent. An `F.*` cookie left over from an earlier v1.5 deploy is cleared here — unless the Session API failed to answer (an outage is not evidence that no consent exists). Under `cookie_mode: consent` with `cookie_delete`, a withdrawal the Session API has on record deletes the cookie here as well (only on that positive evidence — no record or an outage leaves it alone).
8. Answers with `Cache-Control: private, no-store`. The body inlines this visitor's `cfg.session` (uid, sid, and for a returning visitor their recorded consent) while the URL is identical for every visitor, so a shared cache must never store it.
9. Embeds `aGTM.f.config({ session: { sid, uid, ga4sid, muidga4, consent? }, consent_store_url })` in the returned JavaScript. The `consent_store_url` is built in the browser from the `src` of the script that loaded aGTM (`document.currentScript.src`: everything up to the last `/aGTM.js`, plus the fixed path `/aGTMconsent`), so it follows any path prefix a reverse proxy uses — the integrator only flips a checkbox to enable/disable the route. Not built for a cross-site embed, and not when the script runs without `document.currentScript` (e.g. executed through `eval`).

aGTM receives the pre-populated `session` object (the preset gate accepts any object carrying `sid`, `consent`, `attribution` or a non-empty `source`); Phase 3 additionally seeds `aGTM.d.consent` and `aGTM.d.consent_hash` from `cfg.session.consent`. No client-side session fetch is performed.

When the browser POSTs consent updates to `https://<sgtm-host>/aGTMconsent`, the handler:
1. **Forward F→C user-ID promotion**: if the carried uid starts with `F.*` and the new consent grants the required services, the Client generates a stable `C.*` uid, calls `/promote` to atomically migrate the session pointer + consent record, sets the new `C.*` cookie, and echoes `{ok: true, uid: <newC>}` so the library updates `aGTM.d.session.uid`. Skips the legacy `/consent` POST (already written by `/promote`).
2. **Local mint without a Session API**: with no Session API configured there is no session pointer to migrate, so `/promote` has nothing to do. The Client mints the `C.*` itself and writes it — otherwise this deployment would never receive a user-ID cookie at all, and `cookie_mode` / `cookie_lifetime` would be dead options.
3. Otherwise, manages the user-ID cookie (`cookie_mode: consent` only) based on whether the new consent grants the required services, AND persists the consent into the Session API record (`POST /tp/session/{tenant}/{uid}/consent`) so the next library load returns it via `cfg.session.consent`. The cookie is only ever written with a `C.*` value.

Returns `{ "ok": <2xx?>, "uid": <currentOrPromotedOrMintedUid> }` with the **Session API's status** passed through (F-236 — it used to be a constant `200`, which hid every refused write and switched off the library's retry). A refused consent write is logged at `warn` (stage and status, no uid) — a `404` for an `F.*` fingerprint uid additionally carries `x-agtm-consent: not-persisted-fingerprint`; a transport error answers `502`. The library takes a 4xx (other than 408/429) and a 501 as final and does not retry. For a cookie-bound `C.*` uid a `404` "no active session" (typically the session window expired between page load and decision, or the session expired altogether) is healed once: the Client reads the session with the same GET as `/aGTM.js` and writes again — per the api4sgtm maintainer, a read without an active session starts a new one with `counter` 0 (the 30-min window is measured from the last session read; the consent write does not extend it). An `F.*` fingerprint uid is not healed (shared key, F-156). Promote failures (404 / 400 / network / 5xx) fall back transparently to the legacy F.* path — the visitor is never left in a broken state: no `C.*` cookie is written, and the visitor stays on the fingerprint uid until a later consent POST promotes successfully.

#### Tenant ID

The tenant identifier used in API paths (`/tp/session/{tenant}/{uid}`). Required.

#### Session API URL

Base URL for the Session API (`GET /tp/session/{tenant}/{uid}` for read, `POST /tp/session/{tenant}/{uid}/consent` for write). Without tenant or user suffix, e.g. `https://api.example.com/tp/session`.

#### Enable Consent Store route (`consent_store_enabled`)

Checkbox, default ON. When checked, aGTM (Phase 3) POSTs consent diffs to the fixed path `/aGTMconsent` on this sGTM host. The handler manages the user-ID cookie AND persists the consent into the Session API record. Uncheck to disable the route entirely (no POSTs, no server-side persistence). The browser-facing URL is assembled automatically in the browser from the script's own URL (`document.currentScript.src` up to `/aGTM.js`, plus `/aGTMconsent`) — no manual URL plumbing.

#### Obfuscate Consent Store POST payload (`consent_store_enc`) / Session Salt (`session_salt`)

**Leave `consent_store_enc` off** (default off). The Client cannot decode an obfuscated body: `/aGTMconsent`
answers `501` and stores nothing, so the server-side consent persistence is lost (only trace: a `warn`
line in the container log). With it on, the Client also sends no stored consent as preset and builds no
auto-denial (steps 4 and 5 above). The obfuscation is Base64 + a Caesar shift, not encryption.

*Session Salt* is a number (≥ 1) for that obfuscation; it is also the fallback salt for
*[POST Transport](#post-transport)*. Empty or not a positive number = not passed to the library.

#### Load GTM even under server-side auto-denial (`auto_deny_load_gtm`)

When the Session API has no recorded consent for a returning visitor, the Client constructs a server-side auto-denial (only with *Enable Consent Store route* on, *consent_store_enc* and *useListener* off — F-251). If checked (default), the embedded `gtmConsent` flag is set to `true` so GTM still loads (tags that require a CMP consent do not fire; tags without a consent condition do). Uncheck to block GTM under auto-denial.

> **This switch only bites when *Consent Check Conditions* is filled.** With an empty table the library
> refuses to load GTM anyway (fail-closed since v1.5), so the checkbox makes no difference there — it
> decides between loading and not loading only once a real condition exists. Up to v1.4 the same
> emptiness had the opposite effect: `chelp()` answered "nothing required → satisfied" and GTM loaded
> regardless of this checkbox.

Note that unchecking means GTM does not load *at all* for that population, so no diagnostic or
consent-free tags run either. If your goal is "load GTM but fire no consent-requiring tags", leave this
checked and gate the tags inside the container instead (trigger/consent-check variable against
`aGTMconsent`).

#### Cookie Mode

Controls when the user ID cookie is set. Default: `always`.

| Value | Behaviour |
|---|---|
| `always` | Cookie is set on every request **once a `C.*` id exists** — i.e. regardless of the consent state, but not before the id has been minted |
| `never` | The Client writes no user ID cookie; the fingerprint-based ID is used. Its only `Set-Cookie` is a deletion: when a visitor has objected (`aGTMoptout` cookie or `?aGTMoptout` in the page URL), a user ID cookie the request still carries, e.g. from an earlier mode, is removed (F-263) |
| `consent` | Cookie is only set or refreshed when the consent **on record** in the Session API grants the required services (a real CMP answer, not the auto-denial block). No record, a Session API outage or an answer without a decision neither refresh nor delete an existing cookie — it keeps its id and runs out unless consent is confirmed; the consent POST confirms it on the first page after the record expired, as long as the consent store is live — with the store off, encrypted or cross-site-blocked, cookies minted earlier run out (since v1.5, F-277). Exception: with **no** requirement filled in, an existing cookie is still refreshed as before (F-165). A withdrawal on record stops the refresh and — with *Delete Cookie if Consent is denied* — deletes the cookie on `/aGTM.js` too, not only on the consent POST |

> **A stored consent is only handed to a visitor whose uid is cookie-bound (since v1.5).**
> Without a cookie the session is keyed on the server-side fingerprint, which is derived
> from IP, user agent, language and ASN/geo and is therefore *not* per-visitor — two
> people behind the same NAT on the same browser build derive the same key, and the second
> one would receive the first one's consent and get GTM injected without ever having seen a
> CMP. Such visitors get no preset when a decision is on file — the CMP decides; with
> nothing on file and a returning-visitor counter they get the server-side auto-denial —
> only with the consent store live (*Enable Consent Store route* on, *consent_store_enc* off)
> and *useListener* off; otherwise the CMP decides.
> **Consequence for `never`:** in that mode no `C.*` is ever written, so no visitor is ever
> cookie-bound and a stored decision is never preset. Expect consent rates and the GTM load
> ratio to move when this reaches an existing installation.

**In every mode the cookie value is a minted `C.*`, never the fingerprint.** The `C.*` is created at the moment consent is granted: via `/promote` when a Session API is configured (the session pointer moves with it), or minted locally by the Client when none is. A visitor who never answers the CMP therefore carries no user-ID cookie — including under `always`. That mode means *set the cookie irrespective of consent*, not *store a shared fingerprint in the browser*: the fingerprint is derived from IP, user agent, language and ASN/geo, so two visitors behind the same NAT running the same browser share it, and freezing it into a cookie would make that collision permanent.

#### Cookie Name / Cookie Lifetime / Cookie Domain

Name, lifetime **in days** (converted to `max-age` internally; a non-positive value yields a session cookie), and domain for the user ID cookie. The cookie is set via `Set-Cookie` in the server response (not via JavaScript), making it ITP-resistant.

> **The default is `_tpf` since v1.5.** For part of the v1.5 development it was `_TPU` — a
> value that was never chosen as a name: it was the *example* in the field help of the
> older, separate *user_id* template, whose field had no default at all, and the Session
> refactor promoted that example to a default. Nobody noticed, because every real
> installation had this field set to `_tpf` by hand. The default now matches what actually
> runs. A cookie already written under `_TPU` is still **read**, carried over to the current
> name and then retired, so no visitor loses their id or their recorded consent; `_TPU` is
> never written again. If you want a different name, set this field explicitly — an explicit
> value always wins over the default.

A visitor who has not answered the CMP carries **no** cookie at all, including under
*Cookie Mode: always* — see *[Cookie Mode](#cookie-mode)* for why.

**Cookie Domain `auto` behind a reverse proxy:** `auto` takes the registrable domain of the
public host the request names — `Forwarded: host=` first, then `X-Forwarded-Host`, then
`Host`. A proxy that rewrites `Host` to the sGTM host (nginx `proxy_pass` does by default)
must send `X-Forwarded-Host` with the site's host (`proxy_set_header X-Forwarded-Host $host;`),
or the cookie gets the sGTM host's domain and the browser drops it silently — and on a
subdomain setup the consent POST also loses its CORS allowance. If in doubt, set the domain
explicitly.

#### Additional CORS Origins

Which pages may **read** this Client's responses with cookies (`/aGTM.js` and the consent
store). Allowed automatically: https pages on the *Cookie Domain* and its subdomains, and —
with *Cookie Domain* `auto`, the default — every https page sharing the registrable domain of
this sGTM host (`rp.example.com` allows `www.example.com`, `shop.example.com`). Enter further
hosts here, comma-separated, only for pages **outside** that domain (`shop.example.net`).

What it governs:

- **Reading responses with `fetch()`** — needed by the consent store whenever the sGTM host is
  not the page's own origin (a subdomain reverse proxy is exactly that case).
- **Embedding from another site.** When the browser marks the `/aGTM.js` request `cross-site`
  (the sGTM host is on a different registrable domain than the page) and the page — judged by
  its `Referer` — is not allowed, the library is served **without** session data: no uid, no
  stored consent, no Sources write, no consent store. GTM still loads through the CMP flow.
  **So if your sGTM runs on a domain other than your site's, list your site's hosts here.**
  The page must send at least its origin as `Referer` (the browser default does); with
  `Referrer-Policy: no-referrer` or `same-origin`, load the script with `crossorigin="use-credentials"` so the
  browser sends an `Origin` instead. Enter internationalised hosts in Punycode (`xn--…`).
  **You will see it when this applies:** such a response carries the header
  `x-agtm-preset: withheld-cross-site`, and the page's browser console shows a warning starting
  with `[aGTM] Served WITHOUT session data`.
- **Consent writes**: a cross-site consent POST from a page that is not allowed is refused with
  403. The library cannot read the answer of any non-allowed origin, so it never reaches
  `synced` there.

Each host you list can read the per-visitor body (uid, session id, stored consent). List only
sites you operate. With *Cookie Domain* `auto`, the Client derives the sGTM host from
`Forwarded` / `X-Forwarded-Host` / `Host`, in that order; a proxy that rewrites `Host` to its
upstream without passing the public one on breaks that derivation — set *Cookie Domain*
explicitly then. **On a hosting platform's shared domain** (`<you>.<platform>.io`, where the
platform is not its own public suffix), every other customer of that platform is `same-site`
to you: they can read uid, session id and stored consent via `<script src>` and write
consents. *Cookie Domain* only narrows CORS and cannot prevent that — use a custom domain of
your own (F-241). An entry starting with `.` or `*` never matches and is logged as a warning.

#### Fingerprint Allowed

If checked, a fingerprint-based user ID `F{lim}1{lim}{tenant}{lim}{hash}.{date}` is generated when no cookie is available, used as the Session API key on first visits — and **only** there, never as a cookie value. Once the visitor consents, the Client gives them a stable cookie-based ID `C.1.{tenant}.{rand12}.{ms}` (always with dots since 1.5.1; older spellings `C$1$…` and `C.1$…` are still read and re-written in this form) (via the api4sgtm `/promote` endpoint when a Session API is configured, minted locally otherwise) and writes that `C.*` to the cookie — so the persistent identifier is a true random cookie ID, not the daily-rolling fingerprint. `{lim}` is the configured *User ID Separator* (`fip_limiter`, default `$`); it must match the `serverside_fingerprint` variable, and changing it later starts new fingerprint ids. The literal `C.` two-character prefix on the C-side is mandated by api4sgtm. An `F.*` cookie left from an early v1.5 deploy is cleared; the visitor receives a `C.*` with the next consent POST that grants the requirement.

**The IP in the fingerprint must come from a trusted source** (field *Client IP Address*). Left empty, the Client falls back to `getRemoteAddress()`, which reads `Forwarded` / `X-Forwarded-For` — headers a visitor can send themselves unless every proxy in front of the sGTM overwrites them. Whoever knows a visitor's IP and the other headers that enter the fingerprint (user agent, language, geo) can then derive that visitor's fingerprint ID and read the session data served for it: session ID, counters, GA4/Microsoft IDs, source, attribution and any other field of the Sources API answer. A stored consent is not served for a fingerprint ID, neither without a cookie (F-156) nor with that ID sent as `F.*` cookie (F-280). Take the IP from a header your own proxy sets and overwrites, e.g. with the variable template *request_header_data* v1.2 (setting *Automatic and safe*). That closes the header path only: the computed ID can still be sent as cookie, so treat the session data of cookieless visitors as readable by whoever can reproduce their request headers. With *debug* on, the Client logs when it uses the fallback; it does not say so in a response header (F-278).

#### Consent Service / Purpose / Vendor

The consent requirement for the user-ID cookie: the service, purpose or vendor that must be granted before the Client creates the stable `C.*` cookie id (promote or local mint) — in every cookie mode except `never`, where the fields are hidden. Unlike the Consent Check Conditions (AND, comma-separated lists), each field takes one literal name, and the requirement is granted when any filled field matches (OR).

**Fill in at least one.** With all three empty, **no user-ID cookie is created** (since v1.5, F-165). Without a requirement the Client cannot tell a rejection from an approval: most CMPs still report their essential services after "deny all" (CCM19, measured: six "technically necessary" services), and the old default turned exactly that into a 365-day cookie. When the empty requirement blocks a cookie, the consent POST answers with the header `x-agtm-uid-cookie: no-consent-requirement` (visible in the browser's network tab; with *debug* on, also a log line). Deliberately no warn line: the same visitor re-sends the decision on every page view, and a per-request warning would be one log line per page view.

The same requirement is handed to the library as `uidc` (except under *Cookie Mode: Never*): every `gtm.js` request of a container whose *Container URL* column is filled then ends in `&uidc=1` (granted) or `&uidc=0`, so a GTM Client serving `gtm.js` can apply the same rule. **This includes Google's URL:** new container rows are pre-filled with `https://www.googletagmanager.com/gtm.js`, and with that value the flag goes to Google as well. To keep it off Google's request, put your own sGTM `gtm.js` URL into the column, or clear the column (then `gtm.js` loads from Google without `uidc`). Missing means not granted; the value is a snapshot at the moment of the request. Details: README-for-Integrators.md, *The `gtm.js` request: `uidc`*.

An empty requirement is treated as a configuration gap, **not** as a withdrawal: cookies that already exist are neither deleted nor stopped by it. To remove ids that the old default minted after a rejection, fill in the requirement, switch to `cookie_mode: consent` and tick *Delete Cookie if Consent is denied* (or change the cookie name).

#### Create the user ID cookie without a consent requirement

Deliberate opt-out of the rule above: with this ticked and all three fields empty, any non-empty consent answer creates the cookie (the behaviour of v1.5 builds before F-165). Use it only if your legal basis for the cookie is not consent. It cannot weaken a requirement that is filled in, and only a real checkbox `true` switches it on.

#### Debug Suffix

Appended as `_<suffix>` to the server-side fingerprint ID (`F.*`) — only there, never to a cookie ID. Every visitor without a cookie then gets a different Session API key, i.e. a fresh session separate from the records without the suffix. For tests on a staging container; leave it empty in production.

---

### Sources API

Optional server-side integration with a Sources API (`api4sources`) for cross-session source/attribution tracking. On every aGTM.js request the Client POSTs the current page's source data and captures the response back into the library's session — a single round-trip handles both write and read.

The Tenant ID configured in **Server-Side Session** is reused.

The captured response feeds two read paths in webGTM (plain GTM "JavaScript Variable", no custom template):

- `aGTM.d.session.source` — the resolved `source` (the affiliate cookie value by last-cookie-win) and any other non-meta scalar the API returns.
- `aGTM.d.attribution.<method>.<field>` (e.g. `aGTM.d.attribution.last_touch.sou`) — only when **Request attribution** is on. Per-field source priority and the HYBRID merge rules are documented in the [Developer README → Attribution](../README-for-Developers.md#attribution-hybrid-merge).

#### Enable Sources API call

If checked, the Client fires `POST /tp/sources/{tenant}` with `{user_id, page_location, referrer, timestamp}` after the Session API step. The POST is **sequential before the aGTM.js response** is built (it was awaited so its response payload can be captured) — it adds one internal round-trip to library delivery latency (1500 ms timeout). Race-free: the session is already committed in Redis at this point, so api4sources' user → session lookup hits. On 2xx, every non-meta top-level response field (e.g. `source`) is copied into `cfg.session.*` (and on into `aGTM.d.session.*`); meta fields (`ok`/`tenant`/`session_id`/`ts`/`skipped`/`reason`) and reserved session keys are ignored, and empty/null values are skipped. On timeout/error/non-2xx nothing is captured and delivery proceeds.

> ⚠️ Operational note: because the POST now blocks delivery, an api4sources outage delays `/aGTM.js` (and thus GTM loading) by up to the 1500 ms timeout for every visitor while `sources_enabled` is on. Monitor api4sources latency.

#### Sources API URL

Base URL of the Sources endpoint — the **bare base WITHOUT tenant and WITHOUT any query string** (e.g. `https://your-sources-host.example.com/tp/sources`). The tenant is appended at runtime (and the attribution query, if enabled), so the POST goes to `.../tp/sources/{tenant}`. Do **not** put the tenant or `?attribution=true` here — that produces a malformed URL like `.../tp/sources/acme/?attribution=true/acme` (double tenant → 404).

#### Request attribution in Sources response

If checked, the POST appends `?attribution=true&method=<selected>` so api4sources returns an `attribution` object **in the same response** (no separate request). The Client wraps it by method into `cfg.session.attribution`; the aGTM library merges it per-method with the current page URL (HYBRID strategy — URL wins for browser-derivable fields like utm/click-IDs, API for cross-session memory like `afs`/`lcs`/`fss`). webGTM reads e.g. `aGTM.d.attribution.last_touch.sou`.

> Note on freshness: the inline attribution reflects the state **before** this request (ClickHouse Materialized-View lag). The HYBRID merge compensates this for the browser-derivable fields (utm/click-IDs/referrer) via the fresh URL — but the pure API fields `afs`/`lcs`/`fss` have no URL fallback, so on the first request of a new session's source they may lag behind.

#### Attribution method

Single attribution method requested from api4sources (the POST is single-method). SELECT with values `last_touch`, `first_touch`, `last_click`, `first_click`, `last_non_direct_click` (default `last_touch`). The result lands under this key: `aGTM.d.attribution.<method>`. Recommend `last_non_direct_click` for marketing-source reporting: it follows the last-non-direct-click rule GA4 uses for the session source in its Traffic acquisition report (GA4's key-event attribution defaults to data-driven, which this does not reproduce; the lookback window of api4sources is not the same as GA4's); `last_touch` for plain last-source analytics.

---

### POST Transport

Allows aGTM to send event data directly to a server-side endpoint via HTTP POST, independently of the GTM dataLayer. Useful for tracking events reliably even when GTM is blocked, or before consent is available (using the `_noConsent` event property on individual events).

Individual events can override these global defaults via the `_post` property in `aGTM.f.fire()`.

#### Transport URL

The global default URL for HTTP POST transport. Filling it in sends nothing by itself: only events that carry `_post` are posted. Empty means no default URL; events whose `_post` names its own `url` are still sent. Like dataLayer events, posted events wait for consent unless they carry `_noConsent`. The library sends `Content-Type: application/json`, so the endpoint has to answer a CORS preflight (`OPTIONS`) when it is on another origin than the page.

#### Obfuscate POST payload (`transport_enc`)

If checked, the POST payload is obfuscated before sending. Needs a salt (Transport Salt, else Session Salt); with neither, the payload is sent unobfuscated without a warning.

> **"Encrypt" is a misnomer kept for field-name compatibility.** The transformation is Base64 + a
> Caesar shift derived from the salt (`aGTM.f.enc`). It is obfuscation — trivially reversible, no key
> material — and must not be listed as an encryption measure in a record of processing activities.

#### Transport Salt (`transport_salt`)

A numeric salt for the obfuscation of POST payloads. Only active when payload obfuscation is checked. If not set here, the Session Salt is used as fallback.

### Pre-aGTM Init Script

A multi-line JavaScript field whose content is prepended verbatim to the `/aGTM.js` response, before the aGTM library is parsed. Intended for code that must define `window` globals before aGTM initializes — typically a CMP loader.

The Client wraps the user code in an IIFE inside a `try/catch` so a runtime error is logged to the browser console as `[aGTM preInit]` and does not break aGTM. **Syntax errors are NOT caught** — a typo (unterminated string, unbalanced bracket, …) aborts parsing of the entire `/aGTM.js` response and breaks the consent flow for all visitors. Validate the code in a syntax checker before pasting.

ES5 syntax is recommended for maximum browser compatibility but not enforced.

> **Prefer the [CMP Loader Pattern](#cmp-loader-pattern) when possible.** A dedicated noConsent-container has no shared blast radius with aGTM. This script field is the fallback for cases where a separate container is not viable.

#### Enable Pre-aGTM Init Script

Toggle that activates the prepend. Disabled by default. Uncheck to disable without deleting the JavaScript code below.

#### JavaScript Code

The script body. Inserted at the very top of `/aGTM.js`. Loaded once per `/aGTM.js` request.

---

You can find more information about configuration options in the Installation section of the [aGTM README](https://github.com/Andiministrator/aGTM/blob/main/README.md).

---

## CMP Loader Pattern

**Recommended pattern for loading a Consent Management Platform (CMP) before aGTM checks consent.**

aGTM gates GTM injection on a successful consent check. The CMP itself must therefore be available *before* aGTM starts polling — but loading it via the consent-gated GTM container is a chicken-and-egg situation. There are two clean ways out:

### A. noConsent container (preferred)

Create a separate Web GTM container dedicated to the CMP loader, then in the sGTM Client template's **GTM Container Setup** add it with **Consent Check: No**. aGTM injects noConsent containers on init, right after the first (synchronous) consent check and before the 500 ms consent poll (`aGTM.f.initGTM(true)` in [aGTM.js](https://github.com/Andiministrator/aGTM/blob/main/aGTM.js)). Inside this container, place the CMP loader as a Custom HTML tag fired on All Pages / Page View.

Properties:

- The CMP loader's blast radius is its own container only — a broken loader does not crash aGTM or the main GTM container.
- No ES5 constraint — Custom HTML tags are not concatenated into the aGTM library.
- Standard Web GTM workflow: version control, preview mode, change history.
- Requires a separate Web GTM container ID, which is one extra setup step.

### B. Pre-aGTM Init Script field (fallback)

Use the [Pre-aGTM Init Script](#pre-agtm-init-script) field in this template when a separate noConsent container is not viable (for example: the integrator has no permission to create a new Web GTM container, or the CMP loader logic must be deployed/rotated centrally with the sGTM Client config).

Properties:

- One less Web GTM container to manage.
- The CMP loader is inlined into `/aGTM.js`, so a syntax error breaks aGTM for all visitors. Runtime errors are caught by the wrapper IIFE.
- Test thoroughly before publishing.

### Common loader template

Both patterns use the same loader shape. The IIFE creates a `<script>` tag for the CMP, attaches `onload`/`onerror` handlers, and on failure assigns a sentinel object so the corresponding `cmp/cc_<name>.js` consent-check file can resolve the polling loop instead of waiting forever. See [`cmp/cc_ccm19.js`](https://github.com/Andiministrator/aGTM/blob/main/cmp/cc_ccm19.js) for an example consumer.

ES5 reference template (works in both patterns):

```javascript
(function () {
  var url = 'https://YOUR-CMP-CDN/loader.js';
  var s = document.createElement('script');
  s.src = url;
  s.async = true;
  s.referrerPolicy = 'origin';
  s.onload = function () {
    if (!window.YOURCMP) {
      window.YOURCMP = { error: 'quota', unavailable: true };
    }
  };
  s.onerror = function () {
    window.YOURCMP = { error: 'blocked', unavailable: true };
  };
  document.head.appendChild(s);
})();
```

Replace `YOURCMP` with the global the CMP defines (e.g. `CCM` for CCM19, `Cookiebot` for Cookiebot). The matching `cmp/cc_<name>.js` file in aGTM reads the `unavailable` / `error` fields and resolves the consent check accordingly.

---

## Testing

**Which Client version is live?** Every `/aGTM.js` response carries it as a header, so you
can ask a running container from the outside without opening GTM:

```bash
curl -s -o /dev/null -D - 'https://ssgtm.yourdomain.com/aGTM.js?id=GTM-XYZ123' | grep -i x-agtm-version
```

The ID must be one from the Client's container table (or empty) — with any other ID the Client
does not answer and the header is missing (see *GTM Container Setup*). Every `/aGTMconsent`
response carries the same header (200, 204 opt-out, 403 cross-site, 501, and the passed-through
Session API status). The version comes from the aGTM
library the Client was built with, so it also tells you which library your visitors get.

1. Activate Preview Mode in sGTM.
2. Trigger the request via your browser though visiting a Webpage what has the sGTM integrated.
3. Verify:
   - The client was invoked
   - The Events are fired in the dataLayer, at least the aGTM_ready event.
4. Optionally confirm the events in GA4 DebugView.

---

## Contact and more Information

Feel free to use or change the code. If you have suggestions for improvement, please write to me.

- **Licence:** Apache 2.0
- **Repository:** [aGTM - Github Repository](https://github.com/Andiministrator/aGTM)

### Author and Contact

Please contact me if you found problems or have improvements:

**Andi Petzoldt**

- ☛ https://andiministrator.de
- ✉ andi@petzoldt.net
- 🧳 https://www.linkedin.com/in/andiministrator/
- 🐘 https://mastodon.social/@andiministrator
- 👥 https://friendica.opensocial.space/profile/andiministrator
- 📷 https://pixelfed.de/Andiministrator
- 🎧 https://open.audio/@Andiministrator/

---

## Changelog

> The Client no longer carries a version of its own: `./build.sh` writes the library
> version into both the template `displayName` and the `aGTM Version` constant, and a
> live container answers with it in the `x-agtm-version` header. The entries 1.4.3–1.4.7
> below are Client releases of the 1.4.x line (branch `release/1.4.x`, tags
> `sgtm-client-1.4.3` … `-1.4.7`; they embed library 1.4.2–1.4.4) — coming from one of them, read
> them together with the 1.5 entry and the library's `CHANGELOG.md`.

- Version 1.5.1, *16.12.2026*
  - **Changed: Client Hints (`sec-ch-ua`, `sec-ch-ua-mobile`, `sec-ch-ua-platform`) are no
    longer part of the fingerprint.** The Google tag sends part of its GA4 hits from a service
    worker on the sGTM domain, and those requests carry no Client Hints. Because empty fields
    are skipped, the same Chromium browser got two fingerprint IDs within one visit (page
    request vs. service-worker hit), and a visit without consent split into two sessions.
    Major version, platform and mobile are in the (reduced) User-Agent anyway.
    **Upgrade note:** if the container also runs `serverside_fingerprint`, update it to **v1.4 in the same publish** (never
    one of the two alone) and publish shortly after 00:00 UTC — visitors without a cookie get
    a new fingerprint ID once, like at a day change. Import both as `.tpl` into the
    **existing** templates (⋮ > Import). A container import with *Merge* matches templates by
    name, so a template whose name changed (e.g. `aGTM v1.5` → `aGTM v1.5.1`) lands as a
    second template while the Client keeps pointing at the old one. Shared input-string vectors
    for both templates: `test/sgtm/fixtures/fingerprint-vector.json` (rules, three vectors; the
    first is copied into this template's Tests tab). If your container does not run a
    `serverside_fingerprint` variable, there is nothing else to update. The variable is not
    published in this repository; v1.4 is available from the aGTM maintainers on request. Known difference: with an
    empty *Client IP Address* the Client falls back to the remote address and the variable uses
    no IP, so both must use the same non-empty IP variable.
  - **Changed: the cookie ID is always written with dots**, `C.1.{tenant}.{rand12}.{ms}`,
    whatever *User ID Separator* says (that field now only shapes the fingerprint ID). Older
    spellings are read and re-written in the dot form on the next cookie write: `C$1$…`
    (user_id v1.1 / aGTM ≤ 1.4) and `C.1$…` (1.5 with separator `$`). Before, a `C$1$…`
    cookie failed the cookie whitelist: it was used as the session ID but never refreshed, so
    it ran out and the returning visitor fell back to the fingerprint. Our session APIs (api4sgtm/api4sources) map
    every `$` to `.` on arrival, so old and new spelling name the same record.
    **Everything else that reads the cookie or `aGTM.d.session.uid` verbatim** (a GA4
    `user_id`, a CAPI `external_id`, affiliate server-to-server calls, your own session API or
    webGTM code) sees each `$`-spelled ID change once to the dot form: map `$` to `.` there
    first, or accept one ID change. A `user_id` variable must read the same way — use a
    version that normalizes like the Client; one that only accepts `C.` falls back to the
    fingerprint for `C$1$…` cookies. Known limit: cookie values in any other shape (another
    separator than `$` or `.`, another prefix than `C`/`F`) are still used as the session key
    but never refreshed.
- Version 1.5, *01.12.2026*
  - aGTM Client Template updated to v1.5 (matches the v1.5 redesign of aGTM)
  - **Changed: the UTC day is part of the fingerprint hash** (CNIL criterion 2), not only the
    trailing `.YYYYMMDD`. **Upgrade note:** if the container also runs the
    `serverside_fingerprint` variable, update it to **v1.2 in the same publish** (never the
    variable alone) and publish shortly after 00:00 UTC; otherwise the two produce different
    IDs and sessions split. The same ID results only if both are configured alike: the same
    non-empty `client_ip` variable, `fip_limiter` = `fipLimiter`, `tenant_id` = `fipIdentifier`,
    `fipStart` = `F`, the same `sgtm_host`, and the Client's `debug_suffix` empty
  - **Changed: the fingerprint's geo part reads `X-Geo-*` first** (`x-geo-asn`,
    `x-geo-country`, `x-geo-asn-org`), `x-geoip-*` only as a fallback, under the old key
    names (F-279). Where only `x-geoip-*` arrives the ID is unchanged; where a gateway
    sets `X-Geo-*` (e.g. an Envoy-based one) it changes once. **If your proxy sets
    `x-geoip-*`, it must strip `X-Geo-*` sent by the visitor**, otherwise the visitor sets
    the geo part (F-281). The counterpart is
    `serverside_fingerprint` **v1.3** — publish both together, as above
  - New config group: **Session & User Data** — tenant, Session API, consent store, user-ID
    cookie (mode, consent requirement, name, lifetime, domain), CORS origins, fingerprint
    settings; see *Server-Side Session* above (the pre-release
    fields `session_url`, `session_wait`, `session_timeout`, `session_gtm_on_deny` were
    removed again before the release: the Client delivers the session itself)
  - New config group: **POST Transport** — `transport_url`, `transport_enc`, `transport_salt`
  - Template icon size reduced
  - **Upgrade note — embed snippet:** replace a 1.4.x embed snippet with the one under *Usage*. The
    old one sends no `c` parameter: the library still loads, but the Client gets no page URL, so the
    Sources API call is skipped and a `?aGTMoptout` in the page URL is not seen by the Client
  - **Upgrade note — bot-check header:** the `x-agtm-botcheck` header of 1.4.6/1.4.7 is not part of
    1.5; monitoring that relies on it goes silent. A missing or unusable verdict shows in the browser as
    `aGTM.d.bot = {isBot: false, band: 'unknown', reason: 'no_answer' | 'bad_answer' | 'no_client_ip', mode}`
    (with *Pass the verdict to the browser* on), see *Client Detection*

- Version 1.4.7, *27.10.2026*
  - **The opt-out holds** (embedded library **1.4.4**): `?aGTMoptout=1` stores the objection
    for 13 months (Safari: 7 days), renewed on every visit, value = day of the objection,
    written for the registrable domain; `?aGTMoptout=0` deletes it. Before: a session cookie
  - The bot check still runs under an opt-out. *Debug* makes the library ignore the
    opt-out — do not tick it on a live site

- Version 1.4.6, *21.10.2026*
  - **A skipped bot check is visible:** response header `x-agtm-botcheck` =
    `skipped-not-permitted` or `skipped-no-answer` (the console log is debug-only, so live
    this header is the only trace)
  - **Fixed:** a bot-check body of `null` no longer stops the response
  - Bot-check field help names the permission step; it is needed after every import

- Version 1.4.5, *21.10.2026*
  - **Fixed: a failed bot check left `/aGTM.js` without an answer.** Outage/timeout
    or a bot-check URL outside the `send_http` permission: the Client only logged it and
    never responded, so GTM loaded for nobody. It now serves the library without a verdict
    (after up to 5 seconds when the service is down)
  - **Bot check: the `send_http` permission holds one placeholder host**
    (`https://tgapi.example.com/`). If you use the bot check, put your bot-check host there
    in the template editor after import; otherwise the check is skipped and everyone is served.
    The second listed host was never called by any code and is gone
  - The embedded aGTM library is **1.4.3** and unchanged by this release

- Version 1.4.4, *20.10.2026*
  - Embedded aGTM library **1.4.3**: the consent gate is **fail-closed** — a configured
    condition against an empty grant ("deny all" on CCM19, Cookiebot, Usercentrics) no
    longer counts as satisfied, and with **no** condition at all GTM is not loaded
    (opt-out `allowEmptyConsentConditions`)
    > **Breaking on import:** a container without any consent condition stops loading GTM —
    > configure one first.
  - Known limitation of the 1.4.x line: a consent change on the same page does not reach
    GTM (the *Consent Events* field has no effect there); fixed in 1.5

- Version 1.4.3, *05.08.2026*
  - **Fixed: the "Use env Parameter" switch read a column that does not exist.** The
    container table defines it as `gtm_use`, the code read `gtm_env` — so the environment
    parameters were never appended, whatever the switch was set to. Broken since the column
    was introduced (2025-09-24), i.e. in every version that had it
  - **Added: "URL Parameters"** — the repaired column is now a per-container choice
    (`no` / `env from URL` / `all from URL`) that also accepts a **variable**, whose
    resolved value is then the parameter string itself. See *GTM Container Setup*
    > **Upgrade note — check the integration URLs, not just the table.** A row is only
    > affected if your integration snippet carries `gtm_auth`/`gtm_preview`, because the
    > column pulls them from the request. If it does — e.g. a copied preview URL that was
    > harmless while the switch was dead — that environment is served to **all** visitors
    > from the import on. A row still holding the old `yes` keeps its meaning and starts
    > working.
  - **Fixed: the client-IP 403 did not stop the response.** After sending 403 the Client
    fell through and built the full library as a second response. `returnResponse()` made
    that moot on the wire, so it never showed — but the work happened on every blocked
    request
  - Embedded CMP `consent_check` codes refreshed from the current adapters (10 of 23 had
    drifted). The most consequential: **Borlabs v2 never returned `true`**, so on a
    Borlabs-v2 site aGTM never saw a consent result and GTM never loaded at all
  - `___TESTS___`: 20 scenarios replace the single one whose every mock and assertion was
    commented out
  - The embedded aGTM library is **1.4.2** and unchanged by this release

- Version 1.1, *11.09.2025*
  - aGTM version update to v1.4.2
  - Some Features and Consent Checks added

- Version 1.0, *01.06.2025*
  - Initial Version

---
