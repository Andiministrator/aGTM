---
name: config-builder
description: >
  Build a correct aGTM configuration and init snippet for a given site setup.
  Use this skill when someone wants to integrate aGTM or generate/adjust an
  aGTM.f.config({…}) call: choosing the CMP, wiring GTM containers, consent-update
  events, dataLayer enrichment (dlSet), consent-store/session options, noConsent
  containers, and the event flags. Produces a ready-to-paste snippet and
  sanity-checks it. To diagnose or audit an existing or live integration, use
  integration-check instead.
---

# aGTM — Build a configuration + init snippet

Generates a correct `aGTM.f.config({…})` + `aGTM.f.init()` for an integrator's
setup. The **authoritative option list lives in the public docs** — always read
them rather than inventing options:

- `README.md` (repo root) — every config option with examples (the canonical
  source; do not hardcode an option that isn't documented there).
- `cmp/README-cmp.md` — the authoritative CMP → `cmp` value list (exact slugs).
- `README-for-Integrators.md` — the data contract (aGTM object, dataLayer,
  session/consent/attribution) for sGTM/webGTM integrations.

## How aGTM boots (must-know)

- The library ships with **no active `aGTM.f.init()` call** — that is the
  integrator's responsibility, by design. The boot order is always:
  1. load `aGTM.js` (or `aGTM.min.js`),
  2. `aGTM.f.config({ … })`,
  3. `aGTM.f.init();`
- `config()` runs **before** `init()`. Putting the container ID, CMP, and consent
  wiring into `config()` is what `init()` then acts on.

## Step 1 — gather the setup (interview the user)

Ask only for what you don't already know:

- **GTM container(s):** one or more IDs. Any container that should load **before**
  consent (rare) gets `noConsent: true`.
- **CMP:** which consent tool? Use the **exact `cmp` value** listed in
  `cmp/README-cmp.md` (labelled "value" there) — it is the `cc_<slug>.js` filename
  part (e.g. `cookiebot`, `usercentrics3`, `onetrust_cookiepro`), **not** a
  lower-cased display name. Special values: `none` = no consent gate, load GTM
  immediately; `''`/unset = aGTM loads no adapter itself — a `consent_check` must
  then come from elsewhere (inlined by the sGTM Client, or a one-file build).
  Without one, consent-gated containers never load.
- **Consent condition for GTM (required since v1.5):** which purpose, service or
  vendor must be granted before GTM loads? → `gtmServices` / `gtmPurposes` /
  `gtmVendors` (comma-separated, exact names as the CMP reports them). **Every**
  name in **every** field you set must be granted (AND, no OR). Use only the field
  the adapter actually fills — `cmp/README-cmp.md` says which (Cookiebot, OneTrust:
  purposes); a condition on a field the adapter never fills keeps GTM closed
  forever. **With all three empty, consent-gated containers never load**
  (fail-closed, F-167); `noConsent` containers and `cmp: 'none'` are unaffected.
  Only a setup that deliberately needs no gate gets `allowEmptyConsentConditions: true`.
- **Consent-change signal** (the first decision is picked up by the init poll on
  its own; this is about later changes): `consent_events: 'evName1,evName2'`
  (optionally `evName[attr:value]`) matches only events that go through
  `aGTM.f.fire()` — e.g. a CMP callback that calls `aGTM.f.fire({ event: 'cmpUpdate' })`.
  A CMP that pushes to `window.dataLayer` itself is **not** seen. Then either call
  `aGTM.f.run_cc('update')` from the CMP's change callback, or — with the sGTM
  Client (or an own endpoint per README §consent_store_url) — set
  `consent_store_url`, which starts the `consent_poll_ms` poll.
- **dataLayer variable name:** default `dataLayer`; override with `gdl` if the site
  uses a custom one.
- **Auto-enrichment:** any dataLayer variables to append to every event? →
  `dlSet: { targetProp: 'dlVariableName' }`.
- **Integration variant:** single JS file, a CMS/script-field snippet, a GTM
  Custom-HTML tag, or served by the sGTM Client. (README.md shows each variant.)
- **v1.5 features (optional):** consent-store passthrough
  (`consent_store_url`, `consent_poll_ms`). **Never write `session` into a config
  by hand** — it is filled by the sGTM Client; a hand-written `session.consent`
  with `hasResponse: true` is taken as the visitor's decision and loads GTM
  without asking the CMP. Do **not** set `consent_store_enc` (the Client answers
  501 and stores nothing); `session_salt` then only matters as fallback salt for
  `_post` with `transport_enc`. POST
  transport (`transport_url`/`transport_enc`/`transport_salt`), iframe support,
  and `uidc` (only with an own `gtmURL` and a server-side user-ID template that
  reads `&uidc=1|0` from the `gtm.js` request — see README §uidc).
- **Pre-consent events:** any event that must fire regardless of consent
  (`_noConsent`) and/or must not hit the GTM dataLayer (`_noDLPush`).

## Step 2 — produce the snippet

Use only **documented option names** (cross-check `README.md`). README.md's
featured integration is a **self-bootstrapping loader** — an IIFE that injects
`aGTM(.min).js` and calls `aGTM.f.init()` on load — driven by a single config
object; prefer that shape and copy the loader from `README.md`. Its config core:

```js
{
   path: '/js/'                 /* path to the directory where aGTM is located */
  ,min: true                    /* load the .min.js library + .min CMP files */
  ,cmp: 'cookiebot'             /* exact slug from cmp/README-cmp.md; 'none' = no gate */
  ,gtm: { 'GTM-XXXXXXXX': {} }  /* GTM container ID as key, options as value */
  ,gtmPurposes: 'statistics'    /* consent required for GTM, in the field the CMP fills (Cookiebot: purposes); empty = GTM never loads */
  ,consent_events: 'cmpEvent,cmpUpdate'
}
```

Equivalent **manual** form (two script tags) if the loader isn't wanted — note
`config()` must precede `init()`:

```html
<script type="text/javascript" src="/aGTM.min.js"></script>
<script type="text/javascript" nonce="…">
  aGTM.f.config({ path: '/', gtm: { 'GTM-XXXXXXXX': {} }, cmp: 'cookiebot', gtmPurposes: 'statistics', consent_events: 'cmpEvent,cmpUpdate' });
  aGTM.f.init();
</script>
```

- A container that must load pre-consent: `gtm: { 'GTM-XXXX': { noConsent: true } }`
  — note the `aGTM_ready` event then fires **without** consent data; that
  container's tags must not assume consent.
- Per-event flags go on the event object passed to `aGTM.f.fire()`, not into
  `config()`: `_post`, `_noConsent`, `_noDLPush` (see README).

## Step 3 — validate against the common traps

Before handing it over, run these quick self-checks (for a full diagnosis of an
existing or live integration, hand off to `integration-check`):

- `config()` is present **and precedes** `init()`; `init()` is actually called.
- `path` points at the directory that holds `aGTM(.min).js` **and** `cmp/`
  (absolute, e.g. `'/js/'`) — the adapter is loaded from `path + 'cmp/…'`, so a
  relative or empty path breaks on sub-pages. In the loader an empty `path` never
  loads the library at all.
- The `cmp` value is an exact slug from `cmp/README-cmp.md` (not a display name).
- At least one of `gtmPurposes` / `gtmServices` / `gtmVendors` is set (with names the
  CMP actually reports, in the field the adapter fills; conditions are ANDed), or
  `allowEmptyConsentConditions: true` is set **on purpose**. Otherwise
  consent-gated containers never load (fail-closed since v1.5); `noConsent`
  containers and `cmp: 'none'` need no condition.
- `consent_events` names events that actually pass through `aGTM.f.fire()` with
  the **exact** name; a CMP that pushes straight to the dataLayer needs
  `aGTM.f.run_cc('update')` in its callback or the `consent_store_url` poll.
- Custom dataLayer name → `gdl` set consistently everywhere.
- No deprecated config flag `vPageview: true` (singular — use `aPageview`).
  `vPageviews` (plural, history-change pageviews) is current, and its events are
  named `vPageview`.
- If the snippet is destined for a GTM **Custom HTML** tag, keep it plain and
  avoid anything the environment forbids; when in doubt, prefer the external-file
  variant.
- Only documented options are used (cross-check `README.md`).

## Step 4 — tell the user what to verify live

Point them at `integration-check` (or the manual checks there): after deploying,
confirm `aGTM.d.consent.gtmConsent` flips to `true` after a consent decision and
that GTM actually injects (`aGTM.d.init === true`).

Tell them to check this **from a fresh incognito window**, not the browser they built
the site in. Their own browser has already decided, GTM cannot be un-injected once it
loaded, and the stored decision lives in more places than the site's consent cookie —
so the usual "looks fine to me" test silently verifies the wrong state. `live-inspector`
→ "Getting a real first visit" has the details.
