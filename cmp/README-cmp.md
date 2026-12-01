# aGTM - Supported Consent Tools (CMP)

## Table of Contents

- [What is it for?](#what-is-this-document-for)
- [General Usage](#general-usage)
- [No Consent Check](#no-consent-check)
- [Supported CMPs](#supported-cmps)
- [Debugging](#debugging)

---

## What is this document for?

This Documentation describes the options for the aGTM Configuration Parameter "cmp".
You'll find here a description for every supported Consent Tool.

---

## General Usage

This document describes the aGTM Configuration Parameter `cmp`. Read the aGTM README for other/general questions about aGTM.

Just to remember here an example of the aGTM configuration:

```javascript
aGTM.f.config({
   cmp: "cookiebot"
  ,gtm: { 'GTM-XYZ123': {} }
  ,gtmPurposes: "statistics"
});
```

The following chapters describe only the `cmp` Parameter.

---

## No Consent Check

If you don't need a Consent Check, you can use the following value for the `cmp` Parameter:

- `"none"`

GTM is then loaded immediately, without any consent gate: `gtmPurposes`/`gtmServices`/`gtmVendors` are ignored and every event goes straight to the dataLayer. Use it only where no consent is required. If you leave `cmp` empty instead, aGTM waits for a `consent_check` function that you provide yourself.

---

## Supported CMPs

Select the value of `cmp` from the following options of your CMP.
If you can't find your Consent Tool listed here, feel free to contact us.

With the sGTM Client, choose the same CMP under *Used CMP*; all adapters listed here are available there except the two JTL ones.

### Acris Cookie (Shopware)

Use the following value for the `cmp` Parameter:

- shopware_acris_cookie

### JTL Consent

Consent check for the JTL shop platform using the JTL Consent Manager.

Use the following value for the `cmp` Parameter:

- jtl_consent

Not offered in the sGTM Client's *Used CMP* list — load it as a standalone `cmp/` file or paste it as custom consent code.

### JTL EU Cookie

Consent check for the JTL shop platform using the JTL EU Cookie plugin.

Use the following value for the `cmp` Parameter:

- jtl_eu_cookie

Not offered in the sGTM Client's *Used CMP* list — load it as a standalone `cmp/` file or paste it as custom consent code.

### Perspective Funnel

Consent check for Perspective Funnel.

Use the following value for the `cmp` Parameter:

- perspectivefunnel

### PP Consent Manager (PixelPoint)

Consent check for the PixelPoint Consent Manager (`window.PPConsentManager`). Written
against its `filesVersion` 1.5.4 (read 2026-07-30) and confirmed working in a
production integration (operator report, same day).

Use the following value for the `cmp` Parameter:

- ppcm

This CMP stores one cookie per granted item — `ppcm-consent-category-<name>` for a
category (e.g. `statistics`, `media`, and the always-on essentials category) and
`ppcm-consent-service-<name>` for a service/content blocker (e.g. `youtube`).
Granted categories end up in `aGTM.d.consent.purposes`, granted services in
`aGTM.d.consent.services`, so configure `gtmPurposes: "statistics"` (or whichever
category your site uses for tracking) rather than `gtmServices`.

**A cookie's presence alone is not consent.** Its value is
`<consentVersion>,<timestamp>`, and the CMP's reader honours a cookie only while its
version field matches the site's current `consentVersion` (it also treats a second
field of `0` as not granted). Bumping `consentVersion` therefore voids every stored
decision and re-opens the banner. The verdict per item is delegated to the CMP's own
`hasConsentCategory()` / `hasConsentService()`, so that rule lives in exactly one
place; if the CMP object is not on the page (yet), the check returns `false` and aGTM
keeps polling — GTM is never loaded on a guess. No category name is hardcoded: the
always-on category comes from the site's banner template and occurs as both
`essential` and `essentials`.

Two things to know about your own setup:

- **How a decline is recognised.** Any interaction with the banner — accept *or*
  decline — stores at least the always-on essentials category (confirmed by the
  operator of a production deployment, 2026-07-30), so a decision that grants
  nothing still leaves evidence. The check therefore counts *any* category/service
  cookie whose version field matches the current `consentVersion` as an answer,
  rather than looking for a category by name: the essentials cookie qualifies
  either way, its name differs between banner templates (`essential` /
  `essentials`), and a name-only check would read a leftover cookie as an answer
  after a `consentVersion` bump — exactly when the CMP re-opens the banner. If a
  banner template ever stored nothing at all on decline, that visitor would leave
  no evidence and the check would keep returning `false`: GTM stays out (the safe
  direction), but no `declined` state is reported either.
- **Consent *changes* need a trigger.** aGTM detects the first decision through its
  own init poll. Anything after that — the visitor widening their selection, or
  revoking via the revocation link — is only picked up if something calls
  `aGTM.f.run_cc('update')`. The built-in 2000 ms CMP poll (`consent_poll_ms`) only
  starts when `consent_store_url` is set, so a standalone integration has no
  automatic path. Either register the CMP's own change hook:

  ```javascript
  // after aGTM.f.init(); PPConsentManager._onConsentChanged is undocumented but
  // stable in 1.5.4 — it takes a callback and is what the CMP uses internally.
  if (window.PPConsentManager && typeof PPConsentManager._onConsentChanged === 'function') {
    PPConsentManager._onConsentChanged(function () { aGTM.f.run_cc('update'); });
  }
  ```

  or poll yourself: `setInterval(function () { aGTM.f.run_cc('update'); }, 2000);`
- **A revoke deletes the cookies**, which by itself looks exactly like "never
  answered". Within a page load the check remembers that a decision was seen
  (`aGTM.d.ppcm_decided`) and reports the withdrawal as "decided, nothing granted",
  so the consent update propagates and the GTM gate closes. This needs one of the
  triggers above to be in place — and it is per page load by design: on the next
  load there is no stored decision, so the check reports "no response" and GTM
  stays out.

For diagnostics the check writes one `m_ppcm_scan` log entry per page load naming the
cookie prefix it searched and how many cookies matched — that is how you tell "the
visitor has not answered" apart from "the cookie prefix no longer matches".

### Secure Privacy

Consent check for Secure Privacy.

Use the following value for the `cmp` Parameter:

- secure_privacy

### Shopify Consent

Consent check for the Shopify built-in Customer Privacy API.

Use the following value for the `cmp` Parameter:

- shopify_consent

### Shopware 5 Cookie

Consent check for the Shopware 5 built-in cookie consent.

Use the following value for the `cmp` Parameter:

- shopware5_cookie

### Shopware 6 Cookie

Consent check for the Shopware 6 built-in cookie consent.

Use the following value for the `cmp` Parameter:

- shopware6_cookie

### Simple Cookie Regex Check

A generic consent check based on reading a cookie value via a regular expression. Useful as a fallback for custom or less common cookie banners.

Use the following value for the `cmp` Parameter:

- simple_cookie_regex_check

### Borlabs Cookie (Wordpress)

Use the following value for the `cmp` Parameter for Borlabs Version 2:

- borlabs2

And for Borlabs Version 3:

- borlabs3

### CCM19

Use the following value for the `cmp` Parameter:

- ccm19

### Clickskeks

Use the following value for the `cmp` Parameter:

- clickskeks

### Complianz (WordPress)

Consent check for the WordPress plugin Complianz (*complianz-gdpr*, https://complianz.io/).
Written against its banner script v7.5.5 and confirmed on a live opt-in installation.

Use the following value for the `cmp` Parameter:

- complianz

Granted categories go into `aGTM.d.consent.purposes` — Complianz uses the fixed names
`functional` (always granted), `preferences`, `statistics` and `marketing` — so configure
e.g. `gtmPurposes: "statistics"`. Services with an explicit per-service consent go into
`aGTM.d.consent.services`.

**When is there a decision?** Complianz has no API for that. Note that its
`cmplz_has_consent()` needs a category: called without one it reads a cookie that never
exists and is `false` for every visitor, even after "accept all". The check therefore uses
the banner status (`cmplz_get_banner_status() === "dismissed"`, cookie
`cmplz_banner-status`), which Complianz writes on every banner answer — accept, deny, save,
and closing the banner via X. Under opt-in, X grants nothing but `functional`.

Under the consent types `optout` and `other` no answer is required — Complianz itself
treats a missing category cookie as consent there, and so does this check (closing the
banner via X therefore keeps everything granted). With GeoIP the consent type is only known
after Complianz's region request has answered; until `window.wp_consent_type` is set the
check keeps waiting, so a default consent type can never open the gate early.

**No banner, no decision:** where Complianz shows no banner — banner disabled in the
plugin, no banner configured for the visitor's consent type, speed-test user agents
(Lighthouse, GTmetrix, Pingdom) — the banner status is never set and, under opt-in, GTM
stays off (fail-closed). Consent given only through a content
placeholder or the developer event `cmplz_consent_action` does not set the banner status
either and is not treated as a decision.

**Consent changes** are reported by Complianz only as DOM events on `document`, not via the
dataLayer. As soon as Complianz is present the check registers one listener on
`cmplz_fire_categories` and `cmplz_banner_status`. The two events of one decision are
bundled into a single run on the final state; a first decision runs `aGTM.f.call_cc()` (no
wait for the 500 ms init poll), every later one `aGTM.f.run_cc('update')` — including
"deny, then accept on the same page". No `consent_events` setup is needed.

### Consentmanager

Use the following value for the `cmp` Parameter:

- consentmanager

A Consentmanager that is blocked or not loaded (`window.__cmp` missing — typically an ad
blocker) is **no decision**: the adapter keeps reporting "no decision yet" and GTM does not load.
Up to v1.4.x it probed `cdn.consentmanager.net` after ten misses and, when that failed, reported
a decision with `blocked: true`, which loaded GTM (F-164). For such a visitor the library's
500 ms consent poll now runs for the whole page view, like for any visitor who never answers
the banner, and each tick adds one entry to the debug log `aGTM.l`.

### Cookiebot

Use the following value for the `cmp` Parameter:

- cookiebot

### Cookie First

Use the following value for the `cmp` Parameter:

- cookiefirst

### Klaro

Use the following value for the `cmp` Parameter:

- klaro

### Magento CC Cookie

Use the following value for the `cmp` Parameter:

- magento_cc_cookie

### Matomo Consent Check

Use the following value for the `cmp` Parameter:

- matomo

### Onetrust CookiePro

Use the following value for the `cmp` Parameter:

- onetrust_cookiepro

**How a decision is recognised (changed in adapter v1.2, 2026-08-13).** The check
asks `IsAlertBoxClosed()` — read from `OneTrust`, else from `Optanon` — and treats
it as authoritative: `false` means *no decision yet*, and the adapter returns
`false` so aGTM keeps waiting rather than loading GTM against an unanswered banner.

That replaced a gate built on `customPayload.Interaction > 0`. Measured on a live
site: that value was `1` on a page whose banner had never been touched, so aGTM
reported a consent state, injected GTM, and a GA4 `page_view` went out before the
visitor had any say. The category data alone cannot catch this — before a decision
it shows *only the non-selectable categories*, which is byte-for-byte what a
deliberate *deny all* looks like.

**What `IsAlertBoxClosed()` actually answers.** Read out of the shipped SDK
(5.11.0, 6.36.0, 202608.1.0): it is `OptanonAlertBoxClosed` cookie present **and**
no re-consent due. So it means *"an answer has been recorded"*, not *"the banner is
on screen"*. The cookie is written when the visitor closes the banner or the
preference centre, in soft opt-in mode, or through the SDK's own
`SetAlertBoxClosed()`.

> **Regions without a banner (adapter v1.3, finding F-198).** OneTrust can be
> configured to show **no banner at all** in a region (`ShowAlertNotice: false`, a
> geolocation rule). Outside soft opt-in nothing then ever writes that cookie, so
> `IsAlertBoxClosed()` stays `false` for the whole visit. Up to v1.2 aGTM kept
> waiting and **GTM never loaded for those visitors, silently**. Since v1.3 a real
> boolean `ShowAlertNotice: false` counts as the final answer: the adapter reports
> exactly the **default state of that rule's groups**, with the feedback
> `No banner shown (OneTrust geolocation rule)`. ⚠️ That is not "essential only": a
> no-banner rule is usually set up for opt-out / notice-only regions, where the groups
> default to *active* — the SDK then reports them as granted (`CONFIRMED`), and GTM
> loads with full consent. That is OneTrust's configuration speaking, not aGTM's
> choice; check the rule's group defaults if this surprises you. Whether GTM loads
> still depends on your condition table. Not yet verified live: that
> `ConsentIntegrationData.consentPayload` is already populated before any interaction
> in such a region — if it is not, the adapter keeps waiting as before. Check a tenant without backend access by reading its public rule
> set: `https://cdn.cookielaw.org/consent/<domainId>/<domainId>.json` (`RuleSet`) and
> `…/<domainId>/<ruleId>/<lang>.json` (`DomainData.ShowAlertNotice`).

`OneTrust` and `Optanon` are the same object on every SDK build checked
(`window.OneTrust = window.Optanon = …`), and `IsAlertBoxClosed` is created in the
same object literal as `GetDomainData`. The second lookup and the legacy fallback
in the adapter are therefore insurance against unknown or older builds — not a
known CookiePro trait.

### Orest Bida Cookie Consent

Use the following value for the `cmp` Parameter:

- orestbida_cookieconsent

### Sourcepoint

Use the following value for the `cmp` Parameter:

- sourcepoint

### Tramino

Use the following value for the `cmp` Parameter:

- tramino

### Usercentrics

Use the following value for the `cmp` Parameter for Usercentrics Version 2:

- usercentrics

And for Usercentrics Version 3:

- usercentrics3

---

## Debugging

You can check the output of the Consent Check within your Browser Console.

Open your Browser Console (Button "F12" in most cases), type `aGTM` and press "Enter".
You'll get the object of aGTM. Open it using the small arrow (click on "►").

Now you see a lot of data from aGTM, ordered by letters - but we need only a few pieces of data:

- "c" stands for configuration - here you can find, what configuration options were used by aGTM.

- "d" stands for data - here you find all data of aGTM (mostly within sub-objects).
  Following the information of "d" what we need:
  
  - "cm" - the Google Consent Mode signals last set by the *aGTM - Consent Mode* tag (absent if that tag is not used).
  
  - "consent" stands for Consent Information - here you'll find whether the consent was accepted or not (yet) and for what purposes/services the Consent was given.
    Following some explanations:
    
    - "hasResponse" - if this parameter is false, we have no consent information yet. If it is true, the consent information is available (either the user gave it, the CMP restored it from a cookie, or the sGTM Client handed in a stored decision).
    
    - "feedback" - this is a readable short information about the users choice.
    
    - "blocked" - only set by the sGTM Client's auto-denial preset (it mirrors the Client option "auto deny → load GTM"; the Clickskeks and Acris adapters merely default it to `false`). While it is present, it is the value of `gtmConsent` whenever consent conditions are configured but do not match (with no conditions at all, `gtmConsent` stays `false` — unless `allowEmptyConsentConditions`, `cmp: 'none'` or the iframe mode lift the gate). aGTM removes it before every re-read of the CMP (every consent update); Clickskeks and Acris then set it to `false` again. A CMP blocked by an ad blocker does **not** set it: that is simply "no decision yet" (see Consentmanager above).

---
