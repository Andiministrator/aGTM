# aGTM Configurator v2.2.6

> Visual configurator for the [aGTM library](https://github.com/Andiministrator/aGTM) – Google Tag Manager loading after the consent decision.
>
> Developed by **InBiz Online Marketing GmbH & Co. KG** · [sea-suite.de](https://www.sea-suite.de). Version 2.2.0 adds the aGTM v1.5 options, 2.2.1 the `jsErrors` switch (aGTM project).

---

## 🚀 Quick start

1. **Open the file** – open `index.html` (in this repository: `configurator/index.html`, also served via GitHub Pages) in your browser
2. **Walk through the wizard** – 8 steps to a complete configuration
3. **Export the code** – copy & paste, or download as `.js`

**No installation required** – runs in the browser; generating the code fetches the library and the CMP adapter from GitHub (Pages, or the `dev` branch for the developer version).

---

## 🎨 Design

Version 2.1.3 is based on the **SEA Suite dark theme** (InBiz branding):

| Element | Value |
|---------|-------|
| Primary colour | `#E30613` (InBiz red) |
| Page background | `#202020` |
| Card background | `#101010` |
| Header | `#404040` |
| Font | Inter |
| Logo | aGTM planet/Saturn space logo |

---

## 📋 Wizard steps

| Step | Description |
|------|-------------|
| 1. Load | Load a saved configuration or start fresh |
| 2. Basics | Customer name, mode (simple/advanced), aGTM version |
| 3. CMP | Pick the consent management platform (26 adapters, plus Custom and No CMP) |
| 4. GTM | Container IDs and optionally STAPE.io server-side |
| 5. Consent | Configure the consent logic (services/purposes/vendors) |
| 6. Features | Enable aGTM options (incl. `jsErrors`, on by default); advanced mode adds the v1.5 consent store (`consent_store_url`, `consent_poll_ms`, `session_salt`, `user_id`, `consent_store_enc`), POST transport (`transport_url`/`_enc`/`_salt`) and `allowEmptyConsentConditions` |
| 7. Callbacks | Custom JavaScript callbacks (advanced mode only) |
| 8. Export | Generate, copy and download the code |

---

## 🔌 Supported CMPs (26)

CCM19 · Cookiebot · Usercentrics v3 / newer Cookiebot · Consentmanager · Usercentrics v2 · OneTrust / CookiePro · Complianz · Borlabs Cookie 3 · Borlabs Cookie 2 · Klaro! · CookieFirst · Sourcepoint · Clickskeks · Secure Privacy · Matomo Consent · Orestbida CookieConsent · PP Consent Manager (PixelPoint) · Tramino · Perspective Funnel · Magento CC Cookie · Shopify Consent · Shopware 6 Cookie · Shopware 5 Cookie · Shopware Acris Cookie · JTL Consent · JTL EU Cookie · Custom · No CMP

The list mirrors the adapters in [`cmp/`](../cmp/): each entry loads `cmp/cc_<key>.min.js`, and the **Consent** step only offers the consent types (services / purposes / vendors) that adapter actually reports. The `cc_simple_cookie_regex_check` template is not listed — it has to be edited by hand, so use **Custom** for it.

---

## 🖥️ Server-side tracking

**STAPE.io integration** with:
- Custom loader support
- Cookie Keeper
- All configuration options (cid, ep, sid, cdn, usc, dlv, kid)

> ⚠️ **Known limitation (2.2.x):** the generated code does not yet route GTM through the Stape loader — it loads the container from googletagmanager.com, and a configuration in this mode cannot be saved, imported or shared. Until this is fixed, configure the Stape loader by hand as described in [`ext/stapeio/`](../ext/stapeio/).

---

## 🎨 UI features

| Feature | Description |
|---------|-------------|
| Dark mode | SEA Suite dark theme, always on (no light view since 2.2.6) |
| Responsive | Desktop, tablet, mobile |
| Live preview | Consent logic in real time |
| Syntax highlighting | CodeMirror editor for custom CMP code |
| Local storage | Save in the browser on click – up to 50 configurations |
| JSON export/import | Back up and hand over configurations |
| Share link | Share a configuration via URL (Base64-encoded) |

---

## 💾 Export options

| Format | Description |
|--------|-------------|
| **ES2015** | Readable code with comments |
| **Minified** | Compressed via Terser (loaded from CDN), for production. If Terser cannot be loaded, the tab silently falls back to a simple line-joining compaction that can break code (e.g. a callback with a `//` comment) – use the ES2015 tab then |
| **JSON** | Configuration as a backup file |
| **Share link** | URL with a Base64-encoded config |

---

## 📁 File structure

```
index.html                      # Main application (single file, logo included)
CHANGELOG-v2_1_3.md             # Version history (file name kept from 2.1.3, covers 2.2.x)
README-v2_1_3.md                # This file
```

---

## 🔧 Technical details

### Dependencies (via CDN)
- Tailwind CSS 3.x
- Inter (Google Fonts)
- CodeMirror 5.65
- Terser 5.x (minification in the browser)

### Browser compatibility
- Chrome 90+
- Firefox 90+
- Safari 14+
- Edge 90+

### aGTM library
- Currently supported: **1.5**
- The version is loaded from GitHub automatically

### Single-file architecture
The entire application including the aGTM logo (Base64) lives in a single `.html` file. No installation, no build step.

---

## 📝 Generated code

```javascript
/*
  ==========================================================
  aGTM v1.5 Configuration (Konfigurator v2.2.6)
  ----------------------------------------------------------
  Generated: 2026-12-01
  Customer:  [customer name]
  ==========================================================
*/

/* ========== aGTM Library ========== */
window.aGTM=window.aGTM||{}, … /* minified library */

/* ========== CMP consent_check ========== */  // not with "No CMP"
window.aGTM=window.aGTM||{}, … aGTM.f.consent_check=function(…){…} /* adapter, or your Custom code */

/* ========== STAPE.io Config ========== */  // optional
var agtm_stapeio_cfg = function(e){...}({ cid: '...', ep: '...', ... });

/* ========== Callbacks ========== */  // optional, advanced mode
aGTM.f.consent_callback = function(action) { … };

/* ========== Configuration ========== */
aGTM.f.config({
  gtm: {'GTM-XXXXXX': {}},
  gtmPurposes: 'statistics',   /* consent conditions at top level, not inside the container */
  …                            /* features */
});

/* ========== Initialization ========== */
aGTM.f.init();
```

---

## 🆘 Support

**Developed by:** Marco Brenn · InBiz Online Marketing GmbH & Co. KG

**Website:** [sea-suite.de](https://www.sea-suite.de)

**aGTM library:** [github.com/Andiministrator/aGTM](https://github.com/Andiministrator/aGTM)

---

## 📄 Licence

Part of the aGTM repository and licensed like it under the [Apache License 2.0](../LICENSE).
Originally developed by Marco Brenn (InBiz Online Marketing GmbH & Co. KG); extended by the aGTM project from 2.2.0 on.
