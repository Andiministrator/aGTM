# aGTM - a Galactic Tagging Modulator

![aGTM - a Galactic Tagging Modulator](assets/aGTM-100px.png)

## Which document do you need?

| I want to … | Read |
|---|---|
| add aGTM to a website | this file |
| read aGTM's data in (server-side) GTM — session, consent, attribution | [README-for-Integrators.md](README-for-Integrators.md) |
| serve aGTM from my own server-side GTM | [sgtmClient/README.md](sgtmClient/README.md) |
| know which dataLayer events arrive, and when | [EVENTS.md](EVENTS.md) |
| answer a privacy review — what is sent, to whom, when, and what is the default | [PRIVACY-DATAFLOW.md](PRIVACY-DATAFLOW.md) |
| debug a live integration in the browser | [devtools-extension/README.md](devtools-extension/README.md) — the aGTM Inspector |
| work on the library itself | [README-for-Developers.md](README-for-Developers.md) |

🇩🇪 Kurzeinstieg auf Deutsch: [README.de.md](README.de.md) · Interactive test page: [playground/index.html](playground/index.html)

---

## Table of Contents

- [What is it for? - General Information](#what-is-it-for----general-information)
- [Integration and Usage](#integration-and-usage)
- [Configuration options](#configuration-options)
- [Consent Handling](#consent-handling)
- [Optout](#optout)
- [Integration options for Google Tag Manager](#integration-options-for-google-tag-manager)
- [Loading a GTM environment (staging / preview)](#loading-a-gtm-environment-staging--preview)
- [POST Transport](#post-transport)
- [GTM Custom Templates for the use with aGTM](#gtm-custom-templates-for-the-use-with-agtm)
- [DataLayer Events that aGTM uses](#datalayer-events-that-agtm-uses)
- [Extensions](#extensions)
- [Troubleshooting](#troubleshooting)
- [Debugging](#debugging)
- [Frequently Asked Questions (FAQ)](#frequently-asked-questions--faq-)
- [Author and Contact](#author-and-contact)
- [Changelog](CHANGELOG.md)

---

## What is it for? - General Information

aGTM can help you to make your life easier, if you use the Google Tag Manager depending on user consent.

### In short

The “aGTM” provides functions for an easier and more data privacy friendly integration/handling of Google Tag Manager. By default, GTM is not loaded until a consent decision is available; which conditions have to be met is defined by the **Consent Check Conditions** of your setup, and a few documented options deliberately relax this — see [When aGTM loads GTM without a consent decision](#when-agtm-loads-gtm-without-a-consent-decision). In addition there is some basic functionality provided for the use in GTM Custom Templates. And there are some cool GTM Custom Templates ...

### Something more detailed

Handling Google Tag Manager and (cookie) consent is often very tiring and frustrating.
Especially when, for example, eCommerce events come into the GTM dataLayer, but the consent information only comes later, the setup in Google Tag Manager becomes difficult.
If there is also a requirement to use Google Consent Mode with GTM, further problems arise.
This Javascript library replaces the normal code to integrate the Google Tag Manager into the website.
The advantage is that the (cookie) consent information is already available before the Google Tag Manager is loaded. Or (in other words) in the default setup the Google Tag Manager is only loaded once the consent decision is available. And (depending on the configuration) only if the visitor has agreed to the delivery of the GTM in the consent banner - so it is also a very data protection-friendly solution.
In any case, with the GTM setup you no longer have to worry about whether and when the consent is available, but can take care of the actual setup.

### Even more information

Feel free to use or change the code. If you have suggestions for improvement, please write to me.
**Licence:** Apache 2.0 License
**Repository:** [Github aGTM Repository](https://github.com/Andiministrator/aGTM)

---

## Integration and Usage

The easiest way to create the integration code for aGTM is to use the aGTM Configurator:
[aGTM Configurator](https://andiministrator.github.io/aGTM/configurator/index.html)

Now some help for the usage with the integration code of aGTM:

### Complete shortened integration code example

Here a shortened integration Code of aGTM.
Please don't use this code as it is, the code lines are not complete - it is just to show the order of Code.

```html
<!-- aGTM Start -->
<script type="text/javascript">
// aGTM Library
window.aGTM=window.aGTM||{},... /* Place your minified aGTM Code in this line */
// CMP Check function
aGTM.f.consent_check=function(e){... /* Place your minified CMP Function Code in this line */
// aGTM Configuration
aGTM.f.config({
   gtm: { 'GTM-XXXXXXXX': {} }
  ,gtmServices:'Google Tag Manager'
});
// aGTM Init
aGTM.f.init();
</script>
<!-- aGTM End -->
```

### Recommended Integration Variant: One-File Usage in explained steps

With this integration variant you get out a Javascript code, which conatins all you need. You can use this code either to have just one Javascript file or to integrate it in a CMS script field, or GTM container or whatever you have.

1. **Insert the consent_check function code to the aGTM.js**
   Open the aGTM.js (or better aGTM.min.js) file with your Text- or Code-Editor and place your cursor at the end of the file.

2. **Get the code of the consent_check function and paste it to the aGTM file**
   Now you need to know, which Consent Tool (Cookie Banner) you use for your website. See the point "cmp" in the chapter "Configuration options" for available Consent Tools.
   You'll find a folder with the name "cmp" within the project folder. This folder contains different files, two files for one Consent Tool (each in a normal and a minimized version). Open the file for your Consent Tool in a Text- or Code-Editor (we recommend to use the minimized version).
   Copy the file's code to your clipboard.
   _Notice:_ You don't need to copy the first part of the file. You can start from the part with `aGTM.f.consent_check = function `...
   Open the aGTM.js file (or aGTM.min.js), go to the end of the file and press <Enter> for a new line.
   Paste the copied code for the CMP function and press <Enter> again for another new line.
   Leave the file open.

3. **Add the configuration**
   Now we need to add the configuration after the inserted consent_check function.
   Use the following (minimal) code as example and change the settings to your needs.
   To understand, what settings you can use and what the meaning of each setting is, read the chapter "Configuration options".
   Example (minimal) integration code:
   ```javascript
   aGTM.f.config({
      gtm: { 'GTM-XXXXXXXX': {} } /* your GTM Container - with ID, ...*/
     ,gtmServices: 'Google Tag Manager' /* The service(s) that must be agreed to in order to activate the GTM (comma-separated). Use the field your CMP fills: services, purposes or vendors - see cmp/README-cmp.md (Cookiebot, OneTrust: gtmPurposes) */
   });
   ```

4. **Add the init function**
   Go to the end of the file (after the just inserted configuration) and press <Enter> for a new line.
   Insert the following code:
   ```javascript
   aGTM.f.init();
   ```

5. **Save the aGTM file and use it**
   Now the code is complete. Save it and add it to your website templates.
   Here a (minimal) example of code with Cookiebot as cmp function for the One-File-Usage what has to be after the normal aGTM code:
   ```javascript
   aGTM.f.consent_check=function(n){if("string"!=typeof n||"init"!=n&&"update"!=n)return"function"==typeof aGTM.f.log&&aGTM.f.log("e10",{action:n}),!1;if(aGTM.d.consent=aGTM.d.consent||{},"init"==n&&aGTM.d.consent.hasResponse)return!0;if("object"!=typeof Cookiebot)return!1;var e=Cookiebot;if("boolean"!=typeof e.hasResponse||"object"!=typeof e.consent)return!1;if(!e.hasResponse)return!1;var o=aGTM.c.purposes?aGTM.c.purposes.split(","):[],t=0,a=0;for(k in e.consent)"stamp"!=k&&"method"!=k&&"boolean"==typeof e.consent[k]&&(a++,e.consent[k]&&(t++,o.push(k)));aGTM.d.consent.purposes=o.length>0?","+o.join(",")+",":"";var s="Consent available";return 0==a?s="No purposes available":t<a?s="Consent (partially or full) declined":t>=a&&(s="Consent accepted"),aGTM.d.consent.feedback=s,"string"==typeof e.consentID&&(aGTM.d.consent.consent_id=e.consentID),aGTM.d.consent.hasResponse=!0,"function"==typeof aGTM.f.log&&aGTM.f.log("m2",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};
   aGTM.f.config({
      gtm: { 'GTM-XXXXXXXX': {} }
     ,gtmPurposes: 'statistics'
   });
   aGTM.f.init();
   ```
   The first line is the content of `cmp/cc_cookiebot.min.js` from `aGTM.f.consent_check=` onward — copy it from that file rather than from here, so you get the current version.
   _Notice:_ If you want to insert the code into a HTML template, don't forget to add `<script>` before and `</script>` after the code.
   You can also use the code in a GTM container (as Custom HTML Code).
   We recommend to minify the code (e.g. with https://minify-js.com/). This concerns your own integration snippet only — the shipped `aGTM.min.js` is already minified, and nothing in aGTM depends on function names.

6. _optional_ **Send events**
   Pleas use our GTM templates (find it in the folder "gtm") for a lot of auto-events.
   You can also use the integrated aGTM fire function to send events using Javascript:
   ```javascript
   aGTM.f.fire({ event:'button_click', button:'Sign Up Button' });
   ```

### Alternative Integration Variant: Web-Folder-based Usage in explained steps

This is the normal usage, where you upload the aGTM folder to your webserver.
_There is also a possibility to use it just in one file (or Javascript code), see the previous chapter for that._
To use it as normal, follow these steps:

1. **Upload the necessary files**
   Upload the necessary files, that means at least the library itself (aGTM.js and/or the minified version aGTM.min.js) and the directory with the consent check function files.
   Assuming you uploaded aGTM direct to a directory "js", it should at least look like this:
   ```
   js/
     |--> cmp/
     |      |--> cc_ccm19.js
     |      |--> cc_ccm19.min.js
     |      |--> cc_magento_cc_cookie.js
     |      |--> ...
     |      `--> index.html
     |--> aGTM.js
     `--> aGTM.min.js
   ```

2. **Add the aGTM integration (with the configuration) script to your website templates**
   To understand, what settings you can use and what the meaning of each setting is, read the chapter "Configuration options".
   Here we give you an integration example with the most of available configuration options. In a normal setup you need just a few of them.
   Example integration code:
   ```html
   <!-- aGTM Start -->
   <script type="text/javascript" id="aGTMcontainer" nonce="abc123">
   (function(c){
   var w=window,d=document;w.aGTM=w.aGTM||{};aGTM.d=aGTM.d||{};aGTM.d.f=aGTM.d.f||[];aGTM.f=aGTM.f||{};aGTM.f.fire=aGTM.f.fire||function(o){aGTM.d.f.push(o);};
   aGTM.c=c;var s='script',t=d.createElement(s),m=c.min?'.min':'',p=c.path||'';if(p.length>0&&p.substring(p.length-1)!=='/')p+='/';if(p)t.src=p+'aGTM'+m+'.js';t.nonce=(d.currentScript&&d.currentScript.nonce)||'';t.async=true;
   t.onload=function(){(aGTM.f.init?aGTM.f.init:function(){console.warn('aGTM.f.init missing');})();};d.head.appendChild(t);
   })({
   /* aGTM Config Start */
      path: '/js/' /* (relative) path to the directory where aGTM is located, e.g. '/js/'' */
     ,min: true /* inject the files as minified versions */
     ,cmp: 'cookiebot' /* Type of Consent Tool (Cookie Banner) you use in lower case, e.g. 'cookiebot'. See chapters below for possible options. */
     ,nonce: '' /* Nonce for the scripts aGTM injects; leave it empty to reuse the nonce the loader above passed on (must match your CSP exactly, case included) */
     ,gtm: { 'GTM-XXXXXXXX': {} } /* your GTM Container - with ID, ... */
     ,gtmPurposes: 'statistics' /* The purpose(s) that must be agreed to in order to activate the GTM (comma-separated). Cookiebot reports categories: necessary, preferences, statistics, marketing */
     ,gtmServices: '' /* The service(s) that must be agreed to (comma-separated), e.g. 'Google Tag Manager' - only for a CMP that reports services (e.g. Usercentrics, Borlabs, CCM19); every condition that is set must match, so leave it empty for Cookiebot */
     ,gtmVendors: '' /* The vendor(s) that must be agreed to (comma-separated) - only for a CMP that reports vendors; leave it empty otherwise */
     ,gdl: 'dataLayer' /* Name of GTM dataLayer */
     ,dlStateEvents: true /* Fire GTM dataLayer Events aDOMready and aPAGEready */
     ,useListener: false /* Use an event listener to check the consent (true). If it is false, a timer will be used (default) to check the consent */
     ,consent_events: 'cmpEvent,cmpUpdate' /* string with consent events (comma-separated) for updating the consent (leave it blank you you don't know, what it is) */
   /* aGTM Config End */
   });
   </script>
   <!-- aGTM End -->
   ```
   The loader passes the nonce of its own `<script>` element on to the `aGTM.js` tag it creates, so the example also works under a nonce-based CSP. `path` must be set: with an empty `path` the loader loads nothing.

3. _optional_ **Send events**
   You can now send events using the following command:
   ```javascript
   aGTM.f.fire({ event:'button_click', button:'Sign Up Button' });
   ```

---

## Configuration options

There are a lot configuration options. But you need only to use the options, where you want another setting as the default value.

### debug

If this is true, the optout cookie will be ignored

- Type: boolean
- Example: `true`
- Default: `false`

### path

The (relative) path to the directory where aGTM is located, e.g. '/js/''
aGTM also loads the CMP adapter from it (`<path>cmp/cc_<cmp>.min.js`, or `.js` with `min: false`). In the Web-Folder loader snippet an empty `path` means that `aGTM.js` itself is not loaded at all.

- Type: string
- Example: `'/js/'`
- Default: `''`

### cmp

Type of Consent Tool (Cookie Banner) you use in lower case, e.g. 'cookiebot'.
Find the available options in the document [aGTM - Supported Consent Tools (CMP)](cmp/README-cmp.md).
Use `none` to skip the Consent Check.

- Type: string
- Example: `cookiebot`
- Default: `''`

### min

Inject the files as minified versions

- Type: boolean
- Example: `false`
- Default: `true`

### nonce

Nonce value for the file injections. If it is set, the nonce will be added to all script-injections. If it is empty, aGTM uses the nonce of the `<script>` element that loaded it (read while `aGTM.js` runs, via `document.currentScript`), so a loader that passes its own nonce on is enough.

- Type: string
- Example: `ABC123`
- Default: `''`

### useListener

Use an event listener to check the consent (true). If it is false, a timer will be used (default) to check the consent.
You should add the following command to your Consent Event Listener:
`aGTM.f.call_cc();`
The function returns `true`, if the consent info has loaded successful, otherwise `false`.
Make sure, that the aGTM lib is loaded before the event listener runs!*
If you don't know what that means, leave this option to false (default).
For more information, read the chapter "[Use Event Listeners instead of the default timer](#use-event-listeners-instead-of-the-default-timer)".

- Type: boolean
- Example: `true`
- Default: `false`

### iframeSupport

Enables aGTM inside an iframe context. When set to `true` and the page is running inside an iframe (`window.self !== window.top`), aGTM automatically grants consent and injects GTM — bypassing the normal CMP consent check. The iframe then listens for messages from the parent frame via `postMessage`.
Use this if you want to run GTM inside an iframe without requiring its own consent banner.
If the page is not an iframe, this setting has no effect.

- Type: boolean
- Example: `true`
- Default: `false`

### gdl

Name of GTM dataLayer

- Type: string
- Example: `'dataLayer'`
- Default: `'dataLayer'`

### dlOrgPush

If the (GTM-)original dataLayer.push Function is changed (hooked), send an exception event ("log") or use the original dataLayer.push ("use") or replace the hooked dataLayer.push ("restore"). If you don't want to use it, leave it blank.
Possible Values:
- ""
  Do nothing.
- "log"
  Push an `exception` event (`errtype: "DL Error"`) once per page, with the hook's source (`fct_hook`), the URL of the script that set it (`fct_hook_src`, without query string; `inline` for an inline script of the page, `blob` for a blob: script, empty if unknown) and GTM's original (`fct_orig`). All three non-empty values send this event.
- "use"
  Use the original (GTM) dataLayer.push function if it was overwritten (hooked) instead of the new (hooked) one.
- "restore"
  Restores the overwritten (hooked) dataLayer.push function with the original (GTM) one.

- Type: string
- Example: `"log"`
- Default: `""`

### dlStateEvents

Fires the GTM dataLayer Events `aDOMready` (DOM content loaded) and `aPAGEready` (page fully loaded), once per page each, only after GTM was injected with consent (unlike `aGTM_*` events, which bypass the consent gate)

- Type: boolean
- Example: `true`
- Default: `false`

### aPageview

Fires `aPageview` right after `aGTM_ready` when the first GTM container is injected (not tied to the page's load event). With a `noConsent` container this usually happens before the consent decision (see `gtm` → noConsent).

- Type: boolean
- Example: `true`
- Default: `false`

### vPageview (deprecated)

Fires `vPageview` right after `aGTM_ready` when the first GTM container is injected (not tied to the page's load event). With a `noConsent` container this usually happens before the consent decision (see `gtm` → noConsent).
**Attention!** The option `vPageview` was replaced by `aPageview` in aGTM 1.4 and will be removed in aGTM 2.0. The `vPageview` event of *vPageviews* (virtual pageviews) is not affected.

- Type: boolean
- Example: `true`
- Default: `false`

### vPageviews

Send (dataLayer) Events if the URL changes, but no page reload takes place (virtual Pageviews through History Change).
The GTM dataLayer Event for a virtual Pageview has the event name `vPageview`.
aGTM detects URL changes via `popstate`/`hashchange` event listeners and — where the browser supports it — by intercepting `history.pushState`/`replaceState` with a Proxy. See also `vPageviewsTimer` and `vPageviewsFallback` below.

- Type: boolean
- Example: `true`
- Default: `false`

### vPageviewsTimer

Polling interval in milliseconds for detecting URL changes when `vPageviews` is enabled.
Set to `0` (default) to disable polling entirely and rely solely on the Proxy/event-listener approach.
When set to a value > 0 and `vPageviewsFallback` is `false`, polling runs **always** alongside the other mechanisms.
When set to a value > 0 and `vPageviewsFallback` is `true`, polling runs **only** when the browser does not support the ES6 Proxy API.

- Type: number (milliseconds)
- Example: `500`
- Default: `0`

### vPageviewsFallback

Controls whether `vPageviewsTimer` polling is used as a fallback only (true) or always (false).
Only relevant when `vPageviewsTimer` is set to a value > 0.
- `false` (default): polling runs always if `vPageviewsTimer` > 0, regardless of Proxy support
- `true`: polling runs only if the browser does not support the ES6 Proxy API

- Type: boolean
- Example: `true`
- Default: `false`

### sendConsentEvent

If it set to true, a separate Consent Event named `aGTM_consent` will be fired once, when a GTM container is loaded while a consent decision is available — normally the consent-gated container. A `noConsent` container loaded before the decision does not trigger it.

- Type: boolean
- Example: `true`
- Default: `false`

### jsErrors

Capture JavaScript errors of the page as `exception` events (`errtype: "JS Error"`). Each
event carries the error message with script URL, line and column, and `browser` built from
`navigator.appCodeName | appName | appVersion | platform` (`appVersion` is effectively the
User-Agent). Capture starts with `aGTM.f.init()`; the events go through `aGTM.f.fire()` and
wait for consent — with one exception: `aGTM_ready` carries the queued events (`hastyEvents`) and every error message (`aGTM.errors`, not capped), and a `noConsent` container usually receives it before the decision (F-253). The first 5 errors are pushed as events, up to 100 counted.
`false` installs no error listener at all. Only a real boolean counts — any other value
keeps it on.

- Type: boolean
- Example: `false`
- Default: `true`

### gtm

The object with the GTM containers to inject (GTM container ID as key, options as value).

- Type: object
- Simple Example: `{ 'GTM-XXXXXXXX': {} }`
- Default: `undefined`
- Possible Options:
  - **noConsent**
    This GTM has to be fired without consent check.
    This container is loaded at `aGTM.f.init()`, usually before any consent decision. aGTM fires **no** extra event for it. `aGTM_ready` (and, with `aPageview`, `aPageview`) reaches it when it loads — normally before the decision. `aGTM_consent` (only with `sendConsentEvent: true`) is fired by the first container that loads while a consent decision exists: usually a consent-gated container after the decision. Exception: without `cmp` (one-file build, sGTM Client) and without `useListener`, aGTM asks the CMP once synchronously before loading the `noConsent` container, and an sGTM Client preset (`session`) can carry a stored decision — then, for a visitor who has already decided, `aGTM_ready` and `aGTM_consent` come after that decision. To get the decision into a noConsent container, use `consent_events`/`aGTM_consent_update` or read `aGTM.d.consent`.
    The consent state is not changed by it: events sent via `aGTM.f.fire()` still wait for consent unless they carry `_noConsent`.
    _Attention!_ The "aGTM_ready" event could be fired without consent information - keep care if you use other GTM container.
    - Type: boolean
    - Example: `true`
    - Default: `false`
  - **gtmURL**
    If you use an own url to the GTM (e.g. using the serverside Google Tag Manager), you can set your URL here. Leave it blank if you don't know what this means.
    If this option is not set (or if it is empty) the standard GTM URL will be used (https://www.googletagmanager.com/gtm.js).
    - Type: string
    - Example: `'https://tm.my-own-website.org/my-gtm.js'`
    - Default: `''`
  - **gtmJS**
    Possibility to give the GTM JS direct as Javascript content, but Base64-encoded. In this case, no external JS script will be loaded.
    Exception: when GTM Preview / Tag Assistant is detected (`?gtm_debug=` in the URL, a Tag Assistant referrer, or the session cookie `aGTMdebug` that aGTM then sets), `gtmJS` is not used and `gtm.js` is loaded from `gtmURL` (or Google), so the preview can attach.
    - Type: string
    - Example: The content of the JS file https://www.googletagmanager.com/gtm.js?id=GTM-XYZ123
    - Default: `''`
  - **env**
    Environment string (leave it blank you you don't know, what it is)
    - Type: string
    - Example: `'&gtm_auth=ABC123xyz&gtm_preview=env-1&gtm_cookies_win=x'`
    - Default: `''`
  - **idParam**
    URL Parameter Name for the GTM ID
    - Type: string
    - Example: `'st'`
    - Default: `''` (= `id`)
  - *Other keys*
    Any other key is stored in `aGTM.c.gtm[id]` but ignored by aGTM (e.g. a `comment`). GTM's own debug mode is not switched by it; see [Debugging](#debugging).
    - Example with options: `{ 'GTM-XXXXXXXX': { env:'&gtm_auth=ABC123xyz&gtm_preview=env-1&gtm_cookies_win=x', comment:'Client XYZ' } }`
  - *comment*
    - Type: string
    - Example: `'Client XYZ'`

### gtmPurposes

The purpose(s) that must be agreed to in order to activate the GTM (comma-separated).
**Leaving all three of `gtmPurposes`/`gtmServices`/`gtmVendors` empty is fail-closed since
v1.5** — GTM is then not loaded at all; see [`allowEmptyConsentConditions`](#allowemptyconsentconditions).

- Type: string
- Example: `'Functional'`
- Default: `''`

### gtmServices

The services(s) that must be agreed to in order to activate the GTM (comma-separated)

- Type: string
- Example: `'Google Tag Manager'`
- Default: `''`

### gtmVendors

The vendor(s) that must be agreed to in order to activate the GTM (comma-separated)

- Type: string
- Example: `'Google Inc'`
- Default: `''`

### allowEmptyConsentConditions

Load GTM even though `gtmPurposes`, `gtmServices` and `gtmVendors` are **all** empty, i.e.
run no consent gate at all.

Default `false` means fail-closed: with no requirement configured, aGTM does not load GTM.
Up to v1.4 the opposite applied — every `chelp()` check answers “nothing required →
satisfied”, so an empty configuration granted consent to everybody, including a visitor who
had just rejected everything.

Set this to `true` only if you deliberately want no gate — for instance a container that
carries nothing requiring consent. It cannot weaken a requirement you did configure: with
at least one of the three set, the flag has no effect.

If GTM stopped loading after upgrading to v1.5, this is the first thing to check — and the
fix is usually a missing requirement, not this flag. aGTM writes one log entry
(`m_consent_no_conditions`) in that case, readable via `aGTM_debug.js` or the aGTM
Inspector.

- Type: boolean
- Example: `true`
- Default: `false`

### uidc

The consent requirement for a server-side user-ID cookie, so that the request for `gtm.js`
can say whether it is granted. The sGTM container that serves `gtm.js` has no consent
signal of its own on that request; with this option set, aGTM appends `&uidc=1`
(requirement granted) or `&uidc=0` (not granted, or no decision yet) to it.

- Type: object `{ service, purpose, vendor, any }` with string values. One of the three
  granted is enough; each is matched literally against the consent string (one name, no
  list, no trimming), exactly as the sGTM Client matches it. With all three empty,
  `any: true` grants on any explicit consent answer — note that this includes "deny all"
  when the CMP still reports its essential services then. A value that is not a string
  counts as empty.
- Example: `{ service: 'UserID' }`
- Default: `null` (no parameter is sent)

Sent whenever the container has a `gtmURL` set — whatever address it names, **including
Google's own `https://www.googletagmanager.com/gtm.js` written there explicitly**. Only
without a `gtmURL` (aGTM's built-in Google default) is it left out. The sGTM Client's
container table pre-fills *GTM Container URL* with Google's address, so with a user-ID
cookie requirement Google receives this parameter unless you change or clear that column.
A receiver must read a missing parameter as "not granted".

**The value is a snapshot taken when `gtm.js` is requested.** It is not updated when the
visitor changes the decision later on the same page, so a receiver must use it for that
request only and not store it (e.g. in a cookie) for later hits. A `noConsent` container
that loads before any decision gets `uidc=0`; with a stored consent delivered as preset it
gets the answer of that consent.

The aGTM sGTM Client sets this option from its *Consent Service / Purpose / Vendor* fields
(or *Create the user ID cookie without a consent requirement*), except under *Cookie Mode:
Never*. It reports the **consent**, not the Client's own cookie rule: under *Always* the
Client writes its cookie regardless and `uidc` may still say `0`. A standalone integrator
sets the option by hand (since v1.5).

### gtmAttr

Additional HTML attributes to add to the GTM `<script>` tag. Useful e.g. for CMP attribute-based consent systems that require a specific `data-*` attribute on the script tag.

- Type: object
- Example: `{ 'data-cmp-ab': 'c905' }`
- Default: `null`

### dlSet

Object that maps event property names to GTM dataLayer variable names. When set, aGTM reads the specified variables from the GTM dataLayer and appends them to every event fired via `aGTM.f.fire()` **once the GTM container `gtmID` (by default the first key of `gtm`) has loaded** — events fired earlier, including the ones queued before consent, are not enriched. A variable that is `undefined` is not added.

- Type: object (key: target property name, value: dataLayer variable name)
- Example: `{ 'userId': 'user_id' }` — reads the GTM dataLayer variable `user_id` and adds it as `userId` to every event
- Default: `{}`

### gtmID

The GTM container whose dataLayer model `dlSet` reads from (`google_tag_manager[gtmID]`). Only needed with several containers in `gtm`, if `dlSet` should read from another one than the first.

- Type: string
- Example: `'GTM-YYYYYYYY'`
- Default: `''` (= the first key of `gtm`)

### consent_events

string with consent events (comma-separated) for updating the consent
For more Information, read the chapter [Updating Consent Information](#updating-consent-information)

- Type: string
- Example: `'cmpEvent,cmpUpdate'`
- Default: `''`

### user_id

Optional logged-in user CRM ID. aGTM only keeps it in `aGTM.c.user_id` (read it from there in a GTM JavaScript Variable); the library itself does not use it, and it does **not** populate `aGTM.d.session.uid` — that value comes only from the sGTM Client's session preset.

- Type: string
- Example: `'u-12345'`
- Default: `''`

### session_salt

Numeric salt used to obfuscate the consent-store POST payload (when `consent_store_enc: true`). Also serves as a fallback salt for the POST transport feature when no per-event salt and no `transport_salt` is configured. Same algorithm as `aGTM.f.enc()` (Base64 + Caesar shift — obfuscation, not encryption).

- Type: number (integer ≥ 1)
- Example: `42`
- Default: `0` (no obfuscation)

### consent_store_url

POST endpoint that aGTM sends consent diffs to (Phase 3 of the v1.5 redesign). The sGTM Client handler manages the user-ID cookie AND persists the consent into the Session API record so the next library load returns it via `cfg.session.consent`. When the library is served by the sGTM Client, this URL is built **browser-side** at config time from `document.currentScript.src` + the fixed path `/aGTMconsent` — works under any reverse-proxy prefix transparently. Standalone integrators set this manually. Empty string disables the diff/store mechanism.

- Type: string
- Own endpoint (no sGTM Client): it receives `text/plain` with credentials and must answer with
  exact-origin CORS — see [README-for-Integrators](README-for-Integrators.md) §"The consent-store endpoint".
- Example: `'https://sgtm.example.com/aGTMconsent'`
- Default: `''`

### consent_store_enc

If `true`, the consent-store POST payload is obfuscated using `session_salt`.

> **Leave this off.** Obfuscation is Base64 + Caesar shift (`aGTM.f.enc`) — trivially reversible, no key
> material — so it is *not* encryption and must not be claimed as one. More importantly, no server-side
> decoder exists: the sGTM Client answers an obfuscated body with `501 Not Implemented` and stores
> nothing, so turning this on silently disables your entire server-side consent persistence.

- Type: boolean
- Example: `true`
- Default: `false`

### consent_poll_ms

Interval (ms) for the periodic CMP state-change poll started after the first successful init. Set to `0` to disable polling. Only takes effect when `consent_store_url` is set. Catches CMPs that emit consent-update events via direct `window.dataLayer.push()` (CCM19, Cookiebot, Usercentrics, …) — bypassing `aGTM.f.fire()` and the `consent_events` matcher — so the diff/POST mechanism still triggers. Default `2000` is a reasonable balance between latency and CPU. Not started with `useListener: true` — there, call `aGTM.f.run_cc('update')` from your CMP's change listener (or use `consent_events`).

- Type: number (≥ 0)
- Example: `1000`
- Default: `2000`

### session

Pre-populated session object from the sGTM Client. Accepted when it is an object with a `sid`, `consent`, `attribution` or `source` field. When the optional `consent` block is valid (`hasResponse: true`, `services` is a string), aGTM seeds `aGTM.d.consent` + `aGTM.d.consent_hash` from it and triggers a synchronous `call_cc()` at the end of `config()`, so GTM can inject on the first tick without waiting for the CMP — provided `aGTM.f.consent_check` is already defined (inline, as the sGTM Client serves it) and the preset meets your consent conditions. The Client's auto-denial preset is the exception: the CMP is asked first (see [Server-side auto-denial](#server-side-auto-denial-sgtm-client)). Standalone integrators usually leave this unset.

- Type: object
- Example: `{ sid: 's-123', uid: 'u-42', consent: { hasResponse: true, services: ',svc1,' } }`
- Default: `null`

### transport_url

Endpoint URL for direct HTTP POST transport to a server-side backend (e.g., a sGTM collect endpoint or custom collection server). When set, events can be sent via `_post: true` in `aGTM.f.fire()`.

- Type: string
- Example: `'https://collect.example.com/ae'`
- Default: `''`

### transport_enc

Enable obfuscation of POST payloads using Base64 + Caesar shift encoding. This is obfuscation, not
encryption: it is trivially reversible and carries no key material, so do not list it as an encryption
measure in a record of processing activities.
Only takes effect with a salt ≥ 1 (`transport_salt`, else `session_salt`); with no salt the payload is sent unobfuscated.

- Type: boolean
- Example: `true`
- Default: `false`

### transport_salt

Numeric salt for POST payload obfuscation. Must be an integer ≥ 1. If not set, `session_salt` is used as fallback.

- Type: number
- Example: `42`
- Default: `0` (no obfuscation)

---

### Accessing session state

After `aGTM.f.config()` runs (typically right at page-load when the library is served by the sGTM Client), the session result is available in two places:

- **`aGTM.d.session`** — the full session object passed in via `cfg.session` (empty `{}` if no session was supplied). When the sGTM Client's Sources API integration is enabled, it also carries the captured non-meta fields — notably **`aGTM.d.session.source`** (the affiliate source / `?source=` value by last-cookie-win), readable in webGTM via a plain "JavaScript Variable" pointing at `aGTM.d.session.source`.
- **`aGTM.d.attribution`** — keyed-by-method attribution object populated from `cfg.session.attribution` (sGTM Client) merged with the current URL/referrer. Empty `{}` when no attribution preset is supplied. Read fields like `aGTM.d.attribution.last_touch.sou`. See [Developer Documentation → Attribution](README-for-Developers.md#attribution-hybrid-merge) for the per-field merge rules.
- **`aGTM.d.session_status`** — consent-sync lifecycle string, readable from GTM Custom Variables or any JS on the page:

One of `""` (feature inactive), `"preset"`, `"preset_with_consent"`, `"synced"` or
`"confirmed"`. **What each value means and when it is set:**
[README-for-Integrators.md → Session status](README-for-Integrators.md#session_status-lifecycle)
— that table is the canonical one; this file deliberately does not repeat it, because
five copies of it had already started to drift apart.

Example use in a GTM Custom Variable (JavaScript Variable type):
```javascript
function() { return window.aGTM && window.aGTM.d ? window.aGTM.d.session_status : ''; }
```

The `"synced"` and `"preset_with_consent"` values are good metrics to watch in production — they tell you how often the sGTM Client's stored consent saved a CMP roundtrip.

### Server-side auto-denial (sGTM Client)

When the sGTM Client serves the library and the Session API has no recorded consent for a returning visitor (`counter > 0`), the Client constructs a denial-consent block server-side and embeds it in `cfg.session.consent` — only where the library can later replace it with the CMP's own answer — *Enable Consent Store route* on, *consent_store_enc* off, *useListener* off. Otherwise there is no auto-denial and the CMP decides; with the store off or *consent_store_enc* on, a decision stored earlier is not preset either (F-251):

| Field | Value |
|---|---|
| `hasResponse` | `true` |
| `feedback` | `"Consent denied by aGTM"` |
| `services` | `",aGTMconsent,"` |
| `gtmConsent` | `true` if the `auto_deny_load_gtm` template option is on (default), otherwise `false` |
| `blocked` | mirrors `gtmConsent` (recognised by the `run_cc` chelp fallback) |

GTM tags configured to require the `aGTMconsent` service will fire, and so will every tag without a consent condition; tags requiring any other consent signal will not. A visitor without a user-id cookie gets the auto-denial only when **nothing** is on file — a stored decision under the shared fingerprint means no preset at all, and the CMP decides.

The preset never overrides a decision the CMP already holds: at init the library asks the CMP first. A decision it holds — grant or denial — wins at once and is stored; only while the CMP gives none does the library wait, up to 5 init attempts (≈ 1.5 s, so GTM loads that much later for such a visitor), before the auto-denial stands. A CMP slower than that is overruled: a grant until the next consent-poll tick (or, without a running poll, until a matching `consent_events` event or your own `aGTM.f.run_cc('update')`), a denial for the whole page — with `auto_deny_load_gtm` on, GTM is already loaded and a later denial cannot unload it. While the library waits, no consent counts and events queue.

If the user later makes an explicit decision in the CMP banner, the periodic CMP poll (`consent_poll_ms`, runs only when `consent_store_url` is set; otherwise only a matching `consent_events` event or your own `aGTM.f.run_cc('update')` reads the CMP) catches it within a couple of seconds, the diff is detected and POSTed to `consent_store_url`, and `aGTM.d.session_status` advances to `"synced"`. The auto-denial values are wiped by the B2-reset in `run_cc('update')` so the user choice always wins.

The auto-denial is built entirely in the sGTM Client (template + `jsSourceCode.js`); the library only recognises its sentinel at init and asks the CMP first.

---

## Consent Handling

> **Loading the CMP itself before aGTM checks consent?** See the [CMP Loader Pattern](sgtmClient/README.md#cmp-loader-pattern) in the sGTM Client docs — a dedicated `noConsent` container is the recommended way; an inline script field in the sGTM Client template is available as a fallback.

### When aGTM loads GTM without a consent decision

aGTM's default is to wait for a consent decision before injecting GTM. That default is
not absolute — the cases below load GTM without one. Four of them are switches **you**
turn on deliberately, for good reasons; they are listed here so you can state them, not
because there is anything wrong with them. Check which of these apply before you rely on
the default in a privacy statement.

> GTM is not the only thing that can happen before a decision. For the complete picture —
> every request, its recipient, the setting that causes it and the delivered default — see
> **[PRIVACY-DATAFLOW.md](PRIVACY-DATAFLOW.md)**.

The second row used to be the exception — an empty consent-condition table is what aGTM
**ships with**, so it applied until you configured something. As of v1.5 that case is
fail-closed: an empty table now means GTM is not loaded, and running without a gate has to
be requested explicitly.

| Case | What happens | Configured in |
|---|---|---|
| **Consent check switched off** | No CMP is consulted at all. aGTM records `hasResponse: true` with the feedback *“No Consent Check configured”* and injects GTM right away. | `cmp: 'none'` |
| **No consent conditions configured** | **Changed in v1.5: this is now fail-closed** — with no requirement configured, GTM is not loaded at all. Up to v1.4 the check had nothing to require, was satisfied by anything including a rejection, and GTM loaded after “reject all”. To deliberately run without a gate, say so explicitly. | `gtmPurposes` / `gtmServices` / `gtmVendors`, resp. the *Consent Check Conditions* table of the sGTM Client (**ships empty**). Opt-out: `allowEmptyConsentConditions: true` |
| **`noConsent` containers** | Containers marked `noConsent: true` are injected at startup, usually before the decision. Intended for loading a CMP or consent-free diagnostics. | `gtm` container table, column *Consent Check* |
| **Server-side auto-denial** | The sGTM Client records “no consent” for a returning visitor without a stored decision (only with *Enable Consent Store route* on, *consent_store_enc* and *useListener* off), and — with `auto_deny_load_gtm` (default **on**) — still loads GTM: tags gated on `aGTMconsent` and tags without a consent condition fire, nothing that requires a CMP consent. | sGTM Client, *auto_deny_load_gtm* |
| **iFrame mode** | Inside an iframe, aGTM grants consent itself and skips the CMP check — the decision is expected to have been made in the parent document, which runs its own check, and events are forwarded there via `postMessage`. Note that this **also injects whatever GTM container is configured for the iframe instance**; if the iframe should only forward events to the parent, configure no container for it. From v1.5 the receiving "aGTM iFrame Support" tag in the parent **must** have the iframe's hostname in its allow-list, and it strips aGTM's control flags out of the message — see that tag's README before relying on `_noConsent` from an iframe. | `iframeSupport` |

One more, not an option but a misconfiguration worth knowing: if you enable **Custom CMP Check**
in the sGTM Client and leave the pre-filled default code in place, that code invents a
decision for every visitor without asking anybody: it reports `hasResponse: true` with
nothing granted (empty purposes/services/vendors; its feedback says *“no valid check fct
given, cfg used”*). With consent conditions configured, consent-gated containers therefore
stay unloaded (only with the table empty **and** *allow empty consent conditions* ticked do
they load, for everyone). With the consent store on, this fabricated decision is also POSTed
to the consent store and kept in the visitor's session record. Replace the default with a
real check, or leave Custom CMP Check off.

**How to check your own setup** — this is the only reliable test, and it takes half a
minute: open the site, reject everything in the consent banner, then read

```javascript
aGTM.d.consent.gtmConsent   // expected: false
```

If it is `true` after a rejection, GTM loads despite the rejection — in most cases
because no consent conditions are configured. The conditions have to name what your CMP
actually reports (a category or service name it emits).

One distinction decides whether `true` after a rejection is a bug or the plan. If the
conditions are meant to **gate**, do not name the essential/necessary category — many CMPs
report it even after a rejection, so the gate stands open for everyone. If you deliberately
load GTM as an **essential service** — regardless of the choice, but only once a choice
exists — then naming exactly that category is the correct way to say so, and `true` after a
rejection is the intended result. What that setup still buys you is timing: GTM waits for a
decision instead of loading against a default-denied consent state — **provided the CMP
adapter only reports `hasResponse` once a decision really exists.** That is a property of
each adapter, not of the table; see `cmp/README-cmp.md` for the one that had it wrong.

### Use Event Listeners instead of the default timer

By default, a timer is used to check whether the initial consent information is available. It will check every 500ms, whether the user has given his consent (or declined it).
If you have the possibility to use an Event Listener for this, you can set the option "useListener" to true. In this case, no timer will start. But you need to add the following command to your Event Listener function:
`aGTM.f.call_cc();`
This command should run after the user has initial decided for consent.
The function returns `true`, if the consent info has loaded successful, otherwise `false`.
*Don't use it for consent update - read therefor the next point).*

### Updating Consent Information

There are two options to update existing consent information (e.g. if the user accept the consent in the first step but declines it later on).
The **first option** is to send an event with a special name. You can configure the event name(s) with the config option `consent_events`. If you have more than one event name, you can configure more event names (comma-separated).
If such an event is sent **through `aGTM.f.fire()`**, the consent is re-checked and updated. A CMP that pushes straight into `window.dataLayer` is not seen by this — use the consent poll (`consent_poll_ms`, needs `consent_store_url`) or call `aGTM.f.run_cc('update')` from the CMP's own callback.
The **second option** is to run the update function through an event listener. Add the following command to the Event Listener for updating the consent info:
`aGTM.f.run_cc('update')`
*Don't use this command for the initial check of the consent. Read therefore the point above.*

### See consented Purposes and Vendors

You can check, which purposes and vendors have consent by the following command (enter it in the browser console):
`aGTM.d.consent`
If `aGTM.d.consent.hasResponse` is `false`, aGTM has no consent decision (yet).

### GTM and/or GTAG Purposes and Vendors

There are 4 config options to inject the GTM consent-depending:

- gtmPurposes
- gtmServices
- gtmVendors
- allowEmptyConsentConditions

You can use it to inject the GTM only if the regarding consent for it was given.
That means, you can add one or more purpose(s), service(s) or vendor(s) to the option(s). If there is one or more missing consent of it, the GTM or GTAG will not be injected (only if all configured purposes and vendors have consent).

**Leaving all three empty is fail-closed since v1.5.** With no requirement at all, GTM is
not injected — up to v1.4 the opposite applied and it was injected for everybody, including
a visitor who had just rejected everything. To deliberately run without a consent gate, set
`allowEmptyConsentConditions: true`; it only covers this empty case and cannot weaken a
requirement you did configure. `cmp: 'none'` and the iframe mode are unaffected either way.

### consent_events

Here you can specify one (or more) event name(s) (comma-separated), which are used for updating the consent information, e.g.: `consent_events:'cmpEvent,cmpUpdate'`
If such an event was sent (through aGTM.f.fire), the internal consent check runs and updates the consent info. Only if the consent actually changed is the internal consent update event `aGTM_consent_update` sent.
You can add **one** parameter condition per event name that has to match for recognizing the event as a consent update event.
Therefore you just add the parameter with its value in [] after the event name, e.g. `consent_events:'cmpEvent[userChoiceType:useraction]'`.
If a parameter just have to exists, but the value doesn't matter, you can leave out the value, e.g.: `consent_events:'cmpEvent[userChoiceType]'`.
Only one condition per event name is supported; listing the same event twice keeps only the last condition.

### Consent Mode Settings in Google Tag Manager

To activate the Google Consent Mode in GTM, you should enable the consent overview in the GTM Container Settings:
![GTM Container Settings](assets/aGTM-gtm-enable-cm.png)
All other settings are in each GTM Tag. There you can configure, for what service (Consent Type Name) the consent is needed:
![GTM Tag Consent Settings](assets/aGTM-gtm-tag-cm-settings.png)
The Tag is only fired, if alle configured services (in that special tag) have consent. In case the tag is triggered and should be fired, but the consent is not available yet (or denied), the Tag can wait. If the consent comes later, the tag will be fired than (at normally). Because you use the aGTM, you'll not need this GTM feature in most cases - you have the consent always from the GTM start. So it is only interesting, if a user declines the consent and accept it later on the same pageload.

### Skip the Consent Check

You can skip the consent check either for one (or several) GTM integrations or even for the whole aGTM Setup.
With `cmp: 'none'` the consent is set to granted and GTM is injected immediately. With `noConsent: true` only that container is loaded before the decision. The consent state is **not** changed: events sent via `aGTM.f.fire()` still wait for consent (unless they carry `_noConsent`), so the noConsent container sees only aGTM's own events (`aGTM_ready`, …) and `_noConsent` events until then.

#### Skip Consent Check for the whole aGTM Setup

You can skip the Consent Check for the whole aGTM Setup, using the Configuration Option `cmp`.
Just set this option to `none` and all integration take place without checking the consent.

Example of aGTM configuration:

```javascript
aGTM.f.config({
   gtm: { 'GTM-XXXXXXXX': {} }
  ,cmp: 'none'
});
```

See also chapter "Configuration Options" and especially "cmp".

#### Skip Consent Check just for one (or some) GTM integration(s)

It is also possible to skip the Consent Check just for special GTM integrations.
Use the GTM setting `noConsent` therefore. Just add the GTM parameter `noConsent` with the value `true` to the GTM container where you want to skip the Consent Check.

Example of aGTM configuration:

```javascript
aGTM.f.config({
   cmp: 'cookiebot'
  ,gtm: {
      'GTM-XXXXXXXX': {}
     ,'GTM-YYYYYYYY': { noConsent: true }
   }
  ,gtmPurposes: 'statistics'
});
```

See also chapter "Configuration Options" and especially "gtm".

---

## Optout

aGTM has an opt-out: the visitor's objection to all measurement (Art. 21(1) GDPR). It is switched by the URL parameter `aGTMoptout`, so a privacy policy can link to it, e.g. `https://www.example.com/privacy?aGTMoptout=1`.

- **`?aGTMoptout=1`** (any value except `0`): aGTM stops, all aGTM settings and data are destroyed, and the cookie `aGTMoptout` is set. Its value is the **day** of the objection (UTC midnight as epoch milliseconds) — not the exact time, so it identifies nobody.
- **While it stands, aGTM sends nothing:** no GTM container (no `noConsent` container either), no events — `aGTM.f.fire()` and `aGTM.f.xsend()` return without sending, including `_noConsent` and `_post` events — and no consent-store POST.
- **Lifetime:** 13 months, renewed on every visit — the objection expires 13 months after the **last** visit. **Safari** caps cookies written by script to 7 days (Intelligent Tracking Prevention), so there the objection expires 7 days after the last visit.
- **Domain:** the cookie is written for the registrable domain (`example.com` for `www.example.com`; the shortest parent domain the browser accepts), so the sGTM Client on a subdomain sees it too. The objection, and `?aGTMoptout=0`, therefore apply to **every aGTM installation on that domain**. On `localhost` or an IP address it is host-only. On a plain `http://` page the browser drops the `Secure` cookie: the objection then holds for that page view only.
- **`?aGTMoptout=0`** withdraws the objection and deletes the cookie.
- **A stored consent does not override it.** The sGTM Client hands a stored consent to the library before `init()` runs; `aGTM.f.config()` checks the opt-out first, so GTM is not loaded. A later consent in the cookie banner does not lift the objection either — no CMP adapter can tell a fresh decision from a stored one. The way back is `?aGTMoptout=0`. aGTM does not report the objection to the CMP; the CMP keeps showing the visitor's last banner choice.
- **sGTM Client:** with the cookie (or `?aGTMoptout=1` on the page that loads the library) the Client still serves the library, but skips the Session API, the Sources API and the user-ID cookie, and ignores consent POSTs (answers `204`, stores nothing). A user-ID cookie set before the objection is deleted, whether or not *Delete Cookie if Consent is denied* is ticked. **The bot check (if configured) still runs** — it protects the endpoint and sees IP address and user agent, as for every request. The Client sees the cookie only when it runs under the same registrable domain as the page.
- **Single-page apps:** the link must load the page (a full page load). A router that handles `?aGTMoptout=1` without reloading never runs the opt-out.
- Deleting the browser's cookies deletes the objection as well.

Before v1.5 the cookie was a session cookie with the value `1`, host-only. Such a cookie is taken over on the next visit (day = that visit) and replaced by the new one.

**Opt-Out enabled together with Debug enabled**

If you use the aGTM Setting `debug` with the value `true`, an existing opt-out state will be ignored (the library neither reads nor writes the cookie). The sGTM Client never passes `debug` to the library for a visitor who objected, even when its *Debug* field is ticked.
You could use this to de-activate an aGTM within a Live-Website (using the opt-out) and inject after that your own aGTM code (with enabled debug).

**Callback Function**

You can use a Callback Function named `aGTM.f.optout_callback` - it will run after the aGTM OptOut was excecuted.

---

## Integration options for Google Tag Manager

There are three options to integrate the Google Tag Manager code:

- Normal use of Google Tag Manager
- Loading the GTM from an own URL
- Loading the GTM code direct as Javascript (Base64-encoded)
  These three options are explained below.

### Normal use of Google Tag Manager

This is just the normal integration option for using the Google Tag Manager as usual (from Google directly).
Therefore you just need to specify the GTM Container with the configuration option "gtm".
Don't use the configuration options "gtmURL" or "gtmJS".

### Loading the GTM from an own URL

If you use an own Google Tag Manager server (e.g. using the serverside GTM), you can specify an own URL therefore using the configuration option "gtm"/"gtmURL".
This will replace the standard GTM URL (https://www.googletagmanager.com/gtm.js).
In addition you need to set the GTM Container with the configuration option "gtm".
Don't use the configuration option "gtmJS".

The URL is used as given: aGTM only appends `?id=<container ID>&l=<dataLayer name>` (the parameter name follows "idParam"), plus "env" and, if set, `&uidc=`. So any path works, including the "Tag serving path" Google now shows in the "Google Tag Manager: Web Container" client, as long as the server behind it answers that path. Behind a reverse proxy that forwards a path prefix (e.g. `/rp/tp/gtm.js`), the sGTM client serving gtm.js must accept the prefix: in a test on 2026-11-29, Google's built-in Web Container client answered only `/gtm.js` without a prefix and returned 400 for the prefixed path.

### Loading the GTM code direct as Javascript (Base64-encoded)

In case you have the output of your Google Tag Manager container stored in a database or somewhere else, you can use this option.
The Javascript code must be assigned to the "gtm"/"gtmJS" configuration option (as string and base64-encoded).
The configuration option "gtmURL" will be ignored in this case — except under GTM Preview / Tag Assistant, where `gtmJS` is skipped and `gtm.js` is loaded from "gtmURL" (or Google); see [Debugging](#debugging).

### Google Search Console verification via Tag Manager

If the site's ownership in Google Search Console is verified through the Google Tag Manager
method, that verification will not survive the switch to aGTM: the standard container snippet is
no longer in the page HTML, and GTM is injected by script only after the consent decision.
Search Console re-checks verification periodically. Add another method before switching —
a DNS TXT record (recommended), an HTML file or the meta tag.

---

## Loading a GTM environment (staging / preview)

GTM environments let one container ID serve different versions — a staging one to
your test site, the live one to visitors. GTM identifies them with three URL
parameters that you get from **GTM → Admin → Environments → Get snippet**:
`gtm_auth`, `gtm_preview` and `gtm_cookies_win`.

There are two ways to hand them to aGTM, and you only need one:

**Standalone (aGTM.js on your own server):** put them into the container's `env`
option. The value is appended to the GTM script URL as-is, so write it as one
query string. A leading `&` is expected — aGTM adds one if you forget it:

```javascript
aGTM.f.config({
  gtm: { 'GTM-XYZ123': { env: '&gtm_auth=ABC123xyz&gtm_preview=env-1&gtm_cookies_win=x' } }
});
```

**Served from your server-side GTM:** the environment is configured per container
in the Client, in the **URL Parameters** column — including the option to take the
parameters straight from the `/aGTM.js` request, so one snippet can serve staging
and live. See [sgtmClient/README.md](sgtmClient/README.md#gtm-container-setup).

---

## POST Transport

aGTM can send events directly to a server-side endpoint via HTTP POST, independently of Google Tag Manager. This is useful for server-side event collection, pre-consent tracking, and use with a sGTM collect endpoint.

### Configuration

```javascript
aGTM.f.config({
  transport_url:  'https://collect.example.com/ae',
  transport_enc:  true,   // obfuscate payload (default: false)
  transport_salt: 42      // obfuscation salt (default: 0 = no obfuscation)
});
```

### Per-event control

Control POST per event using the `_post` property in `aGTM.f.fire()`:

```javascript
// Use global transport defaults
aGTM.f.fire({ event: 'purchase', revenue: 99.9, _post: true });

// Per-event overrides
aGTM.f.fire({ event: 'purchase', _post: { url: 'https://...', enc: true, salt: 42 } });
```

POST respects the consent gate by default. Add `_noConsent: true` to send immediately without waiting for consent.

### Event properties

When calling `aGTM.f.fire()`, these special properties control routing and dispatch:

| Property | Type | Description |
|---|---|---|
| `_post` | boolean \| object | Send event via HTTP POST. `true` uses global defaults; object `{ url, enc, salt, consent }` overrides per event — `consent: true` adds the current `aGTM.d.consent` to the POST body. Obfuscation (`enc`) needs a salt ≥ 1, otherwise the body is sent unobfuscated. |
| `_noConsent` | boolean | Bypass the consent gate — event is dispatched and POST is sent immediately regardless of consent state (in iFrame mode it still waits for the handshake with the parent). **From an iFrame** this flag only survives if the "aGTM iFrame Support" tag in the top frame has "Allow `_noConsent` from iFrames" switched on (off by default); `_post`/`_post_sent`/`_noDLPush` are always stripped there. |
| `_noDLPush` | boolean | Skip the GTM dataLayer push (`sendnaus()` is not called). The event is still logged internally in `aGTM.d.dl` and `aGTM.l`, and POST transport still fires. Use with `_noConsent` for pre-consent events that must not trigger GTM tags. |

---

## GTM Custom Templates for the use with aGTM

There are several Custom GTM Templates for the use with aGTM.
You'll find a list of it in the [GTM Template Documentation](gtm/README-gtm-templates.md). There is also a description of each GTM Template.

---

## DataLayer Events that aGTM uses

**[EVENTS.md](EVENTS.md)** is the reference for the current version: every dataLayer event
aGTM and its GTM Custom Templates push, with their attributes, the consent gate and the
event flags (`_noConsent`, `_noDLPush`, `_post`).

| | Documentation | Spreadsheet (event × attribute matrix) |
|---|---|---|
| **v1.5** (current) | [EVENTS.md](EVENTS.md) | [assets/aGTM-Events-v1.5.xlsx](assets/aGTM-Events-v1.5.xlsx) |
| **v1.4.x** (deprecated) | [EVENTS-v1.4.md](EVENTS-v1.4.md) | [assets/aGTM-Events-v1.4.xlsx](assets/aGTM-Events-v1.4.xlsx) |

There is also a [Google Drive Sheet](https://docs.google.com/spreadsheets/d/1-kVwFAeEqyzorU7ri17Xg8Drvd2a03n-5EWB34KhfPU),
but it still holds the v1.1 state — use the files above instead.

---

## Extensions

There are extensions available to extend the functionality of aGTM, e.g. to use it together with external tool.

Find the available extensions in the [aGTM Extension Documentation](ext/README-extensions.md).

---

## Troubleshooting

Four things that go wrong most often. If none of them fits, the
[aGTM Inspector](devtools-extension/README.md) shows consent, queue and injection
state at a glance, and [Debugging](#debugging) below explains the log.

**GTM does not load at all.**
Check in this order: (1) does `aGTM.d.consent.gtmConsent` become `true`? If not,
your CMP has not answered or the `consent_check` does not recognise it. (2) Do the
`gtmPurposes` / `gtmServices` / `gtmVendors` requirements match what your CMP
actually grants? A requirement that is never met blocks GTM forever — that is the
point of it, but it is also the most common misconfiguration. (3) Is a container
configured at all (`aGTM.c.gtm`)?

**Events arrive twice.**
Usually a tag that fires on both the original and the replayed event. Repeated
events carry `aGTMrepeated: true` — exclude that in the trigger of tags that must
fire only once (conversions above all).

**Events go missing.**
Events fired before consent are parked in `aGTM.d.f`. aGTM does not replay them by
itself: it hands them to GTM once, as `aGTM.hastyEvents` inside the `aGTM_ready` event.
They appear in the dataLayer one by one only if the "aGTM - DL Repeat" tag is set up
(or your own code reads `aGTM.hastyEvents`). Without it they stay parked.
`aGTM.d.f` keeps them even after a replay, so it does not tell you whether the replay
ran — check `aGTM.d.dlrepeatDone` and look for `aGTMrepeated: true` entries in
`dataLayer`.

**A `_post` event never reaches the endpoint.**
POST is consent-gated like everything else unless the event carries `_noConsent`.
Also check `transport_url` — an event with `_post: true` and no URL sends no POST
(the dataLayer push still happens).

---

## Debugging


**aGTM Inspector (Chrome DevTools panel).** For interactive debugging there is a
DevTools extension in [devtools-extension/](devtools-extension/) that shows the
consent lifecycle, the event queue/replay, GTM injection, session & attribution,
the effective config and the aGTM-relevant network calls live — plus a Diagnose tab
with a health-score, a consent timeline and a shareable compliance report, and an
opt-in Simulation tab to drive consent decisions without clicking a real banner.
Install: download `aGTM-Inspector.zip` from the repo root (or use the
`devtools-extension/` folder), then `chrome://extensions` → Developer mode →
**Load unpacked**. See [devtools-extension/README.md](devtools-extension/README.md).

All settings, data and functions are stored in only one object: `aGTM`
You can enter the name of the object (aGTM) into the browser console and you'll get all settings and all data for debugging.

**GTM Preview / Tag Assistant.** When aGTM detects a preview session (`?gtm_debug=` in the URL, a Tag Assistant referrer, or the session cookie `aGTMdebug` that aGTM then sets), `gtmJS` is not used and `gtm.js` is loaded from `gtmURL` (or Google), so the preview can attach.

Also, the library logs some errors or success messages into an internal array (aGTM.l). Each entry holds a message ID, a timestamp and the related data (`{id, timestamp, obj}`), but no message text. To understand it, you need our mapping:
There is an additional file for translating and printing these messages to the browser console.
The file has the name "aGTM_debug.js" and is hopefully uploaded.
To get the debug messages, follow these three steps:

1. Load the file by entering this line into the browser console:
   `var s=document.createElement('script'); s.src='https://www.YOUR-DOMAIN.COM/PATH/TO/aGTM_debug.js'; document.body.appendChild(s);`
   *Note: replace the domain and path to the file with your correct path*
2. Wait a second.
3. Enter this command into the browser console:
   `aGTM.f.view_log();`
   Now you get all the log messages. The last command gives you also an object with all messages.
   I hope, this helps you to find your problem.

---

## Frequently Asked Questions (FAQ)

Q: *Why is outdated Javascript code used, e.g. var instead of let/const or objects instead of classes?*
A: There are tracking setups where it is not possible to integrate source code directly. Sometimes you can enter a Google Tag Manager Container ID there, which will fire a Google Tag Manager.
You can use this to fire a second GTM container with this code, which then has the logic provided by this script.
It's not nice, but sometimes it's the only solution.
In any case, the library runs in every visitor's browser, old ones included, and in places such as GTM Custom HTML tags that have long rejected newer syntax — and the minifier does not transpile. So the source stays in ES5.

Q: *What happens if there are Events were pushed in the GTM dataLayer (or fired via aGTM.f.fire), before the GTM was injected?*
A: aGTM parks them and hands them to GTM once, as `aGTM.hastyEvents` inside the `aGTM_ready` event; it does not push them again by itself. The GTM Custom Template "aGTM - DL Repeat" repeats them in the dataLayer (see [EVENTS.md](EVENTS.md)).

Q: *I want to understand how aGTM works, because I want to extend it or I want to use the internal functions for other purposes. Where can I find more information about that?*
A: Therefore we have started a [Developer Documentation](README-for-Developers.md).

Q: *I build GTM tags/variables or an sGTM handler and need to know what aGTM writes into the `aGTM` object, the dataLayer, and the server — session, consent, sources/attribution.*
A: See the [Integrator Data Contract](README-for-Integrators.md) — the data surface for web GTM and server-side GTM.

---

## Contributing / Building from Source

If you want to contribute or build the derived files (`aGTM.min.js`, `cmp/*.min.js`, `aGTM.base64`) yourself:

**Requirements:** [Bun](https://bun.sh) (Arch/CachyOS: `sudo pacman -S bun`)

```bash
./build.sh    # builds all minified and base64 files
```

No `npm install` needed — `bunx terser` fetches terser automatically on first run.

For details on the build process, ES5 requirements, and project conventions, see [Developer Documentation](README-for-Developers.md).

---

## Author and Contact

Feel free to contact me if you found problems or improvements:

**Andi Petzoldt**
☛ https://andiministrator.de
✉ andi@petzoldt.net
🧳 https://www.linkedin.com/in/andiministrator/
🐘 https://mastodon.social/@andiministrator
👥 https://friendica.opensocial.space/profile/andiministrator
📷 https://pixelfed.de/Andiministrator
🎧 https://open.audio/@Andiministrator/
🎥 https://diode.zone/a/andiministrator/video-channels

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md).

---
