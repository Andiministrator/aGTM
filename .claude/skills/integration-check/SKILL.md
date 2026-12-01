---
name: integration-check
description: >
  Diagnose and audit an aGTM integration — why GTM isn't loading, why consent
  isn't recognised, why an event never reaches the dataLayer — and check a setup
  against the known traps. Use this skill for any "it's not working" / "is my aGTM
  setup correct?" question. Works from a pasted config (static audit) or from
  runtime state you read/paste back (console snippets). Not for actively driving a
  browser through the flow — that's live-inspector.
---

# aGTM — Diagnose & audit an integration

Two modes; use whichever the situation allows. Prefer runtime state when a live
page is available — it turns guesses into facts. To actively **drive** a real
browser through the consent flow (click accept/deny, assert the transitions,
capture a CMP's runtime shape), use `live-inspector` instead — this skill focuses
on diagnosing from provided or read state.

## Collecting the live runtime state

**There is no built-in browser control here.** `WebFetch` only retrieves static
HTML (no JavaScript runs, so `window.aGTM` is never populated) — it cannot read a
live integration's state. Two viable paths:

1. **Guided console (default):** ask the user to open the page, open DevTools →
   Console, and paste back the output of the snippets below.
2. **Connected browser tool:** if a browser-automation tool is connected — the
   official **Claude-in-Chrome** extension (`claude --chrome`) or the **Chrome
   DevTools MCP** — use its JavaScript-evaluation tool (`evaluate_script`) to run the
   expressions below in the live page and read the result back directly, instead of
   copy-paste. Both also expose DOM/console/network reads and page actions, so they
   double for "did GTM inject / any console errors". Confirm the exact tool names in
   a session with `/mcp` → the browser server → View tools. If nothing is connected,
   fall back to path 1 and say so plainly.

### Console snippets (user pastes the results)

```js
// 0. Did aGTM itself load?  'MISSING' = the library never ran (wrong src/path,
//    404, blocked, or wrong script order) — fix that before anything else.
typeof window.aGTM === 'undefined' ? 'MISSING' : 'loaded'
// 1. Consent state — the gate that decides whether GTM loads
JSON.stringify(aGTM.d.consent, null, 2)
// 2. Did GTM inject?  true once a container was inserted
aGTM.d.init
// 3. Effective config actually in use
JSON.stringify(aGTM.c, null, 2)
// 4. Events that went THROUGH aGTM.f.fire()
aGTM.d.dl
// 5. Events queued before consent (waiting for replay)
aGTM.d.f
// 6. Session / consent-store status (v1.5)
JSON.stringify({ status: aGTM.d.session_status, session: aGTM.d.session })
// 6b. Bot-check verdict, if the sGTM Client runs one (v1.5+). {} = check off /
//     no answer / older Client. `.mode` is "block" or "mark": under block a
//     detected bot gets 403 and never receives the library, so isBot is
//     effectively always false; under mark nothing is blocked and true appears.
//     `.band === "unknown"` means the filter did not answer — an outage, NOT a
//     clean visitor.
JSON.stringify(aGTM.d.bot)
// 7. The real dataLayer (use aGTM.c.gdl's value if custom, default 'dataLayer')
window.dataLayer
// 8. Is a GTM script tag actually in the DOM?  NOTE: matches any *.gtm.js load;
//    still, sGTM/custom-domain setups vary — trust snippet #2 (aGTM.d.init) as the
//    authoritative "did GTM inject?" signal, not this DOM probe.
document.querySelectorAll('script[src*="/gtm.js"]').length
```

The encoded log `aGTM.l` is decoded by loading `aGTM_debug.js` in the console
(see that file's header) — useful for a step-by-step trace of what the library
did and when.

## Failure modes → what to check

**aGTM itself never loaded (`typeof window.aGTM === 'undefined'`):** check this
first — every `aGTM.d.*` snippet throws `ReferenceError` in this state. The library
script 404'd, was blocked (CSP / ad-blocker), the `src`/`path` is wrong, or the tag
order is broken (`config()`/`init()` ran before `aGTM.js`). Fix loading before
anything else applies.

**GTM never loads (`aGTM.d.init` stays `false` / no gtm.js in DOM):**
- `aGTM.d.consent.gtmConsent` is `false` → the gate is closed. Then:
  - **No condition configured at all** (`gtmPurposes`, `gtmServices`, `gtmVendors`
    all empty) → fail-closed since v1.5, GTM never loads (log entry
    `m_consent_no_conditions`). Fix: set the condition in the field the CMP fills,
    or `allowEmptyConsentConditions: true` if no gate is wanted on purpose (not
    needed with `cmp: 'none'`).
  - No consent decision yet — the CMP hasn't resolved (check the CMP's own state /
    that its script is present before aGTM checks it; see the CMP Loader Pattern in
    `sgtmClient/README.md`).
  - A requirement is configured (`gtmServices`/`gtmPurposes`/`gtmVendors`) but the
    granted categories don't satisfy it → gate correctly stays closed (fail-closed).
  - `cmp` value is wrong (must be an exact slug from `cmp/README-cmp.md`, not a
    display name) → the consent adapter never loads → `hasResponse` never becomes
    `true`.
- An opt-out cookie/param is set: `aGTM.d.optout === true`, aGTM cleared in `config()`. The
  cookie `aGTMoptout` lasts 13 months on the whole registrable domain; the way back is
  `?aGTMoptout=0`. (`debug: true` in the config also ignores the cookie — but for
  **every** visitor of that page, so only on staging, never on production.)
- `config()`/`init()` missing or in the wrong order (see `config-builder`).

**Consent decision not picked up (user accepted, nothing changes):**
- The CMP signals via an event, but `consent_events` doesn't list that exact
  event name, or the event is pushed straight to the dataLayer instead of through
  `aGTM.f.fire()` → the matcher never sees it. Fix the name(s) / the push path.
- The CMP pushes updates **directly** to the dataLayer (bypassing
  `aGTM.f.fire()`), so `consent_events` can't catch it → needs the periodic poll
  (`consent_poll_ms > 0` **and** `consent_store_url` set), or a manual
  `aGTM.f.run_cc('update')` from a CMP callback.
- `useListener` semantics: with a manual listener, the integrator must call
  `aGTM.f.call_cc()` themselves.

**An event never reaches the dataLayer:**
- It's sitting in `aGTM.d.f` (fired before consent, awaiting replay) and the replay
  path isn't set up — i.e. no DL-Repeat tag (`gtm/tags/dl-repeat/`) in the
  container; aGTM itself only hands the queue over as `aGTM_ready.aGTM.hastyEvents`
  → check the queue vs. `window.dataLayer`.
- The event carries `_noDLPush: true` → intentionally not pushed (it's still in
  `aGTM.d.dl`/`aGTM.l`).
- A custom dataLayer name (`gdl`) mismatch → you're inspecting the wrong array.

**"It works on a first visit" — but the test was never a first visit:** a re-test in the
same tab proves nothing (GTM cannot be un-injected once `aGTM.d.init` is `true`), and
clearing the site's consent cookie is rarely the whole state. Also in play: the page's own
`localStorage` (`cc_matomo`, `cc_jtl_consent`, `cc_tramino`, `cc_perspectivefunnel` read
their decision from there), aGTM's own user-id cookie (`_tpf` by default on the sGTM-Client
since v1.5; `_TPU` was the default for part of the v1.5 development and is still read and
retired by the Client, so either may show up in a browser
path — if it survives, the Client returns the stored consent and GTM injects from the
stored consent, whether or not the CMP banner shows), and, for third-party-hosted CMPs (Consentmanager, Usercentrics, Cookiebot,
OneTrust, Sourcepoint), a second copy in **their** origin that the page cannot reach at
all. So "consent is already there although I deleted the cookies" is this, not an aGTM
bug — work through those in that order. Re-test in a **new incognito window**; the repo's
aGTM Inspector extension also clears foreign frame documents, as far as the CMP has a
frame open at that moment.

**Other traps:**
- Deprecated config flag `vPageview: true` (singular) in use instead of `aPageview`.
  (`vPageviews`, plural, is current; its events are named `vPageview`.)
- Custom `consent_check`/config code with ES6 (arrow/`let`/`const`/…) placed where
  ES5 is required.
- Consent Mode wiring: the Consent-Mode signal (`aGTM.d.cm`) is written by the
  Consent-Mode **tag**, not the library — an ordering race can read all-denied if
  evaluated too early.

## Static audit (no live page)

Given just a pasted `aGTM.f.config({…})` / integration snippet, audit it against the
failure modes above plus: `config()` precedes `init()` and `init()` is actually
called; the `cmp` value is an exact slug from `cmp/README-cmp.md`; `consent_events`
matches the CMP's real event name(s) and those events pass through `aGTM.f.fire()`;
at least one condition set (or `allowEmptyConsentConditions`/`cmp: 'none'`), in the
field the adapter fills — conditions are ANDed; no deprecated config flag
`vPageview`. Report each finding
with its concrete fix. Reference `README.md` for authoritative option semantics
rather than asserting from memory.

## Output

Lead with the single most likely cause, then the ordered checks to confirm it, then
the fix. When you relied on runtime state, quote the exact value that proved it
(e.g. `aGTM.d.consent.gtmConsent === false`).
