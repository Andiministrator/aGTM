___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "CLIENT",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "aGTM v1.6-pre",
  "brand": {
    "id": "brand_dummy",
    "displayName": "Andiministrator",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAMAAABEpIrGAAAAIGNIUk0AAHomAACAhAAA+gAAAIDoAAB1MAAA6mAAADqYAAAXcJy6UTwAAAC0UExURRwjMyQpNBUcLXRqUW1vbhQdMg0ZNDY2NlNINmZbTFhSTEdGST1BSystM1RZZXtjNMuYMtSnSqqVZB0jLrSLNViCeix0jSeOrFSWpI6PlOG2WaOjooZ0VGtWOd6mM1R0bRFxqA6ayhmsziytymfJ4qzT6RkyViFScCFfnRltm7W7yf/ae1ppW2d7hBU9hdHP0WFdZ0eHlI9xMP39/c2ubi5neVSdzQgJIkE7MjmDk4Okx////1LXy/oAAAABYktHRDs5DvRsAAAACXBIWXMAAA7DAAAOwwHHb6hkAAAAB3RJTUUH6gQbDAgpiuIPGgAAACV0RVh0ZGF0ZTpjcmVhdGUAMjAyNS0wNi0wM1QxNTowNDoyNiswMDowMFs/7osAAAAldEVYdGRhdGU6bW9kaWZ5ADIwMjUtMDYtMDNUMTU6MDQ6MjYrMDA6MDAqYlY3AAAAKHRFWHRkYXRlOnRpbWVzdGFtcAAyMDI2LTA0LTI3VDEyOjA4OjQxKzAwOjAwVDHRxgAAAahJREFUOMvdkuuSojAQhXMhhBCCEBSIEWVwBh0WQRBc8f0fbEGdKapmX2D3q/xIVZ9UTncfAP4tIJzd/1JH2EAAEBOhsTwJ0FwHISSUmqbFbO6QSQKEg7j4fs1dRAlYeJ4/Il0zgIC6zEHzT4nlLVdhFMVKrjUIgNhw9G1oPGay3aVvWZbt3z+Ur00qOZp3QKzt7m2fRqNgUqy1dNCrrdEyJAJ4OI+y9HD8DOPwo7B/uQgS8jQorISViZ+rU6Xq86kuakMpTzKcWGJqFW+MJv5sZa5qo3BPTq0uqi7aro8bjDEEkq2yK//tYV3XunAvho7ry6XAHbnF2Y5JIHEZ7ZuDdEcB17VGytBnQ9vy0EdRiTcAMYzLVTMMQ9yEfdOPhH04hOFwKjG2RxMooKNLxnBZ7r4oS4ZZYtEAPWcYBGLRupzbL7hhb7ggJPiaBBHtbdkdq/xQVdUxTa93ryOzMRK6ECbc6utxIt2/35ddjmYJoZZFKRDe+n6duCu/cx6peCFuRDwW3279Tned72MYwPOPeEFgCqtt2wWnggDIf0ZykjyA4hm4/4g/u14pfQWVTDQAAAAASUVORK5CYII\u003d"
  },
  "description": "aGTM Client for serverside Google Tag Manager",
  "containerContexts": [
    "SERVER"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "GROUP",
    "name": "aGTMsetup",
    "displayName": "GTM Container Setup",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "gtm_id_match",
        "checkboxText": "Fire only GTM container matching the ID in URL",
        "simpleValueType": true,
        "help": "If checked, only the table row whose GTM Container ID equals the ?id= parameter of the /aGTM.js request is served. A request without ?id= then loads no container at all (warning in the container log). If not checked, all containers in the table are served, whatever ?id= says."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "gtm",
        "displayName": "Configure GTM Container",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "GTM Container ID",
            "name": "gtm_id",
            "type": "TEXT",
            "valueHint": "GTM-XYZ123",
            "isUnique": true
          },
          {
            "defaultValue": true,
            "displayName": "Consent Check",
            "name": "gtm_consent",
            "type": "SELECT",
            "selectItems": [
              {
                "value": true,
                "displayValue": "yes"
              },
              {
                "value": false,
                "displayValue": "no"
              }
            ],
            "macrosInSelect": true
          },
          {
            "defaultValue": "no",
            "displayName": "URL Parameters",
            "name": "gtm_use",
            "type": "SELECT",
            "valueHint": "no / env from URL / all from URL - or a variable whose value is the parameter string",
            "selectItems": [
              {
                "value": "no",
                "displayValue": "no"
              },
              {
                "value": "env",
                "displayValue": "env from URL"
              },
              {
                "value": "all",
                "displayValue": "all from URL"
              }
            ],
            "macrosInSelect": true
          },
          {
            "defaultValue": "https://www.googletagmanager.com/gtm.js",
            "displayName": "GTM Container URL",
            "name": "gtm_url",
            "type": "TEXT",
            "valueHint": "If you use an own url to the GTM (e.g. using the serverside Google Tag Manager), you can set your URL here. Leave it blank if you don\u0027t know what this means. If this option is not set (or if it is empty) the standard GTM URL will be used (https://www.googletagmanager.com/gtm.js)."
          },
          {
            "defaultValue": "",
            "displayName": "Comment",
            "name": "comment",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add a GTM Container",
        "notSetText": "Please setup at least one GTM Container.\u003cbr/\u003e Otherwise no GTM Container will load (through aGTM) ...",
        "help": "\u003cb\u003eWhich GTM container(s) this Client serves.\u003c/b\u003e One row per container - all of them are served unless \u003ci\u003eFire only GTM container matching the ID in URL\u003c/i\u003e is on.\u003cbr /\u003e\u003cbr /\u003e\u003cul\u003e\u003cli\u003e\u003cb\u003eGTM Container ID\u003c/b\u003e\u003cbr /\u003ee.g. \u003ccode\u003eGTM-XYZ123\u003c/code\u003e. Accepts a variable, so the ID can come from the \u003ccode\u003e?id\u003d\u003c/code\u003e of your integration code.\u003cbr /\u003e\u003cbr /\u003e\u003c/li\u003e\u003cli\u003e\u003cb\u003eConsent Check\u003c/b\u003e\u003cbr /\u003e\u003cb\u003eyes\u003c/b\u003e - the container loads only after the visitor has consented.\u003cbr /\u003e\u003cb\u003eno\u003c/b\u003e - it loads immediately, regardless of consent.\u003cbr /\u003e\u003cbr /\u003e\u003c/li\u003e\u003cli\u003e\u003cb\u003eURL Parameters\u003c/b\u003e\u003cbr /\u003eWhat is appended to this container\u0027s gtm.js URL - this is how you load a GTM \u003cb\u003eenvironment\u003c/b\u003e.\u003cul\u003e\u003cli\u003e\u003cb\u003eno\u003c/b\u003e - nothing (default).\u003c/li\u003e\u003cli\u003e\u003cb\u003eenv from URL\u003c/b\u003e - \u003ccode\u003egtm_auth\u003c/code\u003e, \u003ccode\u003egtm_preview\u003c/code\u003e and \u003ccode\u003egtm_cookies_win\u003c/code\u003e as sent to \u003ccode\u003e/aGTM.js\u003c/code\u003e, e.g.\u003cbr /\u003e\u003ccode\u003e...aGTM.js?id\u003dGTM-XYZ123\u0026amp;gtm_auth\u003dABC\u0026amp;gtm_preview\u003denv-1\u0026amp;gtm_cookies_win\u003dx\u003c/code\u003e\u003c/li\u003e\u003cli\u003e\u003cb\u003eall from URL\u003c/b\u003e - every request parameter except the ones aGTM owns (\u003ccode\u003eid\u003c/code\u003e, \u003ccode\u003ec\u003c/code\u003e, \u003ccode\u003el\u003c/code\u003e). This puts whatever a caller writes into the URL into the address the page loads GTM from - prefer \u003cb\u003eenv from URL\u003c/b\u003e unless you need it.\u003c/li\u003e\u003cli\u003e\u003cb\u003ea variable\u003c/b\u003e - its value \u003cb\u003eis\u003c/b\u003e the parameter string, e.g. a Constant holding \u003ccode\u003e\u0026amp;gtm_auth\u003dABC\u0026amp;gtm_preview\u003denv-1\u003c/code\u003e. A leading \u003ccode\u003e?\u003c/code\u003e or \u003ccode\u003e\u0026amp;\u003c/code\u003e is optional.\u003c/li\u003e\u003c/ul\u003eEmpty means \u003ci\u003enot configured\u003c/i\u003e and appends nothing.\u003cbr /\u003eA variable value is \u003cb\u003erefused whole\u003c/b\u003e - and the reason written to the container log, so a renamed variable is visible instead of silently changing which environment loads - when it is no \u003ccode\u003ek\u003dv\u003c/code\u003e parameter string, when it sets \u003ccode\u003eid\u003c/code\u003e, \u003ccode\u003ec\u003c/code\u003e or \u003ccode\u003el\u003c/code\u003e (aGTM\u0027s own: the container, the page payload, the dataLayer name), or when it exceeds 1000 characters. \u003cb\u003eRefused means the LIVE container loads\u003c/b\u003e, not that nothing happens.\u003cbr /\u003eThe same 1000-character budget applies to the request-derived options; a parameter is dropped whole rather than cut in half, and the three \u003ccode\u003eenv\u003c/code\u003e parameters are all-or-nothing.\u003cbr /\u003e\u003cbr /\u003e\u003c/li\u003e\u003cli\u003e\u003cb\u003eGTM Container URL\u003c/b\u003e\u003cbr /\u003eWhere gtm.js is fetched from. Default \u003ccode\u003ehttps://www.googletagmanager.com/gtm.js\u003c/code\u003e; with server-side tagging your own \u003ccode\u003ehttps://YOUR-SGTM-HOST/gtm.js\u003c/code\u003e.\u003cbr /\u003e\u003cbr /\u003e\u003c/li\u003e\u003cli\u003e\u003cb\u003eComment\u003c/b\u003e\u003cbr /\u003eFree text, e.g. to tell several containers apart.\u003c/li\u003e\u003c/ul\u003e"
      },
      {
        "type": "LABEL",
        "name": "gtm_help",
        "displayName": "Read the \u003ca href\u003d\"https://github.com/Andiministrator/aGTM?tab\u003dreadme-ov-file#gtm\"\u003eDocumentation Chapter\u003c/a\u003e for more information."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMoptions",
    "displayName": "aGTM Options",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "aPageview",
        "checkboxText": "Fire GTM dataLayer Event \"aPageview\"",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If ticked, aGTM pushes one dataLayer event aPageview per page load, directly after aGTM_ready and gtm.js when the first GTM container loads. It is not queued for consent: if a container with Consent Check = no loads before the decision, aPageview is pushed at that moment."
      },
      {
        "type": "CHECKBOX",
        "name": "vPageview",
        "checkboxText": "Fire GTM dataLayer Event \"vPageview\" (deprecated)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Deprecated: fires the same one-time pageview event as aPageview under the older name vPageview. Keep it only for containers whose triggers still listen to vPageview; use aPageview otherwise. Send Virtual Pageviews also uses the event name vPageview (for URL changes), so with both ticked a vPageview trigger fires for both."
      },
      {
        "type": "CHECKBOX",
        "name": "vPageviews",
        "checkboxText": "Send Virtual Pageviews",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Send virtual pageviews (as vPageview) if the URL changes (HistoryChange), but the page doesn\u0027t reload."
      },
      {
        "type": "CHECKBOX",
        "name": "dlStateEvents",
        "checkboxText": "Fire GTM dataLayer Events \"aDOMready\" and \"aPAGEready\"",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If ticked, aGTM pushes the dataLayer events \"aDOMready\" (DOM content loaded) and \"aPAGEready\" (page fully loaded), once per page each. Like other aGTM events they wait for consent: they are queued until the consent check passes. Leave it unticked if you use GTM's own DOM Ready / Window Loaded triggers."
      },
      {
        "type": "CHECKBOX",
        "name": "sendConsentEvent",
        "checkboxText": "Send a dataLayer Event (\"aGTM_consent\") for Consent Data.",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If ticked, a separate Consent Event named \"aGTM_consent\" will be fired (after Consent Info is available)"
      },
      {
        "type": "CHECKBOX",
        "name": "jsErrors",
        "checkboxText": "Capture JavaScript errors as \"exception\" events",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "If ticked (default), aGTM turns JavaScript errors of the page into \"exception\" dataLayer events: message, script URL, line/column and navigator.appCodeName/appName/appVersion/platform (appVersion is effectively the User-Agent). Capture starts with the library; the events wait for consent - except that aGTM_ready carries the queued events and every error message, and a noConsent container receives it before any decision. Untick to install no error listener at all (library option jsErrors: false)."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMcmp",
    "displayName": "Consent Check",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "SELECT",
        "name": "cmp",
        "help": "The consent tool (CMP) on your website. aGTM embeds the matching consent check into /aGTM.js; it reads the visitor's decision from the CMP and fills aGTM.d.consent (purposes / services / vendors). The Consent Check Conditions and the user ID cookie requirement are evaluated against these values. Cookiebot: choose \"Cookiebot\" for the classic Cookiebot script, \"Usercentrics v3 and newer Cookiebot\" for a banner that exposes the Usercentrics v3 API (__ucCmp). Not set / Custom: no built-in check - tick Custom CMP Check and supply your own code; without any consent check (here, custom or in the Pre-aGTM Init Script), containers with Consent Check = yes do not load.",
        "displayName": "Used CMP (Consent Tool)",
        "macrosInSelect": true,
        "selectItems": [
          {
            "value": "aGTM.f.consent_check\u003dfunction(o){if(\"string\"!\u003dtypeof o||\"init\"!\u003do\u0026\u0026\"update\"!\u003do)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:o}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003do\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"\u003d\u003dtypeof BorlabsCookie\u0026\u0026\"function\"\u003d\u003dtypeof BorlabsCookie.getCookie){if(\"object\"!\u003dtypeof borlabsCookieConfig||\"object\"!\u003dtypeof borlabsCookieConfig.cookies)return!1;var e\u003dborlabsCookieConfig.cookies;if(\"object\"!\u003dtypeof BorlabsCookie||\"function\"!\u003dtypeof BorlabsCookie.getCookie)return!1;var n\u003dBorlabsCookie.getCookie()}else{if(\"object\"!\u003dtypeof borlabsCookieConfig||\"object\"!\u003dtypeof borlabsCookieConfig.services)return!1;e\u003dborlabsCookieConfig.services;if(\"object\"!\u003dtypeof BorlabsCookie)return!1;if(\"object\"!\u003dtypeof BorlabsCookie.Cookie._pluginCookie)return!1;if(\"string\"!\u003dtypeof(n\u003dBorlabsCookie.Cookie._pluginCookie).expires||!n.expires)return!1}if(\"object\"!\u003dtypeof n||\"object\"!\u003dtypeof n.consents)return!1;var t\u003dn.consents;\"string\"\u003d\u003dtypeof n.uid\u0026\u0026(aGTM.d.consent.consent_id\u003dn.uid);var i\u003d[],s\u003d[],r\u003d[],f\u003d[],a\u003d0;for(var c in e)if(\"string\"\u003d\u003dtypeof c){s.push(c);for(var l\u003d0;l\u003cc.length;l++)\"string\"\u003d\u003dtypeof c[l]\u0026\u0026c[l]\u0026\u0026f.push(c[l])}for(var c in t)if(\"string\"\u003d\u003dtypeof c){i.push(c),\"essential\"\u003d\u003dc\u0026\u00260;var g\u003dt[c];for(l\u003d0;l\u003cg.length;l++)\"string\"\u003d\u003dtypeof g[l]\u0026\u0026g[l]\u0026\u0026r.push(g[l]),\"essential\"\u003d\u003dc\u0026\u0026a++}i.length\u003e0\u0026\u0026(aGTM.d.consent.purposes\u003d\",\"+i.join(\",\")+\",\"),r.length\u003e0\u0026\u0026(aGTM.d.consent.services\u003d\",\"+r.join(\",\")+\",\");var p\u003d\"No Services\";return r.length\u003e0\u0026\u0026r.length\u003d\u003df.length?p\u003d\"Consent full accepted\":r.length\u003e0\u0026\u0026r.length\u003d\u003da?p\u003d\"Consent declined\":r.length\u003e0\u0026\u0026r.length\u003cf.length?p\u003d\"Consent partially accepted\":r.length\u003e0\u0026\u0026(p\u003d\"Consent given by user\"),aGTM.d.consent.feedback\u003dp,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Borlabs v2"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof borlabsCookieConfig||\"object\"!\u003dtypeof borlabsCookieConfig.serviceGroups)return!1;var n\u003dborlabsCookieConfig.serviceGroups;if(\"object\"!\u003dtypeof BorlabsCookie)return!1;if(\"object\"!\u003dtypeof BorlabsCookie.Cookie._pluginCookie)return!1;var o\u003dBorlabsCookie.Cookie._pluginCookie;if(\"string\"!\u003dtypeof o.expires||!o.expires)return!1;if(\"object\"!\u003dtypeof o||\"object\"!\u003dtypeof o.consents)return!1;var s\u003do.consents;\"string\"\u003d\u003dtypeof o.uid\u0026\u0026(aGTM.d.consent.consent_id\u003do.uid);var t\u003d[],r\u003d[],i\u003d0,a\u003d[],l\u003d[],c\u003d0;for(var f in n)if(\"string\"\u003d\u003dtypeof f\u0026\u0026(r.push(f),n[f].serviceIds,n[f].serviceIds\u0026\u0026n[f].serviceIds.length\u003e0))for(var p\u003dn[f].serviceIds,g\u003d0;g\u003cp.length;g++)\"string\"\u003d\u003dtypeof p[g]\u0026\u0026p[g]\u0026\u0026l.push(p[g]);for(var f in s)if(\"string\"\u003d\u003dtypeof f){t.push(f),\"essential\"\u003d\u003df\u0026\u0026i++;var b\u003ds[f];for(g\u003d0;g\u003cb.length;g++)\"string\"\u003d\u003dtypeof b[g]\u0026\u0026b[g]\u0026\u0026a.push(b[g]),\"essential\"\u003d\u003df\u0026\u0026c++}t.length\u003e0\u0026\u0026(aGTM.d.consent.purposes\u003d\",\"+t.join(\",\")+\",\"),a.length\u003e0\u0026\u0026(aGTM.d.consent.services\u003d\",\"+a.join(\",\")+\",\");var d\u003d\"No Services\";a.length\u003e0\u0026\u0026a.length\u003d\u003dl.length?d\u003d\"Consent full accepted\":a.length\u003e0\u0026\u0026a.length\u003d\u003dc?d\u003d\"Consent declined\":a.length\u003e0\u0026\u0026a.length\u003cl.length?d\u003d\"Consent partially accepted\":a.length\u003e0\u0026\u0026(d\u003d\"Consent given by user\"),aGTM.d.consent.feedback\u003dd;var u\u003dJSON.parse(JSON.stringify(aGTM.d.consent));return u.borlabs_purposes_configured\u003dr,u.borlabs_services_configured\u003dl,u.borlabs_purposes_essential\u003di,u.borlabs_purposes_all\u003dr.length,u.borlabs_purposes_consented\u003dt.length,u.borlabs_services_essential\u003dc,u.borlabs_services_all\u003dl.length,u.borlabs_services_consented\u003da.length,window.borlabs_aData\u003du,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Borlabs v3"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"init\"!\u003d\u003de\u0026\u0026\"update\"!\u003d\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003dwindow.CCM\u0026\u0026\"object\"\u003d\u003dtypeof window.CCM?window.CCM:{},t\u003d[],o\u003d[],a\u003d!1,i\u003d\"\";if(!0\u003d\u003d\u003dn.unavailable\u0026\u0026\"string\"\u003d\u003dtypeof n.error\u0026\u0026(a\u003d!0,i\u003d\"Consent error: \"+n.error),!a\u0026\u0026(!0\u003d\u003d\u003dn.consentRequired\u0026\u0026!0!\u003d\u003dn.consent||\"object\"!\u003dtypeof n.acceptedEmbeddings))return!1;if(n.acceptedEmbeddings\u0026\u0026\"number\"\u003d\u003dtypeof n.acceptedEmbeddings.length)for(var d\u003d0;d\u003cn.acceptedEmbeddings.length;d++){var c\u003dn.acceptedEmbeddings[d]||null;c\u0026\u0026\"string\"\u003d\u003dtypeof c.id\u0026\u0026\"string\"\u003d\u003dtypeof c.name\u0026\u0026(t.push(c.name.replace(/,/g,\"\")),o.push(c.id.replace(/,/g,\"\")))}return t.length\u003e0\u0026\u0026(aGTM.d.consent.services\u003d\",\"+t.join(\",\")+\",\"),o.length\u003e0\u0026\u0026(aGTM.d.consent.serviceIDs\u003d\",\"+o.join(\",\")+\",\"),a||!0!\u003d\u003dn.fullConsentGiven?a||(i\u003d\"Consent (partially or full) declined\"):i\u003d\"Consent full accepted\",aGTM.d.consent.feedback\u003di,\"string\"\u003d\u003dtypeof n.ucid\u0026\u0026(aGTM.d.consent.consent_id\u003dn.ucid),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "CCM19"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},aGTM.d.consent.req_ctr\u003daGTM.d.consent.req_ctr||0,aGTM.d.consent.blocked\u003d\"boolean\"\u003d\u003dtypeof aGTM.d.consent.blocked\u0026\u0026aGTM.d.consent.blocked,\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof Clickskeks||\"function\"!\u003dtypeof Clickskeks.getCurrentAllowedConfig)return!1;var e\u003dClickskeks.getCurrentAllowedConfig(),t\u003d[],o\u003d0;for(var a in e)e[a]\u0026\u0026t.push(a),o++;if(!o)return!1;aGTM.d.consent.purposes\u003d\",\"+t.join(\",\")+\",\";var c\u003d\"Consent partially accepted\";return t.length?o\u003d\u003dt.length\u0026\u0026(c\u003d\"Consent full accepted\"):c\u003d\"Consent declined\",aGTM.d.consent.feedback\u003dc,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Clickskeks"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"function\"!\u003dtypeof __cmp)return!1;var n\u003d__cmp(\"getCMPData\");if(\"object\"!\u003dtypeof n)return!1;if(\"boolean\"!\u003dtypeof n.consentExists||!n.consentExists)return!1;if(\"boolean\"!\u003dtypeof n.userChoiceExists||!n.userChoiceExists)return!1;if(\"object\"!\u003dtypeof n.purposeConsents||\"object\"!\u003dtypeof n.purposesList||\"object\"!\u003dtypeof n.purposeLI)return!1;if(\"object\"!\u003dtypeof n.vendorConsents||\"object\"!\u003dtypeof n.vendorsList||\"object\"!\u003dtypeof n.vendorLI)return!1;for(var s\u003d0,o\u003d0,t\u003d[],i\u003d[],r\u003d0;r\u003cn.purposesList.length;r++)o++,n.purposeConsents[n.purposesList[r].id]||n.purposeLI[n.purposesList[r].id]?(i.push(n.purposesList[r].id),t.push(\"string\"\u003d\u003dtypeof n.purposesList[r].name?n.purposesList[r].name.replace(/,/g,\"\"):n.purposesList[r].id)):0,n.purposeConsents[n.purposesList[r].id]\u0026\u0026s++;var p\u003d[],a\u003d[];for(r\u003d0;r\u003cn.vendorsList.length;r++)o++,n.vendorConsents[n.vendorsList[r].id]||n.vendorLI[n.vendorsList[r].id]?(a.push(n.vendorsList[r].id),p.push(\"string\"\u003d\u003dtypeof n.vendorsList[r].name?n.vendorsList[r].name.replace(/,/g,\"\"):n.vendorsList[r].id)):0,n.vendorConsents[n.vendorsList[r].id]\u0026\u0026s++;aGTM.d.consent.purposes\u003d\",\"+t.join(\",\")+\",\",aGTM.d.consent.purposeIDs\u003d\",\"+i.join(\",\")+\",\",aGTM.d.consent.vendors\u003d\",\"+p.join(\",\")+\",\",aGTM.d.consent.vendorIDs\u003d\",\"+a.join(\",\")+\",\";var d\u003d\"Consent available\";return o\u003d\u003ds?d\u003d\"Consent full accepted\":o\u0026\u0026!s?d\u003d\"Consent declined\":o\u0026\u0026s\u003co\u0026\u0026(d\u003d\"Consent partially accepted\"),aGTM.d.consent.feedback\u003dd,\"string\"\u003d\u003dtypeof n.consentstring\u0026\u0026(aGTM.d.consent.consent_id\u003dn.consentstring),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Consentmanager"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof Cookiebot)return!1;var e\u003dCookiebot;if(\"boolean\"!\u003dtypeof e.hasResponse||\"object\"!\u003dtypeof e.consent)return!1;if(!e.hasResponse)return!1;var o\u003daGTM.c.purposes?aGTM.c.purposes.split(\",\"):[],t\u003d0,a\u003d0;for(k in e.consent)\"stamp\"!\u003dk\u0026\u0026\"method\"!\u003dk\u0026\u0026\"boolean\"\u003d\u003dtypeof e.consent[k]\u0026\u0026(a++,e.consent[k]\u0026\u0026(t++,o.push(k)));aGTM.d.consent.purposes\u003do.length\u003e0?\",\"+o.join(\",\")+\",\":\"\";var s\u003d\"Consent available\";return 0\u003d\u003da?s\u003d\"No purposes available\":t\u003ca?s\u003d\"Consent (partially or full) declined\":t\u003e\u003da\u0026\u0026(s\u003d\"Consent accepted\"),aGTM.d.consent.feedback\u003ds,\"string\"\u003d\u003dtypeof e.consentID\u0026\u0026(aGTM.d.consent.consent_id\u003de.consentID),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Cookiebot"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof CookieFirst||\"boolean\"!\u003dtypeof CookieFirst.hasConsented)return!1;var n\u003dCookieFirst;if(\"object\"!\u003dtypeof n.consent||\"object\"!\u003dtypeof n.acceptedServices)return!1;if(!n.hasConsented)return!1;var o\u003d[],t\u003dn.consent?n.consent:{};for(k in t)\"string\"\u003d\u003dtypeof k\u0026\u0026\"boolean\"\u003d\u003dtypeof t[k]\u0026\u0026t[k]\u0026\u0026o.push(k.replace(/,/g,\"\"));var a\u003d[],s\u003dn.acceptedServices?n.acceptedServices:{},i\u003d0,r\u003d0;for(k in s)\"string\"\u003d\u003dtypeof k\u0026\u0026\"boolean\"\u003d\u003dtypeof s[k]\u0026\u0026(r++,s[k]\u0026\u0026(i++,a.push(k.replace(/,/g,\"\"))));o.length\u003e0\u0026\u0026(o.sort(),aGTM.d.consent.purposes\u003d\",\"+o.join(\",\")+\",\"),a.length\u003e0\u0026\u0026(a.sort(),aGTM.d.consent.services\u003d\",\"+a.join(\",\")+\",\");var c\u003d\"Consent available\";return r\u003e\u003di?c\u003d\"Consent (partially or full) declined\":r\u003d\u003di\u0026\u0026(c\u003d\"Consent full accepted\"),aGTM.d.consent.feedback\u003dc,\"string\"\u003d\u003dtypeof n.visitorId\u0026\u0026(aGTM.d.consent.consent_id\u003dn.visitorId),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "CookieFirst"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof klaro||\"function\"!\u003dtypeof klaro.getManager)return!1;var n\u003dklaro.getManager();if(\"boolean\"!\u003dtypeof n.confirmed||!n.confirmed)return!1;if(\"object\"!\u003dtypeof n.config||\"object\"!\u003dtypeof n.config.services)return!1;for(var o\u003d{},t\u003dn.config.services,s\u003d0;s\u003ct.length;s++)if(\"string\"\u003d\u003dtypeof t[s].name){var a\u003d[],r\u003dt[s].name;if(\"object\"\u003d\u003dtypeof t[s].purposes\u0026\u0026\"number\"\u003d\u003dtypeof t[s].purposes.length\u0026\u0026t[s].purposes.length\u003e0){a\u003dt[s].purposes;for(var c\u003d0;c\u003ca.length;c++){var f\u003da[c];\"object\"\u003d\u003dtypeof o[f]?o[f].push(r):o[f]\u003d[r]}}}if(\"object\"!\u003dtypeof n.consents||!n.consents)return!1;var i\u003daGTM.c.purposes?aGTM.c.purposes.split(\",\"):[];for(var p in o){0;var l\u003d!0;for(s\u003d0;s\u003co[p].length;s++){var M\u003do[p][s];\"boolean\"!\u003dtypeof n.consents[M]||n.consents[M]||(l\u003d!1)}l\u0026\u0026i.push(p)}var G\u003daGTM.c.services?aGTM.c.services.split(\",\"):[],T\u003d0;for(var M in n.consents)T++,\"boolean\"\u003d\u003dtypeof n.consents[M]\u0026\u0026n.consents[M]\u0026\u0026G.push(M);aGTM.d.consent.purposes\u003di.length\u003e0?\",\"+i.join(\",\")+\",\":\"\",aGTM.d.consent.services\u003dG.length\u003e0?\",\"+G.join(\",\")+\",\":\"\";var g\u003d\"Consent available\";return 0\u003d\u003dT?g\u003d\"No services available\":0\u003d\u003dG.length\u0026\u0026T\u003e0?g\u003d\"Consent declined\":G.length\u003d\u003dT?g\u003d\"Consent full accepted\":G.length\u003e0\u0026\u0026G.length\u003cT\u0026\u0026(g\u003d\"Consent partially accepted\"),aGTM.d.consent.feedback\u003dg,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Klaro!"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003d\"co\";n+\u003d\"ok\",n+\u003d\"ie\";var t\u003dnew RegExp(\"cc_\"+n+\"\u003d([^;]+)\");try{var o\u003ddocument,s\u003dt.exec(o[n])}catch(e){}if(void 0\u003d\u003d\u003ds)s\u003d\"\";else\"string\"!\u003dtypeof(s\u003dnull!\u003ds?s[1]:\"\")\u0026\u0026(s\u003ds.toString());if(!s)return g;try{var r\u003dJSON.parse(decodeURIComponent(s))}catch(e){return console.log(\"Error by Consent Check: \"+e.message),!1}if(\"object\"!\u003dtypeof r||\"object\"!\u003dtypeof r.categories||\"object\"!\u003dtypeof r.services)return!1;for(var a\u003d[],c\u003d[],i\u003d0,f\u003d0;f\u003cr.categories.length;f++)\"string\"\u003d\u003dtypeof r.categories[f]\u0026\u0026r.categories[f]\u0026\u0026a.push(r.categories[f]);for(k in r.services)if(\"string\"\u003d\u003dtypeof k\u0026\u0026\"object\"\u003d\u003dtypeof r.services[k]){var g\u003dr.services[k];for(f\u003d0;f\u003cg.length;f++)\"string\"\u003d\u003dtypeof g[f]\u0026\u0026g[f]\u0026\u0026(c.push(g[f]),\"necessary\"!\u003dk\u0026\u0026\"essential\"!\u003dk||i++)}a.length\u003e0\u0026\u0026(a.sort(),aGTM.d.consent.purposes\u003d\",\"+a.join(\",\")+\",\"),c.length\u003e0\u0026\u0026(c.sort(),aGTM.d.consent.services\u003d\",\"+c.join(\",\")+\",\");var p\u003d\"No Services\";return c.length\u003e0\u0026\u0026c.length\u003d\u003di?p\u003d\"Consent declined\":c.length\u003e0\u0026\u0026c.length\u003ei\u0026\u0026(p\u003d\"Consent accepted\"),aGTM.d.consent.feedback\u003dp,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Magento CC Cookie"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof localStorage||!localStorage)return!1;if(\"object\"!\u003dtypeof sessionStorage||!sessionStorage)return!1;var n\u003dlocalStorage.getItem(\"consent\");if(\"string\"!\u003dtypeof n||!n)return!1;var t\u003dJSON.parse(n);if(\"object\"!\u003dtypeof t||!t||!t.created||!t.services)return!1;var o\u003dsessionStorage.getItem(\"consent-cache\");if(\"string\"!\u003dtypeof o||!o)return!1;var s\u003dJSON.parse(o);if(\"object\"!\u003dtypeof s||!s||!s.categories)return!1;for(var a\u003d[],r\u003d[],c\u003d[],i\u003d0;i\u003cs.categories.length;i++){var d\u003ds.categories[i];if(\"object\"\u003d\u003dtypeof d\u0026\u0026d\u0026\u0026\"string\"\u003d\u003dtypeof d.name\u0026\u0026d.name\u0026\u0026d.id){var f\u003dd.name.replace(/,/g,\"\");d.required\u0026\u0026c.push(f),(d.checked||d.required)\u0026\u0026(a.push(f),r.push(d.id))}}var p\u003d[],g\u003d0,l\u003d[];for(i\u003d0;i\u003ct.services.length;i++){var G\u003dt.services[i];\"object\"\u003d\u003dtypeof G\u0026\u0026G\u0026\u0026\"string\"\u003d\u003dtypeof G.name\u0026\u0026G.name\u0026\u0026G.id\u0026\u0026(g++,G.hasConsent\u0026\u0026(p.push(G.name.replace(/,/g,\"\")),l.push(G.id)))}return a.length\u003e0\u0026\u0026(a.sort(),r.sort(),c.sort()),aGTM.d.consent.purposes\u003d\",\"+a.join(\",\")+\",\",aGTM.d.consent.purposes_ids\u003d\",\"+r.join(\",\")+\",\",aGTM.d.consent.purposes_essential\u003d\",\"+c.join(\",\")+\",\",p.length\u003e0\u0026\u0026(p.sort(),l.sort()),aGTM.d.consent.services\u003d\",\"+p.join(\",\")+\",\",aGTM.d.consent.services_ids\u003d\",\"+l.join(\",\")+\",\",aGTM.d.consent.feedback\u003d\"Consent given by user\",p.length\u003e0\u0026\u0026p.length\u003d\u003dg?aGTM.d.consent.feedback\u003d\"Consent full accepted\":p.length\u003e0\u0026\u0026p.length\u003cg?aGTM.d.consent.feedback\u003d\"Consent partially accepted\":0\u003d\u003dp.length\u0026\u0026g\u003e0\u0026\u0026(aGTM.d.consent.feedback\u003d\"Consent declined\"),aGTM.d.consent.hasResponse\u003d!0,!0};",
            "displayValue": "Matomo Consent Check"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof Optanon||\"function\"!\u003dtypeof Optanon.GetDomainData)return!1;var t\u003dOptanon.GetDomainData();if(\"object\"!\u003dtypeof t.ConsentIntegrationData||\"object\"!\u003dtypeof t.ConsentIntegrationData.consentPayload||\"object\"!\u003dtypeof t.ConsentIntegrationData.consentPayload.customPayload||\"object\"!\u003dtypeof t.ConsentIntegrationData.consentPayload.purposes||\"object\"!\u003dtypeof t.ConsentModel||\"string\"!\u003dtypeof t.ConsentModel.Name)return!1;var e\u003dt.ConsentIntegrationData.consentPayload;if(\"number\"!\u003dtypeof e.customPayload.Interaction)return!1;if(\"object\"!\u003dtypeof e.dsDataElements||\"string\"!\u003dtypeof e.dsDataElements.Country)return!1;aGTM.d.consent.interactions\u003de.customPayload.Interaction;var o\u003dnull,a\u003dnull;if(\"undefined\"!\u003dtypeof OneTrust\u0026\u0026OneTrust\u0026\u0026\"function\"\u003d\u003dtypeof OneTrust.IsAlertBoxClosed?a\u003dOneTrust:\"function\"\u003d\u003dtypeof Optanon.IsAlertBoxClosed\u0026\u0026(a\u003dOptanon),a){var s\u003dnull;try{s\u003da.IsAlertBoxClosed()}catch(n){s\u003dnull}!0!\u003d\u003ds\u0026\u0026!1!\u003d\u003ds||(o\u003ds)}var r\u003d!1\u003d\u003d\u003dt.ShowAlertNotice,p\u003d!1;if(!0\u003d\u003d\u003do)p\u003d!0;else if(!1\u003d\u003d\u003do\u0026\u0026r)p\u003d!0;else{if(!1\u003d\u003d\u003do)return!1;\"string\"\u003d\u003dtypeof e.dsDataElements.InteractionType\u0026\u0026e.dsDataElements.InteractionType\u0026\u0026(p\u003d!0),\"opt-in\"\u003d\u003dt.ConsentModel.Name\u0026\u0026\"number\"\u003d\u003dtypeof e.customPayload.Interaction\u0026\u0026e.customPayload.Interaction\u003e0\u0026\u0026(p\u003d!0)}if(!p)return!1;aGTM.d.consent.consent_model\u003dt.ConsentModel.Name,\"string\"\u003d\u003dtypeof t.cctId\u0026\u0026(aGTM.d.consent.consent_id\u003dt.cctId),\"object\"\u003d\u003dtypeof e.dsDataElements\u0026\u0026\"string\"\u003d\u003dtypeof e.dsDataElements.InteractionType\u0026\u0026(aGTM.d.consent.interaction_type\u003de.dsDataElements.InteractionType),\"object\"\u003d\u003dtypeof e.dsDataElements\u0026\u0026\"string\"\u003d\u003dtypeof e.dsDataElements.Country\u0026\u0026(aGTM.d.consent.country\u003de.dsDataElements.Country);for(var c\u003d{},i\u003d0,d\u003d{},u\u003d0,f\u003d0,l\u003d{},y\u003d0;y\u003ce.purposes.length;y++)l[e.purposes[y].Id]\u003de.purposes[y].TransactionType;for(y\u003d0;y\u003ct.Groups.length;y++)\"string\"\u003d\u003dtypeof l[t.Groups[y].PurposeId]\u0026\u0026(\"NO_CHOICE\"\u003d\u003dl[t.Groups[y].PurposeId]\u0026\u0026(d[t.Groups[y].OptanonGroupId]\u003dt.Groups[y].GroupName.replace(/[^\\w\\d _-]+/g,\"\"),u++),\"NO_CHOICE\"!\u003dl[t.Groups[y].PurposeId]\u0026\u0026\"CONFIRMED\"!\u003dl[t.Groups[y].PurposeId]||(c[t.Groups[y].OptanonGroupId]\u003dt.Groups[y].GroupName.replace(/[^\\w\\d _-]+/g,\"\"),i++),f++);var G\u003d[],T\u003d[];for(k in c)G.push(k),T.push(c[k]);return aGTM.d.consent.purposeIDs\u003d\",\"+G.join(\",\")+\",\",aGTM.d.consent.purposes\u003d\",\"+T.join(\",\")+\",\",!1\u003d\u003d\u003do\u0026\u0026r?aGTM.d.consent.feedback\u003d\"No banner shown (OneTrust geolocation rule)\":aGTM.d.consent.interaction_type?aGTM.d.consent.feedback\u003daGTM.d.consent.interaction_type:aGTM.d.consent.feedback\u003df\u003d\u003du?\"No OptIn Categories available\":i\u003d\u003df?\"Consent full accepted\":i\u003d\u003du?\"Consent declined\":i\u003cf?\"Consent partially accepted\":\"Consent given\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "OneTrust CookiePro"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003daGTM.c.purposes?aGTM.c.purposes.split(\",\"):[];if(\"object\"!\u003dtypeof cc||\"function\"!\u003dtypeof cc.getUserPreferences)return!1;var t\u003dcc.getUserPreferences(),a\u003dt.accept_type,o\u003dt.accepted_categories,c\u003dt.rejected_categories;if(\"string\"!\u003dtypeof a||\"object\"!\u003dtypeof o||\"object\"!\u003dtypeof c)return!1;for(var s\u003do.length,r\u003ds+c.length,f\u003d0;f\u003cs;f++)\"string\"\u003d\u003dtypeof o[f]\u0026\u0026n.push(o[f]);aGTM.d.consent.purposes\u003dn.length\u003e0?\",\"+n.join(\",\")+\",\":\"\";var i\u003d\"Consent available\";return 0\u003d\u003dr?i\u003d\"No purposes available\":s\u003cr?i\u003d\"Consent (partially) declined\":\"all\"\u003d\u003da\u0026\u0026(i\u003d\"Consent full accepted\"),aGTM.d.consent.feedback\u003di,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Orestbida Cookie Consent"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},aGTM.d.consent.req_ctr\u003daGTM.d.consent.req_ctr||0,aGTM.d.consent.blocked\u003d\"boolean\"\u003d\u003dtypeof aGTM.d.consent.blocked\u0026\u0026aGTM.d.consent.blocked,\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003dnew RegExp(\"acris_cookie_acc\u003d([^;]+)\");try{var o\u003ddocument;a\u003dn.exec(o.cookie)}catch(e){}if(void 0\u003d\u003d\u003da)var a\u003d\"\";else a\u003dnull!\u003da?unescape(a[1]):\"\";if(!a)return!1;n\u003dnew RegExp(\"acris_cookie_first_activated\u003d([^;]+)\");try{o\u003ddocument;t\u003dn.exec(o.cookie)}catch(e){}if(void 0\u003d\u003d\u003dt)var t\u003d\"\";else t\u003dnull!\u003dt?decodeURI(t[1]):\"\";if(!t)return!1;var i\u003d[],c\u003dt.split(\"|\").filter(Boolean);if(!c.length)return!1;for(var s\u003d{11:\"Google Analytics\",14:\"Google Adsense\",15:\"Google Ads Conversion Tracking\",18:\"Awin Affiliate Marketing\",49:\"Facebook Pixel\",230:\"Criteo Retargeting\",287:\"Emarsys\",446:\"Bing Ads\"},r\u003d0;r\u003cc.length;r++){var d\u003ds[c[r]]?s[c[r]]:c[r];i.push(\"string\"\u003d\u003dtypeof d?d.replace(/,/g,\"\"):d)}return aGTM.d.consent.services\u003d\",\"+i.join(\",\")+\",\",aGTM.d.consent.serviceIDs\u003d\",\"+c.join(\",\")+\",\",aGTM.d.consent.feedback\u003d\"Consent available\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Shopware Acris Cookie"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;var e\u003d\"co\";e+\u003d\"ok\",e+\u003d\"ie\";var t\u003dnew RegExp(\"Consent\u003d([^;]+)\");try{var a\u003ddocument,o\u003dt.exec(a[e])}catch(n){}if(void 0\u003d\u003d\u003do)o\u003d\"\";else\"string\"!\u003dtypeof(o\u003dnull!\u003do?o[1]:\"\")\u0026\u0026(o\u003do.toString());if(!o)return!1;var s\u003d\"string\"\u003d\u003dtypeof o\u0026\u0026o.length\u003e0\u0026\u0026/..+/.test(o);return aGTM.d.consent.purposes\u003ds?\",all,\":\"\",aGTM.d.consent.services\u003ds?\",all,\":\"\",aGTM.d.consent.vendors\u003ds?\",all,\":\"\",aGTM.d.consent.feedback\u003ds?\"Consent accepted\":\"Consent declined\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Simple Cookie RegEx Check"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"function\"!\u003dtypeof __tcfapi)return!1;var a\u003d!1,n\u003dnull;__tcfapi(\"getCustomVendorConsents\",2,function(e,o){a\u003do,n\u003de});if(\"boolean\"!\u003dtypeof a||!a)return!1;if(\"object\"!\u003dtypeof n||!n)return!1;if(\"boolean\"!\u003dtypeof n.newUser||n.newUser)return!1;if(\"object\"!\u003dtypeof n.grants||!n.grants)return!1;var o\u003daGTM.c.purposes?aGTM.c.purposes.split(\",\"):[],t\u003d[],r\u003d0,s\u003d{\"64480473796ea90689e58702\":\"Store and/or access information on a device\",\"64480473796ea90689e58722\":\"Use limited data to select advertising\",\"64480473796ea90689e58740\":\"Create profiles for personalised advertising\",\"64480473796ea90689e5875e\":\"Use profiles to select personalised advertising\",\"64480473796ea90689e5877c\":\"Create profiles to personalise content\",\"64480473796ea90689e58782\":\"Use profiles to select personalised content\",\"64480473796ea90689e58788\":\"Measure advertising performance\",\"64480473796ea90689e587a7\":\"Measure content performance\",\"64480473796ea90689e587ac\":\"Understand audiences through statistics or combinations of data from different sources\",\"64480473796ea90689e587ca\":\"Develop and improve services\",\"654b93ba18140306b70499b7\":\"Use limited data to select content\",\"64ff0f9f653e3805a8662e8c\":\"Functional\",\"64ff0f9f653e3805a8662e95\":\"Data Share\",\"64ff0f9f653e3805a8662e9b\":\"Social Media\",\"654b9434a5bdb40569d39098\":\"Data use for Identification\",\"64480473796ea90689e58722\":\"Use limited data to select advertising\",\"64480473796ea90689e58788\":\"Measure advertising performance\",\"64480473796ea90689e587a7\":\"Measure content performance\",\"64480473796ea90689e587ac\":\"Understand audiences through statistics or combinations of data from different sources\",\"64480473796ea90689e587ca\":\"Develop and improve services\"},c\u003daGTM.c.vendors?aGTM.c.vendors.split(\",\"):[],i\u003d[],f\u003d0,d\u003d{\"5e7e1298b8e05c4854221be9\":\"Google Inc.\",\"5ee7add94c24944fdb5c5ac6\":\"Hotjar\",\"5e717c8e69966540e4554f05\":\"Instagram\",\"5e839a38b8e05c4e491e738e\":\"Pinterest Inc.\",\"64ad94508c172204ffdb22a4\":\"plista GmbH\",\"5e7ac3fae30e7d1bc1ebf5e8\":\"YouTube\",\"5e542b3a4cd8884eb41b5a72\":\"Google Analytics\",\"63657be8bcb5be04a169758e\":\"Google Maps\",\"5f0f1187b8e05c109c2b8464\":\"JW Player\",\"5e952f6107d9d20c88e7c975\":\"Google Tag Manager\",\"5e7ced57b8e05c5a7d171cda\":\"Adform A/S\",\"62d1372b293cdf1ca87a36f0\":\"CleverPush GmbH\",\"5e98e7f1b8e05c111d01b462\":\"Criteo SA\",\"5ed6aeb2b8e05c2bbe33f4fa\":\"EASYmedia GmbH\",\"5f1aada6b8e05c306c0597d7\":\"Google Advertising Products\",\"5f48d229b8e05c60a307ad97\":\"Kameleoon SAS\",\"5e7ced57b8e05c485246ccde\":\"Outbrain UK Ltd\",\"5ee15bc6b8e05c164c398ae3\":\"RTB House S.A.\",\"5f23e826b8e05c0c0d4fdb8f\":\"Sourcepoint Technologies Inc. (non-CMP)\",\"5e37fc3e56a5e6615502f9c4\":\"Taboola Europe Limited\",\"5efefe25b8e05c109c2b8324\":\"The Reach Group GmbH\",\"5e865b36b8e05c48537f60a7\":\"The UK Trade Desk Ltd\",\"5e716fc09a0b5040d575080f\":\"Facebook Inc.\"};for(k in n.grants){var b\u003dJSON.parse(JSON.stringify(n.grants[k]));f++;var l\u003d!0;if(\"object\"\u003d\u003dtypeof b.purposeGrants)for(p in b.purposeGrants){for(var u\u003d!1,G\u003d0;G\u003ct.length;G++)t[G]\u003d\u003d\u003dp\u0026\u0026(u\u003d!0);u||(r++,\"boolean\"\u003d\u003dtypeof b.purposeGrants[p]\u0026\u0026b.purposeGrants[p]?(t.push(p),o.push(\"string\"\u003d\u003dtypeof s[p]?s[p]:p)):\"boolean\"!\u003dtypeof b.purposeGrants[p]||b.purposeGrants[p]||(l\u003d!1))}\"boolean\"\u003d\u003dtypeof b.vendorGrant\u0026\u0026b.vendorGrant\u0026\u0026l\u0026\u0026(i.push(k),c.push(\"string\"\u003d\u003dtypeof d[k]?d[k]:k))}var M\u003do.map(function(e){return e.replace(/,/g,\"\")}),T\u003dc.map(function(e){return e.replace(/,/g,\"\")});return aGTM.d.consent\u003daGTM.d.consent||{},aGTM.d.consent.purposes\u003d\",\"+M.join(\",\")+\",\",aGTM.d.consent.purposeIDs\u003d\",\"+t.join(\",\")+\",\",aGTM.d.consent.vendors\u003d\",\"+T.join(\",\")+\",\",aGTM.d.consent.vendorIDs\u003d\",\"+i.join(\",\")+\",\",aGTM.d.consent.feedback\u003d\"Consent available\",c.length\u003c\u003df\u0026\u0026o.length\u003c\u003dr?aGTM.d.consent.feedback\u003d\"Consent (partially) declined\":c.length\u003d\u003df\u0026\u0026o.length\u003d\u003dr\u0026\u0026(aGTM.d.consent.feedback\u003d\"Consent full accepted\"),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Sourcepoint"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof localStorage||!localStorage)return!1;var e\u003dlocalStorage.getItem(\"consentPermission\");if(\"string\"!\u003dtypeof e||!e)return!1;if(\"true\"!\u003de)return!1;var t\u003d[];return\"true\"\u003d\u003de\u0026\u0026t.push(\"Consent\"),aGTM.d.consent.purposes\u003d\",\"+t.join(\",\")+\",\",aGTM.d.consent.feedback\u003d\"Consent accepted\",aGTM.d.consent.hasResponse\u003d!0,!0};",
            "displayValue": "Tramino"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof UC_UI||\"function\"!\u003dtypeof UC_UI.getServicesBaseInfo)return!1;var t\u003dUC_UI.getServicesBaseInfo();if(\"object\"!\u003dtypeof t)return!1;if(0\u003d\u003dt.length)return!1;for(var e\u003d\"string\"\u003d\u003dtypeof aGTM.c.purposes?aGTM.c.purposes:\"\",o\u003d0,s\u003daGTM.c.services?aGTM.c.services.split(\",\"):[],a\u003d[],i\u003d0,r\u003d0,c\u003d0;c\u003ct.length;c++){if(\"object\"!\u003dtypeof t[c].consent)return!1;if(\"string\"\u003d\u003dtypeof t[c].id){var f\u003dt[c].consent;if(\"object\"!\u003dtypeof f.history)return!1;if(\"boolean\"!\u003dtypeof f.status||0\u003d\u003df.history.length)return!1;if(1\u003d\u003df.history.length\u0026\u0026\"string\"\u003d\u003dtypeof f.history[0].action\u0026\u0026\"onInitialPageLoad\"\u003d\u003df.history[0].action\u0026\u0026!f.status)return!1;if(aGTM.d.consent.nonEU\u003daGTM.d.consent.nonEU||!1,f.history.length\u003e0)for(var l\u003d0;l\u003cf.history.length;l++)\"string\"\u003d\u003dtypeof f.history[l].action\u0026\u0026\"boolean\"\u003d\u003dtypeof f.history[l].status\u0026\u0026\"onNonEURegion\"\u003d\u003df.history[l].action\u0026\u0026f.history[l].status\u0026\u0026(aGTM.d.consent.nonEU\u003d!0);if(i++,(aGTM.d.consent.nonEU||\"boolean\"\u003d\u003dtypeof t[c].isEssential\u0026\u0026t[c].isEssential)\u0026\u0026r++,f.status){s.push(\"string\"\u003d\u003dtypeof t[c].name?t[c].name.replace(/,/g,\"\"):t[c].id),a.push(t[c].id);var g\u003d\"string\"\u003d\u003dtypeof t[c].categorySlug?t[c].categorySlug.replace(/,/g,\"\"):\"Unknown Purpose \"+(o+1).toString();e.indexOf(\",\"+g+\",\")\u003c0\u0026\u0026(o++,e||(e\u003d\",\"),e\u003de+g+\",\")}}}aGTM.d.consent.purposes\u003de,s.length\u003e0\u0026\u0026(aGTM.d.consent.services\u003d\",\"+s.join(\",\")+\",\"),a.length\u003e0\u0026\u0026(aGTM.d.consent.serviceIDs\u003d\",\"+a.join(\",\")+\",\");var p\u003d\"Consent available\";return s.length\u003c\u003dr?p\u003d\"Consent declined\":s.length\u003d\u003di?p\u003d\"Consent full accepted\":i\u003es.length\u0026\u0026(p\u003d\"Consent partially accepted\"),aGTM.d.consent.feedback\u003dp,\"function\"\u003d\u003dtypeof UC_UI.getControllerId\u0026\u0026(aGTM.d.consent.consent_id\u003dUC_UI.getControllerId()),aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Usercentrics v2"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof __ucCmp||\"object\"!\u003dtypeof __ucCmp.cmpController||\"object\"!\u003dtypeof __ucCmp.cmpController.consent||\"object\"!\u003dtypeof __ucCmp.cmpController.dps||\"object\"!\u003dtypeof __ucCmp.cmpController.dps.categories||\"object\"!\u003dtypeof __ucCmp.cmpController.dps.services)return!1;if(\"boolean\"!\u003dtypeof __ucCmp.cmpController.consent.required||__ucCmp.cmpController.consent.required)return!1;var e\u003d__ucCmp.cmpController.dps.categories,t\u003d[];for(var o in e)if(e.hasOwnProperty(o)\u0026\u0026-1\u003d\u003d\u003dt.indexOf(o)){0;var c\u003de[o].state;\"ALL_ACCEPTED\"!\u003d\u003dc\u0026\u0026\"SOME_ACCEPTED\"!\u003d\u003dc||t.push(o)}var s\u003d__ucCmp.cmpController.dps.services,r\u003d[],l\u003d[],a\u003d0,p\u003d0;for(var i in s)if(s.hasOwnProperty(i)){a++;var u\u003ds[i];if(u.essential\u0026\u0026-1\u003d\u003d\u003dl.indexOf(i)\u0026\u0026p++,u.consent\u0026\u0026u.consent.given){var d\u003d\"string\"\u003d\u003dtypeof u.name?u.name.replace(/,/g,\"\"):u.name;-1\u003d\u003d\u003dr.indexOf(d)\u0026\u0026r.push(d),-1\u003d\u003d\u003dl.indexOf(i)\u0026\u0026l.push(i)}if(u.subservices)for(var C in u.subservices)if(u.subservices.hasOwnProperty(C)){a++;var m\u003du.subservices[C];m.essential\u0026\u0026-1\u003d\u003d\u003dl.indexOf(C)\u0026\u0026p++,m.consent\u0026\u0026m.consent.given\u0026\u0026(r.push(\"string\"\u003d\u003dtypeof m.name?m.name.replace(/,/g,\"\"):m.name),l.push(C))}}t.length\u003e0\u0026\u0026(aGTM.d.consent.purposes\u003d\",\"+t.join(\",\")+\",\"),r.length\u003e0\u0026\u0026(aGTM.d.consent.services\u003d\",\"+r.join(\",\")+\",\"),l.length\u003e0\u0026\u0026(aGTM.d.consent.serviceIDs\u003d\",\"+l.join(\",\")+\",\");var _\u003d\"Consent available\";r.length\u003e0\u0026\u0026r.length\u003d\u003da?_\u003d\"Consent full accepted\":r.length\u003e0\u0026\u0026r.length\u003ep?_\u003d\"Consent partially accepted\":r.length\u003e0\u0026\u0026r.length\u003d\u003dp?_\u003d\"Consent declined\":0\u003d\u003dr.length\u0026\u0026(_\u003d\"No Consent configured\"),aGTM.d.consent.feedback\u003d_,aGTM.d.consent.consent_id\u003d\"\",\"string\"\u003d\u003dtypeof __ucCmp.cmpController.consent.controllerId\u0026\u0026(aGTM.d.consent.consent_id\u003d__ucCmp.cmpController.consent.controllerId),\"object\"\u003d\u003dtypeof __ucCmp.cmpController.consent.setting\u0026\u0026__ucCmp.cmpController.consent.setting\u0026\u0026(aGTM.d.consent.cmp_id\u003d__ucCmp.cmpController.consent.setting.id||null,aGTM.d.consent.legal\u003d__ucCmp.cmpController.consent.setting.legal||null),aGTM.d.consent.language\u003d__ucCmp.cmpController.consent.language||null,aGTM.d.consent.required\u003d__ucCmp.cmpController.consent.required||null,aGTM.d.consent.status\u003d__ucCmp.cmpController.consent.status||null,aGTM.d.consent.type\u003d__ucCmp.cmpController.consent.type||null,aGTM.d.consent.updatedBy\u003d__ucCmp.cmpController.consent.updatedBy||null,aGTM.d.consent.version\u003d__ucCmp.cmpController.consent.version||null;var f\u003dJSON.parse(JSON.stringify(aGTM.d.consent));return f.hasResponse\u003d!0,window.usercentrics_aData\u003df,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Usercentrics v3 and newer Cookiebot"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(window.Shopify\u0026\u0026\"function\"\u003d\u003dtypeof window.Shopify.loadFeatures\u0026\u0026window.Shopify.loadFeatures([{name:\"consent-tracking-api\",version:\"0.1\"}],function(n){}),\"object\"!\u003dtypeof Shopify||\"object\"!\u003dtypeof Shopify.customerPrivacy||\"function\"!\u003dtypeof Shopify.customerPrivacy.currentVisitorConsent||\"function\"!\u003dtypeof Shopify.customerPrivacy.getTrackingConsent)return!1;var e\u003dShopify.customerPrivacy.getTrackingConsent();if(\"string\"!\u003dtypeof e||\"yes\"!\u003de\u0026\u0026\"no\"!\u003de)return!1;var o\u003dShopify.customerPrivacy.currentVisitorConsent();o.sale_of_data||\"function\"!\u003dtypeof Shopify.customerPrivacy.saleOfDataAllowed||(o.sale_of_data\u003dShopify.customerPrivacy.saleOfDataAllowed()?\"yes\":\"no\");var t\u003d!0;\"function\"!\u003dtypeof Shopify.customerPrivacy.shouldShowBanner||Shopify.customerPrivacy.shouldShowBanner()||(t\u003d!1);var i\u003d[],a\u003d0;for(var c in o)a++,\"yes\"!\u003d\u003do[c]\u0026\u0026t||i.push(c);return i.length\u003e0\u0026\u0026i.sort(),aGTM.d.consent.purposes\u003d\",essential,\"+i.join(\",\")+\",\",\"function\"\u003d\u003dtypeof Shopify.customerPrivacy.consentId\u0026\u0026(aGTM.d.consent.consent_id\u003dShopify.customerPrivacy.consentId()),\"function\"\u003d\u003dtypeof Shopify.customerPrivacy.getRegion\u0026\u0026(aGTM.d.consent.region\u003dShopify.customerPrivacy.getRegion()),aGTM.d.consent.feedback\u003d\"Consent given by user\",i.length\u003e0\u0026\u0026i.length\u003d\u003da?aGTM.d.consent.feedback\u003d\"Consent full accepted\":i.length\u003e0\u0026\u0026i.length\u003ca?aGTM.d.consent.feedback\u003d\"Consent partially accepted\":0\u003d\u003di.length\u0026\u0026a\u003e0\u0026\u0026(aGTM.d.consent.feedback\u003d\"Consent declined\"),aGTM.d.consent.hasResponse\u003d!0,!0};",
            "displayValue": "Shopify Consent Tool"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"object\"!\u003dtypeof localStorage||!localStorage)return!1;if(\"object\"!\u003dtypeof perspectiveData||!perspectiveData||\"string\"!\u003dtypeof perspectiveData.campaignId)return!1;var n\u003dperspectiveData.campaignId,t\u003dlocalStorage.getItem(\"perspective.tracking-preferences.\"+n);if(\"string\"!\u003dtypeof t||!t)return!1;var a\u003dJSON.parse(t),o\u003d[],c\u003d0;for(var i in a)c++,!0\u003d\u003d\u003da[i]\u0026\u0026o.push(i);return o.length\u003e0\u0026\u0026o.sort(),aGTM.d.consent.services\u003d\",\"+o.join(\",\")+\",Google Analytics,LinkedIn Insight Tag,Meta Pixel,\",aGTM.d.consent.feedback\u003d\"Consent given by user\",o.length\u003e0\u0026\u0026o.length\u003d\u003dc?aGTM.d.consent.feedback\u003d\"Consent full accepted\":o.length\u003e0\u0026\u0026o.length\u003cc?aGTM.d.consent.feedback\u003d\"Consent partially accepted\":0\u003d\u003do.length\u0026\u0026c\u003e0\u0026\u0026(aGTM.d.consent.feedback\u003d\"Consent declined\"),aGTM.d.consent.hasResponse\u003d!0,!0};",
            "displayValue": "Perspective Funnel Consent Banner"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(\"function\"!\u003dtypeof sp||\"object\"!\u003dtypeof sp.allGivenConsents||!sp.allGivenConsents||\"function\"!\u003dtypeof sp.checkConsent)return!1;for(var n\u003d[],t\u003d[],o\u003d[],s\u003d[],a\u003d0,c\u003d0;c\u003csp.allGivenConsents.length;c++){var i\u003dsp.allGivenConsents[c];if(\"object\"\u003d\u003dtypeof i\u0026\u0026i\u0026\u0026void 0!\u003d\u003di.ComplianceTypeID\u0026\u0026\"string\"\u003d\u003dtypeof i.ComplianceType\u0026\u0026(i.ConsentGiven\u0026\u0026(n.push(i.ComplianceType),t.push(String(i.ComplianceTypeID))),\"string\"\u003d\u003dtypeof i.PluginPreferences)){try{var p\u003dJSON.parse(i.PluginPreferences)}catch(e){p\u003d[]}if(\"object\"\u003d\u003dtypeof p\u0026\u0026\"number\"\u003d\u003dtypeof p.length\u0026\u0026p)for(var f\u003d0;f\u003cp.length;f++){var l\u003dp[f];\"object\"\u003d\u003dtypeof l\u0026\u0026l\u0026\u0026void 0!\u003d\u003di.ComplianceTypeID\u0026\u0026\"string\"\u003d\u003dtypeof l.ComplianceType\u0026\u0026(a++,sp.checkConsent(l.ComplianceType)\u0026\u0026(o.push(l.ComplianceType),s.push(String(l.ComplianceTypeID))))}}}return aGTM.d.consent.purposes\u003d\",\"+n.join(\",\")+\",\",aGTM.d.consent.purposesIDs\u003d\",\"+t.join(\",\")+\",\",aGTM.d.consent.services\u003d\",\"+o.join(\",\")+\",\",aGTM.d.consent.servicesIDs\u003d\",\"+s.join(\",\")+\",\",aGTM.d.consent.feedback\u003d\"Consent given by user\",o.length\u003e0\u0026\u0026o.length\u003d\u003da?aGTM.d.consent.feedback\u003d\"Consent full accepted\":o.length\u003e0\u0026\u0026o.length\u003ca?aGTM.d.consent.feedback\u003d\"Consent partially accepted\":0\u003d\u003do.length\u0026\u0026a\u003e0\u0026\u0026(aGTM.d.consent.feedback\u003d\"Consent declined\"),aGTM.d.consent.hasResponse\u003d!0,!0};",
            "displayValue": "Secure Privacy"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003dnew RegExp(\"(^|;\\\\s*)cookiePreferences\u003d([^;]*)\").exec(document.cookie);if(!n)return!1;var o,a\u003ddecodeURIComponent(n[2]);try{o\u003dJSON.parse(a)}catch(e){return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e11\",{error:\"invalid JSON\"}),!1}var t\u003d[],r\u003d[];if(o\u0026\u0026o.groups)for(var i in o.groups)if(o.groups.hasOwnProperty(i)){var s\u003do.groups[i];if(s\u0026\u0026!0\u003d\u003d\u003ds.active\u0026\u0026\"string\"\u003d\u003dtypeof s.name\u0026\u0026r.push(s.name.replace(/,/g,\"\")),s\u0026\u0026s.cookies)for(var c in s.cookies)if(s.cookies.hasOwnProperty(c)){var f\u003ds.cookies[c];f\u0026\u0026!0\u003d\u003d\u003df.active\u0026\u0026\"string\"\u003d\u003dtypeof f.name\u0026\u0026t.push(f.name.replace(/,/g,\"\"))}}return aGTM.d.consent.services\u003dt.length?\",\"+t.join(\",\")+\",\":\"\",aGTM.d.consent.purposes\u003dr.length?\",\"+r.join(\",\")+\",\":\"\",aGTM.d.consent.feedback\u003dt.length?\"Consent accepted\":\"Consent declined\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Shopware 5 Cookie"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;var n\u003d\"co\";n+\u003d\"ok\",n+\u003d\"ie\";var t\u003dnew RegExp(\"cookie-preference\u003d([^;]+)\");try{var o\u003ddocument,a\u003dt.exec(o[n])}catch(e){return!1}if(void 0\u003d\u003d\u003da)a\u003d\"\";else\"string\"!\u003dtypeof(a\u003dnull!\u003da?a[1]:\"\")\u0026\u0026(a\u003da.toString());if(!a||\"1\"!\u003da)return!1;for(var i\u003d[],c\u003ddocument.cookie.split(\";\"),s\u003d0;s\u003cc.length;s++){var r\u003dc[s].split(\"\u003d\");if(!(r.length\u003c2)){var f\u003dr[0].replace(/^\\s+|\\s+$/g,\"\"),d\u003dr[1]?decodeURIComponent(r[1]):\"\";/-enabled$/.test(f)\u0026\u0026\"1\"\u003d\u003d\u003dd\u0026\u0026i.push(f)}}return aGTM.d.consent.services\u003di.length?\",\"+i.join(\",\")+\",\":\"\",aGTM.d.consent.feedback\u003di.length?\"Consent accepted\":\"Consent declined\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Shopware 6 Cookie"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(n){if(\"string\"!\u003dtypeof n||\"init\"!\u003dn\u0026\u0026\"update\"!\u003dn)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:n}),!1;if(aGTM.d.consent\u003daGTM.d.consent||{},\"init\"\u003d\u003dn\u0026\u0026aGTM.d.consent.hasResponse)return!0;var e\u003d\"object\"\u003d\u003dtypeof window.PPConsentManager\u0026\u0026window.PPConsentManager?window.PPConsentManager:null;if(!e||\"function\"!\u003dtypeof e.hasConsentCategory||\"function\"!\u003dtypeof e.hasConsentService)return!1;var t\u003d\"string\"\u003d\u003dtypeof e._cookiePrefix?e._cookiePrefix:\"ppcm-consent-\",o\u003dt+\"category-\",a\u003dt+\"service-\",i\u003dnull;try{e._config\u0026\u0026null!\u003d\u003de._config.consentVersion\u0026\u0026void 0!\u003d\u003de._config.consentVersion\u0026\u0026(i\u003dString(e._config.consentVersion))}catch(n){i\u003dnull}var s\u003d\"co\";s+\u003d\"ok\",s+\u003d\"ie\";var c\u003d[];try{var r\u003ddocument;c\u003dString(r[s]).split(\";\")}catch(n){return!1}for(var f\u003d[],d\u003d[],g\u003d!1,p\u003d0,M\u003d0,l\u003d0;l\u003cc.length;l++){var G\u003dc[l].indexOf(\"\u003d\"),T\u003d(G\u003c0?c[l]:c[l].substring(0,G)).replace(/^\\s+|\\s+$/g,\"\");if(T){var u\u003d0\u003d\u003d\u003dT.indexOf(o),h\u003d!u\u0026\u00260\u003d\u003d\u003dT.indexOf(a);if(u||h){p++;var v\u003dT.substring((u?o:a).length);if(!/^[A-Za-z0-9_.:-]{1,64}$/.test(v)||f.length+d.length\u003e\u003d50)M++;else{var y\u003d!1;try{y\u003du?e.hasConsentCategory(v):e.hasConsentService(v)}catch(n){return!1}var _\u003du?f:d;y?(_.indexOf(v)\u003c0\u0026\u0026_.push(v),g\u003d!0):null!\u003d\u003di\u0026\u0026(G\u003c0?\"\":c[l].substring(G+1)).split(\",\")[0]\u003d\u003d\u003di\u0026\u0026(g\u003d!0)}}}}return!0!\u003d\u003daGTM.d.ppcm_scanned\u0026\u0026\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026(aGTM.d.ppcm_scanned\u003d!0,aGTM.f.log(\"m_ppcm_scan\",{prefix:t,matched:p,skipped:M})),g?aGTM.d.ppcm_decided\u003d!0:!0\u003d\u003d\u003daGTM.d.ppcm_decided\u0026\u0026(g\u003d!0),!!g\u0026\u0026(f.sort(),d.sort(),aGTM.d.consent.purposes\u003df.length\u003e0?\",\"+f.join(\",\")+\",\":\"\",aGTM.d.consent.services\u003dd.length\u003e0?\",\"+d.join(\",\")+\",\":\"\",aGTM.d.consent.feedback\u003df.length\u003e0||d.length\u003e0?\"Consent given by user\":\"Consent declined\",aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0)};",
            "displayValue": "PP Consent Manager (PixelPoint)"
          },
          {
            "value": "aGTM.f.consent_check\u003dfunction(e){if(\"string\"!\u003dtypeof e||\"init\"!\u003de\u0026\u0026\"update\"!\u003de)return\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"e10\",{action:e}),!1;aGTM.d.consent\u003daGTM.d.consent||{};var n\u003d\"object\"\u003d\u003dtypeof complianz\u0026\u0026!!complianz\u0026\u0026\"function\"\u003d\u003dtypeof cmplz_get_banner_status\u0026\u0026\"function\"\u003d\u003dtypeof cmplz_accepted_categories;if(n\u0026\u0026!aGTM.d.cmplzListener\u0026\u0026\"undefined\"!\u003dtypeof document\u0026\u0026\"function\"\u003d\u003dtypeof document.addEventListener\u0026\u0026\"function\"\u003d\u003dtypeof setTimeout){aGTM.d.cmplzListener\u003d!0;var onDecision\u003dfunction(){aGTM.d.cmplzPending||(aGTM.d.cmplzPending\u003d!0,setTimeout(function(){aGTM.d.cmplzPending\u003d!1,aGTM.d.consent\u0026\u0026aGTM.d.consent.hasResponse?\"function\"\u003d\u003dtypeof aGTM.f.run_cc\u0026\u0026aGTM.f.run_cc(\"update\"):\"function\"\u003d\u003dtypeof aGTM.f.call_cc\u0026\u0026aGTM.f.call_cc()\u0026\u0026\"function\"\u003d\u003dtypeof aGTM.f.start_consent_poll\u0026\u0026aGTM.f.start_consent_poll()},0))};document.addEventListener(\"cmplz_fire_categories\",onDecision),document.addEventListener(\"cmplz_banner_status\",onDecision)}if(\"init\"\u003d\u003de\u0026\u0026aGTM.d.consent.hasResponse)return!0;if(!n)return!1;if(\"string\"!\u003dtypeof window.wp_consent_type)return!1;var t\u003d\"string\"\u003d\u003dtypeof complianz.consenttype?complianz.consenttype:\"\",o\u003d\"optout\"\u003d\u003dt||\"other\"\u003d\u003dt,a\u003d\"dismissed\"\u003d\u003dcmplz_get_banner_status();if(!a\u0026\u0026!o)return!1;var c\u003dcmplz_accepted_categories();if(\"object\"!\u003dtypeof c||!c||\"number\"!\u003dtypeof c.length)return!1;for(var i\u003daGTM.c\u0026\u0026aGTM.c.purposes?aGTM.c.purposes.split(\",\"):[],s\u003d0,r\u003d0;r\u003cc.length;r++)\"string\"\u003d\u003dtypeof c[r]\u0026\u0026\"\"!\u003dc[r]\u0026\u0026(i.push(c[r]),\"functional\"!\u003dc[r]\u0026\u0026s++);aGTM.d.consent.purposes\u003di.length\u003e0?\",\"+i.join(\",\")+\",\":\"\";var p\u003d[];if(\"function\"\u003d\u003dtypeof cmplz_get_all_service_consents){var f\u003dcmplz_get_all_service_consents();if(\"object\"\u003d\u003dtypeof f\u0026\u0026f)for(var l in f)f.hasOwnProperty(l)\u0026\u0026!0\u003d\u003d\u003df[l]\u0026\u0026p.push(l)}aGTM.d.consent.services\u003dp.length\u003e0?\",\"+p.join(\",\")+\",\":\"\";var d\u003d0;if(\"object\"\u003d\u003dtypeof complianz.categories\u0026\u0026complianz.categories)for(var u in complianz.categories)complianz.categories.hasOwnProperty(u)\u0026\u0026\"functional\"!\u003du\u0026\u0026d++;var T\u003d\"Consent available\";return o\u0026\u0026!a?T\u003d\"No answer required (\"+t+\")\":0\u003d\u003ds?T\u003d\"Consent declined\":d\u003e0\u0026\u0026s\u003e\u003dd?T\u003d\"Consent accepted\":d\u003e0\u0026\u0026(T\u003d\"Consent partially accepted\"),aGTM.d.consent.feedback\u003dT,aGTM.d.consent.hasResponse\u003d!0,\"function\"\u003d\u003dtypeof aGTM.f.log\u0026\u0026aGTM.f.log(\"m2\",JSON.parse(JSON.stringify(aGTM.d.consent))),!0};",
            "displayValue": "Complianz"
          }
        ],
        "simpleValueType": true,
        "notSetText": "Not set / Custom"
      },
      {
        "type": "CHECKBOX",
        "name": "cmp_custom_active",
        "help": "Only when Used CMP is \"Not set / Custom\": uses the code below as the consent check instead of a built-in one.",
        "checkboxText": "Custom CMP Check",
        "simpleValueType": true,
        "enablingConditions": [
          {
            "paramName": "cmp",
            "paramValue": "",
            "type": "NOT_PRESENT"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "cmp_custom_code",
        "help": "JavaScript that defines aGTM.f.consent_check = function(action){...}. aGTM calls it with \"init\" and \"update\". It must fill aGTM.d.consent.purposes / services / vendors as comma-wrapped strings (e.g. \",analytics,\"), set aGTM.d.consent.hasResponse = true once the visitor has decided, and return true; return false while no decision is available. The default code is a placeholder: it reports a decision with empty lists (hasResponse = true, nothing granted), so containers with Consent Check = yes stay unloaded until you replace it. The code is inserted into /aGTM.js verbatim - a syntax error breaks the whole script.",
        "displayName": "Your Code for CMP Check",
        "simpleValueType": true,
        "defaultValue": "aGTM.f.consent_check \u003d aGTM.f.consent_check || function (action) { if (!aGTM.d.config) { aGTM.f.log(\u0027e2\u0027, null); return false; } if (typeof action!\u003d\u0027string\u0027 || (action!\u003d\u0027init\u0027\u0026\u0026action!\u003d\u0027update\u0027)) { aGTM.f.log(\u0027e3\u0027, {action:action}); return false; } aGTM.d.consent \u003d aGTM.d.consent || {}; if (action\u003d\u003d\u0027init\u0027 \u0026\u0026 aGTM.d.consent.hasResponse) return true; var purposes \u003d typeof aGTM.c.purposes\u003d\u003d\u0027string\u0027 ? \u0027,\u0027+aGTM.c.purposes+\u0027,\u0027 : \u0027\u0027; var services \u003d typeof aGTM.c.services\u003d\u003d\u0027string\u0027 ? \u0027,\u0027+aGTM.c.services+\u0027,\u0027 : \u0027\u0027; var vendors \u003d typeof aGTM.c.vendors\u003d\u003d\u0027string\u0027 ? \u0027,\u0027+aGTM.c.vendors+\u0027,\u0027 : \u0027\u0027; aGTM.d.consent.purposes \u003d purposes; aGTM.d.consent.services \u003d services; aGTM.d.consent.vendors \u003d vendors; aGTM.d.consent.feedback \u003d \u0027no valid check fct given, cfg used\u0027; aGTM.d.consent.hasResponse \u003d true; aGTM.f.log(\u0027m2\u0027, JSON.parse(JSON.stringify(aGTM.d.consent))); return true; };",
        "enablingConditions": [
          {
            "paramName": "cmp_custom_active",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "PARAM_TABLE",
        "name": "consent",
        "displayName": "Consent Check Conditions",
        "paramTableColumns": [
          {
            "param": {
              "type": "SELECT",
              "name": "consent_type",
              "displayName": "Type",
              "macrosInSelect": true,
              "selectItems": [
                {
                  "value": "gtmPurposes",
                  "displayValue": "gtmPurposes"
                },
                {
                  "value": "gtmServices",
                  "displayValue": "gtmServices"
                },
                {
                  "value": "gtmVendors",
                  "displayValue": "gtmVendors"
                }
              ],
              "simpleValueType": true
            },
            "isUnique": true
          },
          {
            "param": {
              "type": "TEXT",
              "name": "consent_value",
              "displayName": "Value",
              "simpleValueType": true
            },
            "isUnique": false
          }
        ],
        "newRowButtonText": "Add Consent Check",
        "notSetText": "EMPTY MEANS NO GTM: since v1.5 an empty table is fail-closed — with no condition here, aGTM loads no GTM at all. Add at least one condition, or tick the opt-out below if you deliberately want no consent gate.",
        "help": "Defines what has to be granted before aGTM loads GTM.<br/><br/>This table only decides whether GTM loads in the browser. It does not decide the user ID cookie - that requirement is set in Consent Service / Purpose / Vendor under Session &amp; User Data, with different rules (one name per field, OR).<br/><br/><b>Empty = no GTM (changed in v1.5).</b> With no row, aGTM loads no container at all. Up to v1.4 an empty table meant the opposite — the check passed for everybody and GTM loaded even after Deny all. If that is what you actually want, say so with the opt-out below; leaving the form blank no longer expresses it.<br/><br/><b>Type:</b> pick the one your CMP adapter actually fills — not every adapter fills all three (purposes only: cookiebot, onetrust, orestbida, shopify, clickskeks · services only: ccm19, shopware6, acris, perspectivefunnel · purposes+vendors: consentmanager, sourcepoint). A type your adapter never fills means GTM never loads at all.<br/><br/><b>Value:</b> the exact string the CMP emits (Cookiebot: the keys of <code>Cookiebot.consent</code>, e.g. statistics · CCM19: the embedding name from the CCM19 backend), not a free-text label. <b>Two very different jobs — pick deliberately.</b> If this table is meant to <i>gate</i> (no GTM unless the visitor agreed to something), then <b>do not name the essential/necessary category</b>: many CMPs report it even after Deny all, so the gate would stand open for everyone. If instead you deliberately load GTM as an <b>essential service</b> — regardless of what the visitor chooses, but only once a choice exists — then the non-selectable category is exactly the right entry. The table then means <i>wait for a decision</i> instead of <i>wait for a yes</i>.<br/><br/><b>One row per type.</b> For several requirements put them comma-separated into a single value; they are combined with AND. Up to v1.4 a second row of the same type silently overwrote the first, so the gate that ran was weaker than the one shown here. As of v1.5 the values are <b>merged</b>: an older configuration carrying such a pair now requires both, and the container log carries one <code>warn</code> line per affected type with the resulting value. That is <b>stricter</b> than before, so it is the first place to look if GTM stopped loading after the update; merge the rows into one and the line goes away. The Type column also refuses a new duplicate row. Rows that carry no requirement are refused with their own log line — a value that is not a string, a type outside the six known ones, or a row that adds nothing (empty, blank, or a repetition).<br/><br/><b>Scope — three states, and they are not symmetric:</b><br/>1. <b>Empty (default):</b> no GTM for anybody, on either path. The library refuses before the auto-denial fallback is ever reached.<br/>2. <b>Empty + the opt-out below:</b> GTM loads for everybody, and the auto-denial checkbox becomes powerless too — the granted result wins before it is consulted.<br/>3. <b>Filled:</b> this table gates the normal CMP path (a visitor who actually decided), while the auto-denial path is governed by the Load GTM even under server-side auto-denial checkbox. Only in this state are the two an AND over two different visitor populations.<br/><br/><b>Accept it like this:</b> click Deny all, then read <code>aGTM.d.consent.gtmConsent</code> in the browser console — it must be false."
      },
      {
        "type": "CHECKBOX",
        "name": "allow_empty_consent_conditions",
        "checkboxText": "Load GTM without any consent gate (only when the table above is empty)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Restores the pre-v1.5 behaviour for an EMPTY condition table: GTM loads regardless of what the CMP reports. Leave this off unless you deliberately run no consent gate — for example a container that carries nothing requiring consent. It cannot weaken a gate you did configure: with at least one row in the table above, this checkbox has no effect at all.<br/><br/>Tick it only together with a documented reason. If GTM stopped loading after the v1.5 update, the fix is almost always a missing row in the table, not this switch."
      },
      {
        "type": "GROUP",
        "name": "cmp_other",
        "displayName": "Advanced CMP Settings",
        "groupStyle": "ZIPPY_OPEN_ON_PARAM",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "useListener",
            "checkboxText": "Use Event Listener (instead of a Timer)",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "Use an event listener to check the consent (true). If it is false, a timer will be used (default) to check the consent. You should add the following command to your Consent Event Listener: aGTM.f.call_cc(); The function returns true, if the consent info has loaded successful, otherwise false. Make sure, that the aGTM lib is loaded before the event listener runs!* If you don\u0027t know what that means, leave this option to false (default). For more information, read the \u003ca href\u003d\"https://github.com/Andiministrator/aGTM#use-event-listeners-instead-of-the-default-timer\"\u003eDocumentation for \"Use Event Listeners instead of the default timer\"\u003c/a\u003e."
          },
          {
            "type": "TEXT",
            "name": "consent_events",
            "displayName": "Consent update events (fired via aGTM.f.fire)",
            "simpleValueType": true,
            "canBeEmptyString": true,
            "defaultValue": "",
            "help": "Comma-separated event names that make aGTM re-read the CMP (run the consent check again), e.g. cmpEvent,cmpUpdate. Only events that go through aGTM.f.fire() count — an event your CMP pushes directly into the dataLayer (dataLayer.push) is not seen here. With Enable Consent Store route on, the library also polls the CMP every 2 seconds, so this field is usually not needed. Optional attribute filter: cmpEvent[attr:value] triggers only when the event's attr equals value, cmpEvent[attr] when attr exists. For more information, read the documentation chapter Updating Consent Information.",
            "valueHint": "cmpEvent,cmpUpdate"
          }
        ]
      },
      {
        "type": "LABEL",
        "name": "cmp_help",
        "displayName": "Read the \u003ca href\u003d\"https://github.com/Andiministrator/aGTM?tab\u003dreadme-ov-file#consent-handling\"\u003eDocumentation Chapter\u003c/a\u003e for more information."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMother",
    "displayName": "Other aGTM Settings",
    "groupStyle": "ZIPPY_OPEN_ON_PARAM",
    "subParams": [
      {
        "type": "TEXT",
        "name": "gdl",
        "displayName": "Name of GTM Datalayer",
        "simpleValueType": true,
        "help": "If you need a diffrenet name (as \"dataLayer\") for the GTM Datalayer, you can specify the Datalayer Name here.",
        "valueHint": "dataLayer"
      },
      {
        "type": "SELECT",
        "name": "dlOrgPush",
        "displayName": "Action for dataLayer.push Hook",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "-",
            "displayValue": "Do Nothing"
          },
          {
            "value": "log",
            "displayValue": "Just send an Exception Event"
          },
          {
            "value": "use",
            "displayValue": "Use the original function"
          },
          {
            "value": "restore",
            "displayValue": "Restore the overwritten function with the original function"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "-",
        "help": "\u003cp\u003eThe dataLayer.push function is the connection from the dataLayer Array to the Google Tag Manager. If this function is changed, the connection can be lost. With this feature you can decide, what to do in this case.\u003c/p\u003e\u003cp\u003eEvery option except \"Do Nothing\" pushes an \u003ccode\u003eexception\u003c/code\u003e event once per page. Its \u003ccode\u003efct_hook_src\u003c/code\u003e names the script that replaced the function (URL without query string; \u003ccode\u003einline\u003c/code\u003e for an inline script of the page, empty if unknown). \"Use\" and \"Restore\" cut the hooking script off from the dataLayer — it then no longer sees aGTM's events.\u003c/p\u003e"
      },
      {
        "type": "GROUP",
        "name": "apiServices",
        "displayName": "Client Detection (Fingerprint \u0026 Bot Check)",
        "groupStyle": "ZIPPY_OPEN_ON_PARAM",
        "subParams": [
          {
            "type": "TEXT",
            "name": "client_ip",
            "displayName": "Client IP Address",
            "simpleValueType": true,
            "help": "Client IP address — used for <b>fingerprint generation</b> and (if enabled) <b>bot check</b>. Use the same variable as in your serverside_fingerprint template.<br /><br /><b>Use a trusted source.</b> Left empty, the Client falls back to <code>getRemoteAddress()</code>, which reads <code>Forwarded</code> / <code>X-Forwarded-For</code> — headers a visitor can send themselves unless every proxy in front of the sGTM overwrites them. Whoever knows a visitor's IP and the other headers that enter the fingerprint (user agent, language, geo) can then derive that visitor's fingerprint ID and read the session data served for it (session ID, counters, GA4/Microsoft IDs, source, attribution). Take the IP from a header your own proxy sets and overwrites (e.g. the variable template request_header_data v1.2, setting \"Automatic and safe\"). Debug mode logs when the fallback is used."
          },
          {
            "type": "TEXT",
            "name": "sgtm_host",
            "displayName": "sGTM Hostname (for Fingerprint)",
            "simpleValueType": true,
            "help": "Hostname of this sGTM instance — used for <b>fingerprint generation</b>. Must match the value in your serverside_fingerprint template (e.g. www.example.com)."
          },
          {
            "type": "CHECKBOX",
            "name": "botCheckEnabled",
            "help": "Turns the bot check on. Needs the API URL for Bot Check below. Costs one HTTP request to that service per /aGTM.js request - the visitor's response waits for it, up to 5 seconds. Bot Check Mode decides what happens to a detected bot. The ASN block list below works without this checkbox.",
            "checkboxText": "Enable Bot Check",
            "simpleValueType": true
          },
          {
            "type": "TEXT",
            "name": "botCheck",
            "displayName": "API URL for Bot Check",
            "simpleValueType": true,
            "help": "URL of your bot-check service. Used only when Enable Bot Check is ticked; with the checkbox on and this field empty, nothing is checked and the container log warns on every request.<br /><br />On every /aGTM.js request the Client sends a GET to this URL with a Base64-encoded JSON object: {\"UserAgent\":\"&lt;visitor user agent&gt;\",\"ClientIP\":\"&lt;visitor IP&gt;\"}, converted to URL-safe Base64 (base64url: + to -, / to _) and attached as the last path segment — your service must decode base64url accordingly. Enter the URL without a trailing slash; one is added automatically.<br /><br />Example: the field value https://api.example.com/botCheckService gives the request https://api.example.com/botCheckService/eyJVc2VyQWdlbnQiOiAiTW96aWxsYS8uLi4iLCAiQ2xpZW50SVAiOiAiODcuMTIxLjE5Mi42NCJ9<br /><br />The service must answer with a JSON body containing an isBot field (true or false), e.g. {\"isBot\": false}. The HTTP status code is ignored - the body is read on any completed response, so services that signal the verdict through the status (e.g. 403 for a bot, 200 otherwise) work as expected.<br /><br />The response to the visitor waits for this call, up to 5 seconds. If the service does not answer in time, fails, or returns no boolean isBot, the visitor is served normally (verdict band \"unknown\").<br /><br />What isBot: true does depends on Bot Check Mode: Block answers 403 and delivers no library (and therefore no GTM); Only mark delivers as usual.<br /><br />Optional extra fields - if the response also carries score (number), band (string), primarySignal (string) or signals (array of {type, category, score, confirmed}), they are passed to the browser as aGTM.d.bot for a non-blocked visitor. Use them in webGTM to mark borderline traffic (e.g. a traffic_type dimension); they never block on their own. Any other field, including each signal's detail object, is dropped and never reaches the page."
          },
          {
            "type": "SELECT",
            "name": "botCheckMode",
            "displayName": "Bot Check Mode",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "block",
                "displayValue": "Block detected bots (403, no library)"
              },
              {
                "value": "mark",
                "displayValue": "Only mark - never block"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "block",
            "enablingConditions": [
              {
                "paramName": "botCheckEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "help": "What happens when the bot check reports isBot: true.<br /><br />Block (default) - the request is answered with 403 and no library is delivered. This is the intended protection. Block also answers 403 to every request for which no client IP can be determined (see Client IP Address); Only mark serves those.<br /><br />Only mark - the verdict is passed to the browser as aGTM.d.bot, but nothing is blocked.<br /><br />Why \"only mark\" exists: a blocked visitor is invisible - no library, no aGTM.d.bot, no way to tell a correctly blocked bot from a false positive. Run only mark first, count aGTM.d.bot.isBot === true in webGTM for a while, and switch to block once you trust the rate. Recommended whenever you enable the bot check on an existing site.<br /><br />What \"only mark\" does to your data: a bot that would have been blocked now runs through the whole pipeline - fingerprint, session record, cookie, sources POST, GTM. That is bot traffic in your session store and in GA4 for the duration of the measurement. On a site where the check was never effective anyway this changes nothing; on one that has been blocking, weigh it.<br /><br />The verdict carries the active mode as aGTM.d.bot.mode (only with Pass the verdict to the browser on). The aGTM Inspector lists it in its health check as a neutral note, not as a warning - so check the mode yourself after a measurement phase, a filter left on \"only mark\" is otherwise easy to miss.<br /><br />How to measure the mark phase: aGTM.d.bot is set while /aGTM.js executes, so the value is there for every visitor - but whatever carries it out to your analytics may not be. A webGTM variable is only read when a tag fires, tags need GTM, and GTM needs consent, so a consent-gated tag misses everyone who never answers the CMP (most non-human traffic) and the count becomes a false-positive detector for humans rather than a rate. A consent-free sender (a cookieless analytics call in the page, or a container with Consent Check = no) sees all of them. Independent of that, the Client writes a warn line for every bot it sees in mark mode - that log, or the filter service's own numbers, is complete either way."
          },
          {
            "type": "CHECKBOX",
            "name": "botCheckExpose",
            "checkboxText": "Pass the verdict to the browser (aGTM.d.bot)",
            "simpleValueType": true,
            "defaultValue": true,
            "enablingConditions": [
              {
                "paramName": "botCheckEnabled",
                "paramValue": true,
                "type": "EQUALS"
              }
            ],
            "help": "Forwards the bot-check verdict to the page as \u003ccode\u003eaGTM.d.bot\u003c/code\u003e (\u003ccode\u003eisBot\u003c/code\u003e, \u003ccode\u003escore\u003c/code\u003e, \u003ccode\u003eband\u003c/code\u003e, \u003ccode\u003eprimarySignal\u003c/code\u003e, \u003ccode\u003esignals[]\u003c/code\u003e), so webGTM can mark borderline traffic - e.g. a \u003ccode\u003etraffic_type\u003c/code\u003e dimension.\u003cbr /\u003e\u003cbr /\u003e\nRequired for the \u003cb\u003eonly mark\u003c/b\u003e mode to be of any use.\u003cbr /\u003e\u003cbr /\u003e\n\u003cb\u003eUncheck it\u003c/b\u003e if you want server-side filtering without publishing the classification: \u003ccode\u003eaGTM.d\u003c/code\u003e is readable by every script on the page, and the value is written before any consent decision. Each signal's \u003ccode\u003edetail\u003c/code\u003e object (ASN, ASN org, unique-IP and request counts) is never forwarded either way.\u003cbr /\u003e\u003cbr /\u003e\n\u003cb\u003eNote:\u003c/b\u003e the verdict is a classification of this visitor, written into a global object that every script on the page can read, before any consent decision is made."
          },
          {
            "type": "TEXT",
            "name": "asn_block",
            "displayName": "Block these ASNs (403, no library)",
            "simpleValueType": true,
            "lineCount": 3,
            "help": "Requests for <b>/aGTM.js</b> from these networks (Autonomous Systems) get a <b>403 and no library</b> - before the bot check, the session lookup and the Sources call. The consent POST route is not affected. Empty = off.<br /><br /><b>Format:</b> one entry per line, or separated by commas or semicolons; <code>AS150436</code>, <code>ASN150436</code> and <code>150436</code> are the same. Within an entry, words that are not an ASN are skipped, so <code>AS150436 (BytePlus)</code> works - but a number in such a comment counts as an ASN. An entry with no ASN at all is ignored and announced in the response header <code>x-agtm-asn-ignored</code> (count) and in the debug log.<br /><br /><b>Where the ASN comes from:</b> the request header <code>X-Geo-ASN</code> (fallback <code>x-geoip-asn</code>), which your gateway must set from the visitor's address and overwrite when a visitor sends it. Without the header nothing is blocked. Check that a visitor cannot choose that address: on the measured setup a forged <code>X-Forwarded-For</code> did not change <code>X-Geo-ASN</code> through the CDN on the shop's own host, but it did when the sGTM host was called directly - there a listed network can escape the block.<br /><br /><b>When to use it:</b> rotating cloud scraper pools that run a real browser without a bot string. The bot check does not stop them (an ASN reputation is a score, never <code>isBot</code>), and an IP filter at the gateway only sees the CDN. A whole ASN is coarse: list only networks with no real visitors. Cloud and CDN networks also carry VPN exits, privacy relays (e.g. iCloud Private Relay) and company gateways - real people, who then get no library and, if your CMP loads through GTM, no banner either.<br /><br />Independent of the bot check and its mode. A blocked request carries the response header <code>x-agtm-block: asn</code>, so your gateway log can count it; the Client logs it in debug mode only."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "ckSettings",
        "displayName": "⚠ No effect – do not use (see Consent Service under Session \u0026 User Data)",
        "groupStyle": "ZIPPY_OPEN_ON_PARAM",
        "subParams": [
          {
            "type": "PARAM_TABLE",
            "name": "ck_consent",
            "displayName": "Consent-based GTM URL Parameter Handling (no effect)",
            "paramTableColumns": [
              {
                "param": {
                  "type": "SELECT",
                  "name": "ck_consent_type",
                  "displayName": "Type",
                  "macrosInSelect": true,
                  "selectItems": [
                    {
                      "value": "ckPurposes",
                      "displayValue": "ckPurposes"
                    },
                    {
                      "value": "ckServices",
                      "displayValue": "ckServices"
                    },
                    {
                      "value": "ckVendors",
                      "displayValue": "ckVendors"
                    }
                  ],
                  "simpleValueType": true
                },
                "isUnique": true
              },
              {
                "param": {
                  "type": "TEXT",
                  "name": "ck_consent_value",
                  "displayName": "Value",
                  "simpleValueType": true,
                  "help": "Add one or more (comma-separated) values ..."
                },
                "isUnique": false
              }
            ],
            "newRowButtonText": "Add Consent Check",
            "help": "\u003cp\u003e⚠️ \u003cb\u003eThis feature has no effect - do not use it.\u003c/b\u003e The aGTM library does not read \u003ccode\u003eckPurposes\u003c/code\u003e/\u003ccode\u003eckServices\u003c/code\u003e/\u003ccode\u003eckVendors\u003c/code\u003e and never appends a \u003ccode\u003eck\u003c/code\u003e parameter to the gtm.js URL, so whatever you enter here is carried to the browser and ignored. \u003cb\u003eTo choose which consent allows the user ID cookie, use \"Consent Service\" (or Purpose/Vendor) under \"Session \u0026 User Data\".\u003c/b\u003e The field is kept only so existing configurations are not silently dropped on re-import.\u003c/p\u003e\n\u003cp\u003eOriginally intended: adds a \u003ccode\u003eck\u003c/code\u003e parameter to the GTM request URL (\u003ccode\u003egtm.js\u003c/code\u003e)    based on the user’s consent state. \u003c/p\u003e \u003cul\u003e   \u003cli\u003e\u003ccode\u003eck\u003d0\u003c/code\u003e → Feature inactive\u003c/li\u003e   \u003cli\u003e\u003ccode\u003eck\u003d1\u003c/code\u003e → Active, but no consent\u003c/li\u003e   \u003cli\u003e\u003ccode\u003eck\u003d2\u003c/code\u003e → Active, consent granted\u003c/li\u003e \u003c/ul\u003e \u003cp\u003e   Use this to pass consent information from your CMP to the client-side GTM (webGTM)    and the server-side GTM (sGTM). \u003c/p\u003e\n\u003cp\u003e⚠️ If multiple options are configured, all of them must be granted for the parameter value to switch to `2.\u003c/p\u003e"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "nonce",
        "displayName": "Nonce Value (for Content Security Policy)",
        "simpleValueType": true,
        "help": "Nonce for the scripts aGTM injects under a Content Security Policy - \u003cb\u003eonly for a fixed nonce\u003c/b\u003e. A nonce that changes per page view is in no header of the /aGTM.js request, so the Client cannot know it. For that case leave this empty and let the loader pass its nonce on (\u003ccode\u003es.nonce \u003d document.currentScript.nonce\u003c/code\u003e): aGTM then uses the nonce of the script that loaded it. A value here wins. See the Client README, section Nonce Value.",
        "defaultValue": ""
      },
      {
        "type": "CHECKBOX",
        "name": "debug",
        "checkboxText": "aGTM Debug Mode",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Writes the Client's debug log - in every environment, including the live container - and switches the library's debug mode on. In debug mode the library ignores the aGTMoptout objection, except for visitors whose objection the Client can see (an aGTMoptout cookie on the registrable domain of this host, or ?aGTMoptout in the page URL): those never get debug. Do not tick it on a live site."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMsession",
    "displayName": "Session \u0026 User Data",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "tenant_id",
        "displayName": "Tenant ID",
        "simpleValueType": true,
        "defaultValue": "",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "help": "Your tenant ID at the Session and Sources API (e.g. cl_example); required. It is part of every API path (/tp/session/{tenant}/...) and of every user ID this Client creates (F.* fingerprint and C.* cookie ID). Changing it later moves all visitors to a different set of session records."
      },
      {
        "type": "TEXT",
        "name": "session_api_url",
        "displayName": "Session API URL",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Base URL of the Session API WITHOUT tenant and user suffix, e.g. https://api.example.com/tp/session - the Client appends /{tenant}/{uid}. Empty = no Session API: no session ID, counters or stored consent reach the page and there is no server-side auto-denial; the user ID cookie is then minted by the Client itself when the consent requirement is granted."
      },
      {
        "type": "CHECKBOX",
        "name": "consent_store_enabled",
        "checkboxText": "Enable Consent Store route",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "If checked (default), aGTM POSTs every consent change to the fixed path /aGTMconsent next to /aGTM.js (the browser builds the URL from the script's own address, so a reverse-proxy prefix is kept). This route is where the user ID cookie is created and where the consent is stored in the Session API record. Unchecking it switches all of that off: no consent POSTs, no new user ID cookie for any visitor, no stored consent handed back on the next page view and no server-side auto-denial — the CMP decides on every page. An existing C.* cookie is still used as the ID; under Cookie Mode Always it is refreshed, under Consent Required it runs out. Leave it on unless you deliberately run without a user ID cookie."
      },
      {
        "type": "CHECKBOX",
        "name": "consent_store_enc",
        "checkboxText": "Obfuscate Consent Store POST payload (NOT encryption — currently unusable)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "LEAVE THIS OFF. Server-side decryption is NOT implemented: when aGTM sends an obfuscated body, the <code>/aGTMconsent</code> handler answers <code>501 Not Implemented</code> and stores nothing — you lose the entire server-side consent persistence, and the only trace is a warning in the container log. Also note that the obfuscation is Base64 + Caesar shift (trivially reversible), not encryption. Keep this unchecked until full-stack encryption support ships."
      },
      {
        "type": "TEXT",
        "name": "session_salt",
        "displayName": "Session Salt (number, used for obfuscation)",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Numeric salt used by aGTM to obfuscate the consent-store POST payload (when Obfuscate Consent Store POST payload is on — which is currently unusable, see above) and as a fallback for the Transport Salt below. Obfuscation is Base64 + Caesar shift, not encryption: it is trivially reversible and is no protection measure you can claim in a record of processing activities."
      },
      {
        "type": "SELECT",
        "name": "cookie_mode",
        "displayName": "Cookie Mode",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "always",
            "displayValue": "Always"
          },
          {
            "value": "never",
            "displayValue": "Never"
          },
          {
            "value": "consent",
            "displayValue": "Consent Required"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "always",
        "help": "When to set the server-side user ID cookie. The value is always a minted C.* id, never the server-side fingerprint — that one is derived from IP, user agent, language and ASN/geo, so visitors behind the same NAT running the same browser share it.<br /><br />Which consent creates the id is set in Consent Service / Purpose / Vendor below — not in the Consent Check Conditions table, which only decides whether GTM loads.<br /><br />Always — the cookie is written on every request once a C.* id exists. It does not create one beforehand: the id is minted at the moment the visitor grants the consent requirement below (via /promote with a Session API, locally without one). With no requirement filled in, no id is minted unless you tick Create the user ID cookie without a consent requirement. A visitor who never answers the CMP therefore carries no cookie in this mode either. Once minted, the cookie is kept and refreshed even if the visitor later withdraws consent — choose Consent Required if a withdrawal should stop or delete it.<br /><br />Never — the Client writes no user ID cookie. Its only Set-Cookie is a deletion: when a visitor has objected (aGTMoptout cookie or ?aGTMoptout in the page URL), a user ID cookie the request still carries, e.g. from an earlier mode, is removed.<br /><br />Consent Required — written or refreshed only when the consent on record grants the requirement below. Without a record (or during a Session API outage) an existing cookie is kept but not refreshed; the next consent POST with a grant refreshes it. Exception: with no requirement filled in, an existing cookie is still refreshed as before.<br /><br />The requirement below is also handed to the library: the gtm.js request to your own GTM URL then carries uidc=1 (granted) or uidc=0, so the GTM Client can apply the same rule."
      },
      {
        "type": "TEXT",
        "name": "consent_service",
        "displayName": "Consent Service",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "cookie_mode",
            "paramValue": "never",
            "type": "NOT_EQUALS"
          }
        ],
        "help": "Part of the user ID cookie's consent requirement (this field, Consent Purpose and Consent Vendor). It is separate from the Consent Check Conditions table, which only decides whether GTM loads. Enter exactly one service name as your CMP reports it in aGTM.d.consent.services - case-sensitive, no list, no surrounding spaces - e.g. the analytics service of your CMP. If more than one of the three fields is filled, granting any one of them is enough (OR). The cookie id is created - and under Cookie Mode Consent Required refreshed - only while this requirement is granted. Fill in at least one of Service, Purpose or Vendor: with all three empty no user ID cookie is created at all, unless you tick the checkbox below. Most CMPs still report their essential services after \"deny all\", so do not enter an essential service here."
      },
      {
        "type": "TEXT",
        "name": "consent_purpose",
        "displayName": "Consent Purpose",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "cookie_mode",
            "paramValue": "never",
            "type": "NOT_EQUALS"
          }
        ],
        "help": "Part of the user ID cookie's consent requirement (see Consent Service). Exactly one purpose name as your CMP reports it in aGTM.d.consent.purposes - case-sensitive, no list, no surrounding spaces. Any one filled field of Service, Purpose and Vendor that is granted is enough (OR). Not related to the Consent Check Conditions table, which only decides whether GTM loads."
      },
      {
        "type": "TEXT",
        "name": "consent_vendor",
        "displayName": "Consent Vendor",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "cookie_mode",
            "paramValue": "never",
            "type": "NOT_EQUALS"
          }
        ],
        "help": "Part of the user ID cookie's consent requirement (see Consent Service). Exactly one vendor name as your CMP reports it in aGTM.d.consent.vendors - case-sensitive, no list, no surrounding spaces. Any one filled field of Service, Purpose and Vendor that is granted is enough (OR). Not related to the Consent Check Conditions table, which only decides whether GTM loads."
      },
      {
        "type": "CHECKBOX",
        "name": "cookie_without_condition",
        "checkboxText": "Create the user ID cookie without a consent requirement",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "cookie_mode",
            "paramValue": "never",
            "type": "NOT_EQUALS"
          }
        ],
        "help": "Only for a deliberate decision. When Consent Service, Purpose and Vendor are all empty, the user ID cookie is normally <b>not</b> created (since v1.5): the Client cannot tell a rejection from an approval without a requirement, because most CMPs still report the essential services after \"deny all\". Tick this if you want the cookie on <i>any</i> consent answer anyway — e.g. because your legal basis for it is not consent. It has no effect while one of the three fields resolves to a non-empty value. When an empty requirement blocks a cookie, the consent POST answers with the header <code>x-agtm-uid-cookie: no-consent-requirement</code> (browser network tab)."
      },
      {
        "type": "CHECKBOX",
        "name": "cookie_delete",
        "checkboxText": "Delete Cookie if Consent is denied",
        "simpleValueType": true,
        "help": "Delete the user ID cookie when Cookie Mode is \u003ccode\u003eConsent Required\u003c/code\u003e and the visitor withdrew the required consent. The consent POST deletes it when the withdrawal arrives. The next \u003ccode\u003e/aGTM.js\u003c/code\u003e request also deletes it when the Session API has the withdrawal on record \u2014 for the cases the POST cannot cover, e.g. this checkbox switched on later, or a changed consent requirement. On that path only such evidence deletes: no record, a Session API outage or the Client\u2019s own auto-denial leave the cookie alone. \u003cb\u003eChanging the consent requirement\u003c/b\u003e therefore deletes the cookies of everyone whose recorded consent does not meet the new one \u2014 logged as a warning. With a withdrawal on record the cookie is no longer refreshed, even with this checkbox off \u2014 that case is not logged, so a requirement change with the checkbox off lets these cookies run out silently.\u003cbr /\u003e\u003cbr /\u003e\n\u003cb\u003eNot governed by this checkbox:\u003c/b\u003e a leftover fingerprint-shaped (\u003ccode\u003eF.*\u003c/code\u003e) cookie written by an aGTM version before this one is always cleared, in every cookie mode except \u003cb\u003eNever\u003c/b\u003e. That is a correction of the Client’s own past defect rather than a consent decision — such a value must not sit in a browser at all. It is kept only when the Session API did not answer (an outage is not evidence that no consent exists) or when a promote for it is still worth retrying.",
        "enablingConditions": [
          {
            "paramName": "cookie_mode",
            "paramValue": "consent",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "cookie_name",
        "displayName": "Cookie Name",
        "simpleValueType": true,
        "defaultValue": "_tpf",
        "help": "Name of the server-side user ID cookie.<br/><br/><b>The default is <code>_tpf</code> since v1.5.</b> It was briefly <code>_TPU</code> during the v1.5 development — a value that was never chosen as a name (it was the example in the field help of the older <i>user_id</i> template, and the refactor promoted it to a default). Every real installation had this field set to <code>_tpf</code> by hand, so the default now matches what actually runs.<br/><br/>A cookie already written under <code>_TPU</code> is still <i>read</i>, carried over to the current name and then retired — nobody loses their id or their recorded consent. Set this field explicitly if you want a different name; an explicit value always wins over the default."
      },
      {
        "type": "TEXT",
        "name": "cookie_lifetime",
        "displayName": "Cookie Lifetime (days)",
        "simpleValueType": true,
        "defaultValue": "365",
        "help": "Lifetime of the user ID cookie in days (default 365). Every write renews it, so it runs out that many days after the last refresh - see Cookie Mode for when a refresh happens. 0 or a negative value gives a session cookie that ends with the browser session."
      },
      {
        "type": "TEXT",
        "name": "cookie_domain",
        "displayName": "Cookie Domain",
        "simpleValueType": true,
        "defaultValue": "auto",
        "help": "Domain attribute of the user ID cookie. auto (default) uses the registrable domain of the public host named in the request (Forwarded host=, then X-Forwarded-Host, then Host) - e.g. example.com for sgtm.example.com, so the cookie also reaches www.example.com. Behind a reverse proxy that rewrites Host, send X-Forwarded-Host with the site's host or set the domain explicitly; otherwise the browser drops the cookie silently. An explicit value (e.g. example.com; a leading dot is optional) must be a parent domain of the sGTM host - normally the site's registrable domain. The same value decides which pages may read this Client's responses - see Additional CORS Origins."
      },
      {
        "type": "TEXT",
        "name": "cors_origins",
        "displayName": "Additional CORS Origins (required if this sGTM runs on another domain than your website)",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "<strong>Fill this in if your website is NOT on the same domain as this sGTM host</strong> (e.g. sGTM on a hosting platform's default host, site on www.shop.example) - otherwise its visitors get no user id and no stored consent, and the browser console shows an [aGTM] warning. Comma-separated exact hosts (e.g. shop.example.net; no wildcards, Punycode for internationalised names) whose pages may read this Client's responses with cookies. Not needed for the Cookie Domain and its subdomains, nor - with Cookie Domain 'auto' - for https pages sharing the registrable domain of this sGTM host (rp.example.com covers www.example.com). Cross-site pages missing here get no CORS header and their consent POSTs are refused. A page with Referrer-Policy no-referrer or same-origin must load aGTM.js with crossorigin=use-credentials. On a hosting platform's shared domain, other customers of the platform still count as same-site - use a custom domain of your own."
      },
      {
        "type": "TEXT",
        "name": "fip_limiter",
        "displayName": "User ID Separator",
        "simpleValueType": true,
        "defaultValue": "$",
        "help": "Separator between the parts of the fingerprint ID (F-ID), e.g. $ or . (default $). Must match the setting in your serverside_fingerprint variable. Since aGTM 1.5.1 the cookie ID (C-ID) is always written with dots (C.1.tenant.random.timestamp), whatever this field says; older spellings (C$1$..., C.1$...) are still read and migrated.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "fingerprint_allowed",
        "checkboxText": "Allow server-side fingerprint as fallback user ID",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Use server-side fingerprint as fallback when cookie is not set. Public bodies or a strict reading of the ePrivacy rules: switch this off — the fingerprint is derived from IP and browser signals before any consent. Cost: the user-ID cookie is only minted from a fingerprint ID, so without it no visitor gets a user-ID cookie, session preset or stored consent, even after consenting."
      },
      {
        "type": "TEXT",
        "name": "debug_suffix",
        "displayName": "Debug Suffix",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Appended as _&lt;suffix&gt; to the server-side fingerprint ID (F.*) - only there, never to a cookie ID. Every visitor without a cookie then gets a different Session API key, i.e. a fresh session separate from the records without the suffix. For tests on a staging container; leave it empty in production."
      },
      {
        "type": "CHECKBOX",
        "name": "auto_deny_load_gtm",
        "checkboxText": "Load GTM even under server-side auto-denial",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "When this Client encounters a returning visitor with no recorded consent in the Session API, it constructs a server-side auto-denial consent block. If checked (default), the embedded gtmConsent flag is set to true so GTM still loads (tags that require a CMP consent do not fire; tags without a consent condition do). A visitor without a user-id cookie gets the auto-denial only when nothing is on file. It is built only where the library can later replace it with the CMP's own answer: Enable Consent Store route on, consent_store_enc off and useListener off. Otherwise there is no auto-denial and the CMP decides; with the store off or consent_store_enc on, a decision stored earlier is not preset either.<br/><br/><b>This switch only bites when the Consent Check Conditions table above is filled.</b> With an empty table the library now refuses to load GTM anyway (fail-closed since v1.5), so the checkbox makes no difference there — it decides between loading and not loading only once a real condition exists. Up to v1.4 the same emptiness had the opposite effect: GTM loaded regardless of this checkbox.<br/><br/>Note that unchecking means GTM does not load <i>at all</i> for that population, so no diagnostic or consent-free tags run either. If your goal is to load GTM but fire no consent-requiring tags, leave this checked and gate the tags inside the container instead.<br/><br/>One more combination worth knowing: with an empty table AND the <i>Load GTM without any consent gate</i> opt-out ticked, this checkbox has no effect in either position — the granted result is decided before the auto-denial fallback is consulted."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMsources",
    "displayName": "Sources API",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "sources_enabled",
        "checkboxText": "Enable Sources API call",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If checked, this Client sends a POST to the Sources API after the Session step on every aGTM.js request, carrying user_id + page_location + referrer + timestamp. The Sources API stores the data and returns the resolved source (e.g. it_webgains), which is captured into cfg.session.source so webGTM can read it via a JS variable pointing at aGTM.d.session.source. The aGTM.js response waits for this call (timeout 1500 ms): while the Sources API is slow or down, every /aGTM.js response - and with it GTM - is delayed by up to 1.5 seconds. The Tenant ID configured above is used. Page URL and referrer come from the integration code's ?c= base64 payload; without it, or without a known user ID, the call is skipped."
      },
      {
        "type": "TEXT",
        "name": "sources_api_url",
        "displayName": "Sources API URL",
        "simpleValueType": true,
        "defaultValue": "",
        "enablingConditions": [
          {
            "paramName": "sources_enabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "Base URL of the Sources API up to and including the path prefix WITHOUT the tenant and WITHOUT any query string. The tenant is appended at runtime (and the attribution query, if enabled). Example: <code>https://your-sources-host.example.com/tp/sources</code> &rarr; POST goes to <code>.../tp/sources/{tenant}</code>. Do NOT put the tenant or <code>?attribution=true</code> here — that produces a malformed URL (e.g. <code>.../tp/sources/acme/?attribution=true/acme</code>)."
      },
      {
        "type": "CHECKBOX",
        "name": "sources_attribution",
        "checkboxText": "Request attribution in Sources response",
        "simpleValueType": true,
        "defaultValue": false,
        "enablingConditions": [
          {
            "paramName": "sources_enabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "If checked, the Sources POST appends <code>?attribution=true&method=&lt;selected&gt;</code> so api4sources returns an <code>attribution</code> object in the same response (no extra round-trip). It is wrapped by method into <code>cfg.session.attribution</code>; the aGTM library merges it per-method with the current page URL (HYBRID strategy — URL wins for browser-derivable fields like utm/click-IDs, API for cross-session memory like <code>afs</code>/<code>lcs</code>/<code>fss</code>). webGTM reads e.g. <code>aGTM.d.attribution.last_touch.sou</code>. Note: the inline attribution reflects the state BEFORE this request (ClickHouse Materialized-View lag) — the HYBRID merge compensates with the fresh URL."
      },
      {
        "type": "SELECT",
        "name": "sources_method",
        "displayName": "Attribution method",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "last_touch",
            "displayValue": "last_touch"
          },
          {
            "value": "first_touch",
            "displayValue": "first_touch"
          },
          {
            "value": "last_click",
            "displayValue": "last_click"
          },
          {
            "value": "first_click",
            "displayValue": "first_click"
          },
          {
            "value": "last_non_direct_click",
            "displayValue": "last_non_direct_click"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "last_touch",
        "enablingConditions": [
          {
            "paramName": "sources_attribution",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "Attribution method requested from api4sources (POST is single-method). The result lands under this key: <code>aGTM.d.attribution.&lt;method&gt;</code>. Use <code>last_non_direct_click</code> for source reporting like the session source in GA4's Traffic acquisition report (last non-direct click; GA4's key-event attribution is data-driven by default); <code>last_touch</code> for plain last-source analytics."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMpost",
    "displayName": "POST Transport",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "transport_url",
        "displayName": "Transport URL",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "Default target URL for events sent by HTTP POST. Filling it in sends nothing by itself: only events that carry the _post property in aGTM.f.fire() are posted — to this URL, unless the event names its own (_post.url). Like dataLayer events they wait for consent unless they carry _noConsent. Empty means no default URL; events with their own _post.url are still sent."
      },
      {
        "type": "CHECKBOX",
        "name": "transport_enc",
        "checkboxText": "Obfuscate POST payload (NOT encryption)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If checked, POST payloads are obfuscated using the Transport Salt below."
      },
      {
        "type": "TEXT",
        "name": "transport_salt",
        "displayName": "Transport Salt (number, used for obfuscation)",
        "simpleValueType": true,
        "defaultValue": "",
        "help": "A numeric salt for the obfuscation of POST payloads. Only used when Obfuscate POST payload is checked. If not set, the Session Salt is used as fallback. The transformation is Base64 + Caesar shift (aGTM.f.enc) — obfuscation, not encryption: it is trivially reversible and carries no key material, so do not list it as an encryption measure in a record of processing activities."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMpreInit",
    "displayName": "Pre-aGTM Init Script",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "pre_init_enabled",
        "checkboxText": "Enable Pre-aGTM Init Script",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "If checked, the JavaScript below is prepended to the /aGTM.js response. Use for CMP loaders or other code that must run before aGTM initializes. Uncheck to disable without deleting the code.<br><br><b>Prefer the noConsent-container pattern when possible.</b> Configure a separate Web GTM container with \"Consent Check: No\" in the GTM Container Setup above and put your CMP loader there as a Custom HTML tag fired on All Pages — that path has no shared blast radius with aGTM. This script field is the fallback for cases where a separate container is not viable. See <a href=\"https://github.com/Andiministrator/aGTM/blob/main/sgtmClient/README.md#cmp-loader-pattern\">CMP Loader Pattern documentation</a>."
      },
      {
        "type": "TEXT",
        "name": "pre_init_code",
        "displayName": "JavaScript Code",
        "simpleValueType": true,
        "defaultValue": "",
        "lineCount": 12,
        "enablingConditions": [
          {
            "paramName": "pre_init_enabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "Inserted verbatim at the very top of the /aGTM.js response, before the aGTM library is parsed. The Client wraps your code in an IIFE inside try/catch — runtime errors are logged to the browser console as <code>[aGTM preInit]</code> and do not break aGTM. <b>Syntax errors are NOT caught</b> — a typo (e.g. unterminated string, unbalanced bracket) aborts parsing of the entire /aGTM.js response and breaks the consent flow for all visitors. Write/test the code in a syntax checker before pasting. ES5 syntax is recommended for maximum browser compatibility but not enforced (the wrapper IIFE itself is ES5)."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aGTMinfo",
    "displayName": "aGTM Info and Implementation Code",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "LABEL",
        "name": "space1",
        "displayName": "\u0026nbsp;"
      },
      {
        "type": "LABEL",
        "name": "aGTM Version",
        "displayName": "\u003cb\u003eaGTM Version:\u003c/b\u003e v1.5"
      },
      {
        "type": "LABEL",
        "name": "implementation_code",
        "displayName": "<b>aGTM Implementation Code:</b><br /><br />\n\n&lt;script&gt;<br />\n(function(){<br />\n&nbsp;&nbsp;var src='https://[HOSTNAME]/[PATH]/aGTM.js?id=[GTM-ID]';<br />\n&nbsp;&nbsp;var l='locat',d='docu',s=document.createElement('script'),f='refer';<br />\n&nbsp;&nbsp;s.async=true;s.src=src+'&amp;c='+btoa(JSON.stringify({u:window[l+'ion'].href,r:window[d+'men'+'t'][f+'rer']}));<br />\n&nbsp;&nbsp;document.head.appendChild(s);<br />\n})();<br />\n&lt;/script&gt;<br /><br />\n\nPlaceholder:<br /><br />\n<ul>\n  <li>[HOSTNAME]: The Hostname of the sGTM server.<br /><br /></li>\n  <li><i>[PATH] (optional):</i> The path on your sGTM server.<br /><br /></li>\n  <li><i>[GTM-ID]:</i> The ID of the webGTM Container, sent as ?id=. Required when &quot;Fire only GTM container matching the ID in URL&quot; is checked; otherwise optional - but keep &quot;?id=&quot; in the URL even if empty, because the code appends &quot;&amp;c=...&quot; to it.<br /><br /></li>\n</ul>"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

// ssGTM Doku: https://developers.google.com/tag-platform/tag-manager/server-side/api?hl=de
// aGTM Doku: https://github.com/Andiministrator/aGTM
const aGTMversion = "1.6-pre";

// Fixed path the browser POSTs consent diffs to. The path is hard-coded so
// integrators don't have to assemble a URL — the sGTM Client builds the full
// URL from its own host. Keep in sync with the docs: a path collision with
// another claimed route on the same sGTM host would require patching this
// constant.
const CONSENT_STORE_PATH = '/aGTMconsent';

// Load Libraries
const claimRequest = require('claimRequest');
const setResponseStatus = require('setResponseStatus');
const setResponseHeader = require('setResponseHeader');
const setResponseBody = require('setResponseBody');
const returnResponse = require('returnResponse');
const getRequestPath = require('getRequestPath');
const getRequestMethod = require('getRequestMethod');
const getRequestQueryParameters = require('getRequestQueryParameters');
const getRequestBody = require('getRequestBody');
const sendHttpGet = require('sendHttpGet');
const sendHttpRequest = require('sendHttpRequest');
const getRequestHeader = require('getRequestHeader');
const getRemoteAddress = require('getRemoteAddress');
const getCookieValues = require('getCookieValues');
const setCookie = require('setCookie');
const fromBase64 = require('fromBase64');
const toBase64 = require('toBase64');
const sha256Sync = require('sha256Sync');
const JSON = require('JSON');
const Object = require('Object');
const encodeUriComponent = require('encodeUriComponent');
const decodeUriComponent = require('decodeUriComponent');
const logToConsole = require('logToConsole');
const makeInteger = require('makeInteger');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const generateRandom = require('generateRandom');
const getTimestampMillis = require('getTimestampMillis');
const Math = require('Math');
const computeEffectiveTldPlusOne = require('computeEffectiveTldPlusOne');

// One ASN as a bare digit string: "AS150436", "asn150436", "AS-150436",
// "0150436" and "150436" name the same network - the gateway header and a
// hand-typed list need not agree on the spelling. Anything else becomes ''
// and never matches, and so does 0 (reserved, RFC 7607), in case a gateway
// sends it for an address it cannot resolve. Declared before CFG.
const normAsn = function(v) {
  let s = makeString(v || '').split(' ').join('').split('\t').join('').split('\r').join('').split('\u00a0').join('').toLowerCase();
  if (s.indexOf('asn') === 0) s = s.substring(3);
  else if (s.indexOf('as') === 0) s = s.substring(2);
  if (s.charAt(0) === '-' || s.charAt(0) === ':') s = s.substring(1);
  for (let i = 0; i < s.length; i++) {
    if ('0123456789'.indexOf(s.charAt(i)) < 0) return '';
  }
  while (s.charAt(0) === '0') s = s.substring(1);
  return s;
};

// The ASN block list field. Entries are separated by newlines, commas or
// semicolons; within an entry every whitespace-separated token that is an
// ASN counts and the rest (an org name, a comment) is skipped, so a list
// copied from a report - "AS150436 (BytePlus)", "AS150436 AS396986" - works
// as written. An entry without any ASN lands in `ignored` and is announced
// (header + debug log): a typo must not switch the block off unnoticed.
const parseAsnList = function(v) {
  const out = {asns: [], ignored: []};
  makeString(v || '').split('\r').join('').split('\n').join(',').split(';').join(',').split(',').forEach(function(entry) {
    const toks = entry.split('\t').join(' ').split('\u00a0').join(' ').split(' ').filter(function(t) { return !!t; });
    if (toks.length === 0) return;
    let found = false;
    toks.forEach(function(t) { const a = normAsn(t); if (a) { found = true; if (out.asns.indexOf(a) < 0) out.asns.push(a); } });
    if (!found) out.ignored.push(toks.join(' '));
  });
  return out;
};
const asnList = parseAsnList(data.asn_block);

// Template config
const CFG = {
  debug: data.debug === true,
  tenantID: data.tenant_id || '',
  sessionApiUrl: data.session_api_url || '',
  // Consent-store route is enabled by default; integrator can disable via the
  // template UI. The route path is fixed (CONSENT_STORE_PATH); the browser-
  // facing URL is assembled from the request host.
  consentStoreEnabled: data.consent_store_enabled !== false,
  cookieMode: data.cookie_mode || 'always',
  consentService: data.consent_service || '',
  consentPurpose: data.consent_purpose || '',
  consentVendor: data.consent_vendor || '',
  // Deliberate opt-out of the F-165 gate: create the user-ID cookie on ANY
  // consent signal although no service/purpose/vendor is required. Only the
  // literal boolean true switches it on.
  cookieNoCondition: data.cookie_without_condition === true,
  cookieName: data.cookie_name || '_tpf',
  cookieLifetimeDays: makeNumber(data.cookie_lifetime || 365),
  cookieDomain: data.cookie_domain || 'auto',
  // F-160/F-189: further hosts whose pages may read this Client's responses with
  // credentials, on top of the cookie domain and its subdomains. Comma-separated;
  // a scheme or path written along is ignored, so "https://shop.example.net/"
  // means shop.example.net. Spaces are dropped by split/join rather than trim():
  // see trimCond below for why this file does not rely on String.prototype.trim.
  corsOrigins: makeString(data.cors_origins || '').split('\n').join(',').split(',').map(function(h) { const x = h.split(' ').join('').split('\u00a0').join('').split('\t').join('').split('\r').join('').toLowerCase(); const i = x.indexOf('://'); return (i >= 0 ? x.substring(i + 3) : x).split('/')[0].split(':')[0]; }).filter(function(h) { return !!h; }),
  fingerprintAllowed: data.fingerprint_allowed !== false,
  sgtmHost: data.sgtm_host || '',
  debugSuffix: data.debug_suffix || '',
  fipLimiter: data.fip_limiter || '$',
  // Server-side auto-denial: when a returning visitor has no recorded consent,
  // the Client constructs a denial-consent block. autoDenyLoadGtm controls
  // whether GTM is allowed to load under that denial. Default true.
  autoDenyLoadGtm: data.auto_deny_load_gtm !== false,
  // Bot check: what to do with a positive verdict, and whether to tell the page
  // about it at all. Normalized against an unset/garbage SELECT (F-29 lesson) —
  // only the literal 'mark' switches off blocking, everything else blocks, so a
  // misconfigured field can never silently disable the filter.
  botCheckMode: data.botCheckMode === 'mark' ? 'mark' : 'block',
  botCheckExpose: data.botCheckExpose !== false,
  // ASN block list: networks whose /aGTM.js requests are answered with 403
  // before the bot check, the session lookup and the library. Entries are
  // separated by newline, comma or semicolon (see parseAsnList); empty = off. Independent of the bot check and its
  // mode: the list is an explicit decision, not a verdict to be measured.
  asnBlock: asnList.asns,
  // Sources API: POST after the session step on every aGTM.js request. Tenant
  // is reused from tenantID. Disabled by default. Race-free: the session is
  // already committed in Redis when this fires, so api4sources' user_id ->
  // session_id lookup hits. Sequential before buildAndSend — every non-meta
  // field of the response is captured into sessionData (e.g. `source`, the
  // affiliate cookie value by last-cookie-win) so it flows through cfg.session
  // into aGTM.d.session.* (readable in webGTM via a JS variable). With
  // sourcesAttribution on, the POST also requests ?attribution=true&method=...
  // and the returned attribution object is wrapped by method into
  // sessionData.attribution, feeding the library's resolveAttribution HYBRID
  // merge (aGTM.d.attribution[method]). Adds one internal round-trip to /aGTM.js.
  sourcesEnabled: data.sources_enabled === true,
  sourcesApiUrl: data.sources_api_url || '',
  sourcesAttribution: data.sources_attribution === true,
  // sources_method validated against the 5 api4sources methods; a stale or
  // overridden config value falls back to last_touch, otherwise attribution
  // would be requested/wrapped under an invalid method key (F-01).
  sourcesMethod: {last_touch: 1, first_touch: 1, last_click: 1, first_click: 1, last_non_direct_click: 1}[data.sources_method] === 1 ? data.sources_method : 'last_touch',
  // Pre-aGTM Init Code: arbitrary JS prepended verbatim to the /aGTM.js
  // response. Use case: CMP loaders that must define globals before aGTM
  // starts. Must be ES5; no try/catch wrap (silent errors hide bugs).
  preInitEnabled: data.pre_init_enabled === true,
  preInitCode: data.pre_init_code || ''
};

// ── Helper: check comma-delimited consent string ───────────────────────────
const inConsentStr = function(str, val) {
  return !!(val && str && str.indexOf(',' + val + ',') >= 0);
};
// No consent requirement configured at all (F-165). This used to mean "every
// consent signal grants the cookie" — including the essential-only answer most
// CMPs report after "deny all" (measured on CCM19: six "technically necessary"
// services), so a tenant who left the fields empty minted a one-year user-ID
// cookie after a REJECTION. An empty requirement is a blank, not a decision:
// it now grants nothing unless `cookie_without_condition` says otherwise.
const consentConditionMissing = !CFG.consentService && !CFG.consentPurpose && !CFG.consentVendor;
const hasRequiredConsent = function(services, purposes, vendors) {
  if (consentConditionMissing) return CFG.cookieNoCondition;
  return inConsentStr(services, CFG.consentService) ||
         inConsentStr(purposes, CFG.consentPurpose) ||
         inConsentStr(vendors, CFG.consentVendor);
};

// ── F→C user-ID promotion helpers ────────────────────────────────────────────
// Declared up-front because the /aGTMconsent POST handler below references
// them from a DIRECTLY EXECUTED top-level statement, and GTM's sandboxed-JS
// parser rejects that at parse time with "Illegal variable reference before
// declaration" (observed on import, commit d76d073).
//
// Precision matters here, because the two cases fail differently: a forward
// reference from inside a FUNCTION BODY imports fine — it only blows up at
// runtime, when the temporal dead zone is hit on the paths that actually reach
// it. That is what F-130 was: the container imported and ran for a live
// customer for weeks while /aGTM.js was dead for every configuration without a
// Session API. Parse-time rejection is the loud failure; the runtime one is the
// expensive one. Both are avoided by the same rule: helper before caller.

// Generate a stable cookie-based user ID. Format:
//   `C.1.{tenant}.{rand12}.{ms}`, e.g. `C.1.cl_example.987654321012.1714900000000`
//
// The literal `C.` prefix is mandated by the api4sgtm /promote endpoint
// (`new_user_id` must start with `"C."` — see
// internal/api/api4sgtm/team-spec.md §"Promote / Migrate session").
// Since 1.5.1 the C-ID is ALWAYS written with dots, whatever `fip_limiter`
// says (F-379). Up to 1.5 it used `fipLimiter` after the version digit
// (`C.1$t$…` with the default `$`), and user_id v1.1 / aGTM <= 1.4 wrote
// `C$1$t$…`. One spelling for every tenant means the Library's
// aGTM.d.session.uid, the cookie and the user_id variable in the hit can no
// longer disagree. `fip_limiter` now only shapes the F-ID. The older
// spellings are still read: normalizeCookieUid below turns them into this
// form, and the next cookie write migrates the browser. The session APIs map
// every `$` to `.` on arrival, so old and new spelling name the same record.
const generateCookieUid = function() {
  const rand = generateRandom(123456789012, 999999999999);
  const tsm = getTimestampMillis();
  return 'C.1.' + CFG.tenantID + '.' + makeString(rand) + '.' + makeString(tsm);
};

// Detect F.* fingerprint UID. Returns true when `uid` starts with the
// fingerprint prefix `F{lim}1{lim}` (e.g. `F$1$`). Gates F→C promote so
// only fingerprint users get promoted; cookie-based UIDs are already in
// their final form.
// The bare `F` is checked in addition to the full prefix on purpose: the
// prefix is built from `fipLimiter`, which the tenant may change at any time
// (the field offers it: "e.g. $ or ."). After such a change every previously
// written `F$1$…` value would stop being recognised — and the cookie guard
// below would happily refresh it for another year, i.e. the exact bug this
// guard exists to prevent. Broadening is fail-safe in both uses: a stray
// `F…` value at most triggers a promote attempt that 404s and falls back.
const fingerprintPrefix = 'F' + CFG.fipLimiter + '1' + CFG.fipLimiter;
const isFingerprintUid = function(uid) {
  return !!(uid && typeof uid === 'string' && (uid.indexOf(fingerprintPrefix) === 0 || uid.charAt(0) === 'F'));
};

// Older cookie-ID spellings, read and turned into the dot form (F-379):
// `C$1$t$<rand>.<ts>` (user_id v1.1 / aGTM <= 1.4) and `C.1$t$<rand>.<ts>`
// (aGTM 1.5 with fip_limiter `$`). Without this a `C$1$…` cookie failed the
// isCookieUid whitelist below: it was still used as the session uid but never
// refreshed, so it quietly ran out and the returning visitor fell back to the
// fingerprint. Only C IDs with the version digit 1 are touched, F IDs never.
// Same rule as user_id v2.0, so the cookie and the hit carry one spelling.
const normalizeCookieUid = function(v) {
  if (typeof v !== 'string' || v.charAt(0) !== 'C' || v.charAt(2) !== '1') return v;
  if (v.charAt(1) !== '.' && v.charAt(1) !== '$') return v;
  return v.split('$').join('.');
};

// The cookie guard is a WHITELIST, not the negation of the check above. Only a
// minted cookie UID may be written, and `C.` is hard-coded by the api4sgtm
// contract (see generateCookieUid) — so unlike a fingerprint blacklist this
// cannot be widened by a config change, and an unexpected value fails toward
// "do not write" instead of toward "write it".
const isCookieUid = function(uid) {
  return !!(uid && typeof uid === 'string' && uid.indexOf('C.') === 0);
};

// Cookie names this Client used before the default became '_tpf'. Kept because
// a rename that only changes the default silently orphans every cookie already
// in a browser: the visitor looks brand new, loses their stable C.* id and gets
// asked by the CMP again, and — worse — an F.* value written by the bug F-153
// fixed would sit there untouched for its full lifetime, since the cleanup
// below searches under CFG.cookieName only.
//
// '_TPU' was the default from the v1.5 Session refactor until it was corrected.
// It was never a chosen name: it comes from the older, separate "user_id"
// server template (tmp/user_id v1.3.tpl), where it was the EXAMPLE in the field
// help — that field had no defaultValue at all ("If this field is left empty,
// no cookie will be created"). The refactor turned that example into a default,
// and nobody noticed because every real installation had cookie_name set to
// '_tpf' by hand. That is why '_tpf' is the default now: it is what actually
// runs, and a default that matches reality is worth more than one that reads
// well. Measured, not assumed — no customer site carries a '_TPU' cookie.
//
// Read only, never written. An entry equal to the configured name is skipped,
// so this stays correct whatever cookie_name is set to.
const LEGACY_COOKIE_NAMES = ['_TPU'];

// Reads the user-id cookie, falling back to the legacy names. Returns the value
// plus the name it came from ('' when it came from the configured one), because
// the caller has to delete that legacy cookie once the value has been carried
// over. Declared here, up-front, for the same reason as isFingerprintUid: the
// /aGTMconsent POST handler is a directly executed top-level statement and
// GTM's sandboxed-JS parser rejects forward references to const-bound function
// expressions.
// Deletes the user-id cookie under the CURRENT name and every legacy one.
// Reading is name-spanning (readUidCookie below), so deleting has to be too:
// a visitor whose id sits in a legacy cookie would otherwise receive a delete
// header for a name that does not exist in their browser, their actual cookie
// survives, and the next request reads the identity straight back in. That is
// the wrong asymmetry to have on the consent-withdrawal path of all places.
const deleteUidCookies = function(opts) {
  const names = [CFG.cookieName].concat(LEGACY_COOKIE_NAMES);
  for (const n of names) {
    if (n) setCookie(n, '', opts, true);
  }
};

const readUidCookie = function() {
  const cur = CFG.cookieName ? getCookieValues(CFG.cookieName, true) : null;
  const hit = (cur && cur.length > 0 && cur[0]) ? normalizeCookieUid(cur[0]) : '';
  let out = {value: hit, legacy: '', stale: []};
  // Every legacy name is inspected, not just until the first hit. Stopping
  // early left a second, older cookie sitting in the browser whenever the
  // current one existed — including an F.* fingerprint, i.e. exactly what the
  // F-153 cleanup exists to remove, and it would become authoritative again
  // the moment the current cookie expires.
  for (const ln of LEGACY_COOKIE_NAMES) {
    if (ln !== CFG.cookieName) {
      const lv = getCookieValues(ln, true);
      const v = (lv && lv.length > 0 && lv[0]) ? normalizeCookieUid(lv[0]) : '';
      if (v && !out.value) { out.value = v; out.legacy = ln; }
      else if (v) { out.stale.push(ln); }
    }
  }
  return out;
};

// F→C promote via api4sgtm /promote endpoint. Atomic Redis TxPipeline
// server-side: migrates the active session pointer from oldUid to newUid
// AND records the consent in one operation. Returns the new UID on success
// (via `then(newUid)`), `''` on failure (caller falls back to legacy F.*).
// Smoketest steps 19-20 verify the contract.
const tryPromote = function(oldUid, newUid, consent, then) {
  if (!CFG.sessionApiUrl || !CFG.tenantID || !oldUid || !newUid) {
    then('', false);
    return;
  }
  const promoteUrl = CFG.sessionApiUrl + '/' + CFG.tenantID + '/' + oldUid + '/promote';
  const promoteBody = JSON.stringify({new_user_id: newUid, consent: consent || {}});
  if (CFG.debug) logToConsole('debug', '→ Promote F→C', {url: promoteUrl, body: promoteBody});
  sendHttpRequest(promoteUrl, {method: 'POST', headers: {'Content-Type': 'application/json'}, timeout: 5000}, promoteBody).then(function(res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (CFG.debug) logToConsole('debug', '✓ Promote success', {old: oldUid, new: newUid, status: res.statusCode});
      then(newUid, false);
    } else {
      // Second argument: is this worth retrying on the next request? A 5xx is
      // an outage, a 404 ("no active session") or 409 ("target already has
      // one") is a verdict that will not change by asking again. The caller
      // uses it to decide whether an F.* cookie may be cleaned up: retrying
      // forever would keep the fingerprint in the browser indefinitely, which
      // is precisely what the cleanup exists to end.
      // The body only under debug: its shape on errors is not specified and
      // may carry the uid; the warn line runs in every environment.
      logToConsole('warn', '✗ Promote non-2xx — falling back to legacy F.* path', {status: res.statusCode});
      if (CFG.debug) logToConsole('debug', 'Promote response body', res.body);
      then('', res.statusCode >= 500);
    }
  }, function(e) {
    logToConsole('error', '✗ Promote error — falling back to legacy F.* path', e);
    then('', true);
  });
};

const rpath = getRequestPath();
const rmethod = getRequestMethod();

// ── CORS allow-list (F-160, F-189) ──────────────────────────────────────────
// Responses carry Access-Control-Allow-Origin (with credentials) only for an
// https origin whose host is the cookie domain or one of its subdomains, or is
// listed in cors_origins. This used to echo ANY origin, so every site the
// visitor later opened could fetch() /aGTM.js with credentials and read uid,
// sid and the stored consent (F-189). Loading the library via <script src>
// needs no CORS at all; the consent POST from a page on a sibling subdomain
// (rp.example.com serving www.example.com, the common reverse-proxy setup) does,
// or the library never sees the status and the cookie never reaches the server.
//
// cookie_domain 'auto' is the delivered default, so it cannot mean "no CORS":
// that would leave the consent store broken for exactly the setups F-160 is
// about. 'auto' resolves the same way setCookie resolves it - the eTLD+1 of the
// request host - and the origin must share it. Public-suffix aware for ICANN
// suffixes (two .co.uk sites are not siblings); whether the API also honours
// the list's private section (github.io, run.app) is undocumented, and a
// platform domain missing from the list is shared by all its tenants (F-241).
// Fails closed: when the public
// suffix list is unavailable the API returns its argument unchanged, two
// different subdomains then compare unequal, and no header is sent.
const hostOf = function(v) {
  const h = makeString(v || '').split(',')[0].split(' ').join('').toLowerCase();
  // An IPv6 literal never matches a domain; returning it whole keeps its colons
  // from being mistaken for a port separator.
  if (h.charAt(0) === '[') return h;
  return h.split(':')[0];
};
// The host setCookie's 'auto' uses: Forwarded host=, then X-Forwarded-Host,
// then Host (server-side API doc, setCookie "domain").
const requestHost = function() {
  const fwd = makeString(getRequestHeader('forwarded') || '').split(',')[0].split(';');
  for (let i = 0; i < fwd.length; i++) {
    const kv = fwd[i].split(' ').join('');
    if (kv.toLowerCase().indexOf('host=') === 0) return hostOf(kv.substring(5).split('"').join(''));
  }
  return hostOf(getRequestHeader('x-forwarded-host') || getRequestHeader('host') || '');
};
// Host of an https URL or origin, '' for anything else. Userinfo, a list of
// values or whitespace in the authority are refused outright: a browser never
// sends them, and accepting them would mean judging one host and echoing
// another.
const httpsHost = function(u) {
  const s = makeString(u || '');
  if (s.indexOf('https://') !== 0) return '';
  const auth = s.substring(8).split('/')[0].split('?')[0].split('#')[0];
  if (auth.indexOf('@') >= 0 || auth.indexOf(',') >= 0 || auth.indexOf(' ') >= 0) return '';
  return hostOf(auth);
};
const hostAllowed = function(host) {
  if (!host) return false;
  if (CFG.corsOrigins.indexOf(host) >= 0) return true;
  let dom = makeString(CFG.cookieDomain || '').split(' ').join('').toLowerCase();
  if (dom.charAt(0) === '.') dom = dom.substring(1);
  if (dom === 'auto') {
    const rh = requestHost();
    if (!rh) return false;
    const a = computeEffectiveTldPlusOne(host);
    const b = computeEffectiveTldPlusOne(rh);
    // '' = not a valid domain. Both must be real and equal.
    return !!a && !!b && a === b;
  }
  // A cookie domain that is itself a public suffix ('de', 'co.uk') has no
  // eTLD+1 and would vouch for every site under it. Requiring the host to share
  // the cookie domain's eTLD+1 also holds when the public suffix list is down:
  // the API then returns its argument, 'evil.de' !== 'de', and siblings compare
  // unequal too - fail closed instead of open.
  const domEtld = dom ? computeEffectiveTldPlusOne(dom) : '';
  if (!domEtld || computeEffectiveTldPlusOne(host) !== domEtld) return false;
  return host === dom || host.slice(-(dom.length + 1)) === '.' + dom;
};
const corsOrigin = function() {
  const origin = makeString(getRequestHeader('origin') || '');
  // An Origin is scheme://host[:port] and nothing else; it is echoed verbatim,
  // so anything with a path or trailing slash is refused, not trimmed.
  if (origin.split('/').length !== 3) return '';
  const host = httpsHost(origin);
  if (hostAllowed(host)) return origin;
  if (host && CFG.debug) logToConsole('debug', '✗ CORS: origin not allowed', {origin: origin, requestHost: requestHost(), cookieDomain: CFG.cookieDomain});
  return '';
};
// Vary on every response: a cache must not serve one origin's allowance (or its
// absence) to another.
const setCorsHeaders = function() {
  setResponseHeader('Vary', 'Origin');
  const allowed = corsOrigin();
  if (!allowed) return;
  setResponseHeader('Access-Control-Allow-Origin', allowed);
  setResponseHeader('Access-Control-Allow-Credentials', 'true');
};

// ── POST CONSENT_STORE_PATH handler ─────────────────────────────────────────
// Browser POSTs the latest consent state here. Two responsibilities:
//  1. Manage the user-ID cookie based on consent (cookieMode === 'consent').
//  2. Persist the consent block into the Session API record so that the next
//     library load returns it via cfg.session.consent (Phase 1 redesign).
if (CFG.consentStoreEnabled && rmethod === 'POST' && rpath.slice(-CONSENT_STORE_PATH.length) === CONSENT_STORE_PATH) {
  claimRequest();
  // Cross-site write guard (F-238). CORS only governs who may READ a response.
  // A foreign page can still SEND this POST - fetch(url, {mode: 'no-cors',
  // credentials: 'include'}) with a text/plain body is a simple request, the
  // user-id cookie is SameSite=None and travels along, and the body is parsed
  // whatever its Content-Type. Without this guard any site the visitor opens
  // could store a consent decision in the visitor's name. Sec-Fetch-Site is set
  // by the browser and cannot be forged by page script; 'cross-site' means a
  // different registrable domain. Such a request is accepted only from an origin
  // the allow-list names (cors_origins - a shop on another domain). same-site
  // (rp.example.com from www.example.com) and same-origin pass, and so does a
  // request without the header (older browsers, server-to-server): refusing those
  // would break consent storage for real visitors, and the gap they leave is the
  // one that existed before.
  if (makeString(getRequestHeader('sec-fetch-site') || '').toLowerCase() === 'cross-site' && !corsOrigin()) {
    if (CFG.debug) logToConsole('debug', '✗ Consent POST refused: cross-site origin not allowed', getRequestHeader('origin'));
    setResponseStatus(403);
    setResponseHeader('Vary', 'Origin');
    setResponseHeader('Cache-Control', 'no-store');
    setResponseHeader('x-agtm-version', aGTMversion);
    returnResponse();
    return;
  }
  // Objection (F-259): a tab loaded before the opt-out can still post a banner
  // change. Store nothing, set no cookie - answer 204, which the library takes
  // as done and does not retry.
  const postOptOut = (getCookieValues('aGTMoptout', true) || [])[0] || '';
  if (postOptOut && postOptOut !== '0') {
    if (CFG.debug) logToConsole('debug', '\u2717 Consent POST ignored: opt-out (aGTMoptout)');
    setResponseStatus(204);
    setCorsHeaders();
    setResponseHeader('Cache-Control', 'no-store');
    setResponseHeader('x-agtm-version', aGTMversion);
    returnResponse();
    return;
  }
  const body = getRequestBody();
  if (CFG.debug) logToConsole('debug', '✓ Consent POST received', body);
  const cp = body ? JSON.parse(body) : null;

  // Encrypted-mode guard: when the library sends `consent_store_enc=true`,
  // the request body is `{"q":"<enc>"}`. Server-side decryption is not
  // implemented (would need a symmetric counterpart to aGTM.f.enc). Without
  // it, the legacy parser at the next line would silently treat the
  // encrypted blob as a flat object, falling back to the cookie value for
  // uid and an empty consent block — and the F→C promote would then write
  // that empty consent into the migrated session record (full-replace
  // semantics). Fail loudly instead so misconfiguration is visible.
  if (cp && cp.q && !cp.e) {
    logToConsole('warn', '✗ Encrypted consent_store payload not supported server-side — disable consent_store_enc until decrypt is implemented');
    setResponseStatus(501);
    setCorsHeaders();
    setResponseHeader('Content-Type', 'application/json');
    // This body is literally a statement about what this version supports, so it
    // has to say which version is talking. Same reason on the 200 below: a capture
    // of a consent problem often contains only the /aGTMconsent exchange.
    setResponseHeader('x-agtm-version', aGTMversion);
    setResponseBody('{"ok":false,"err":"consent_store_enc not supported server-side"}');
    returnResponse();
    return;
  }

  const cpData = (cp && cp.e) ? cp.e : (cp || {});

  // Resolve uid: explicit in payload first, then fall back to cookie.
  let cpUid = normalizeCookieUid(cpData.uid || '');
  if (!cpUid && CFG.cookieName) {
    // Legacy names included: a visitor still carrying the pre-rename cookie
    // would otherwise arrive here without a uid, get a fresh one minted, and
    // lose the session and consent recorded under the old id.
    cpUid = readUidCookie().value;
  }

  // Phase 3 payload shape: { uid, sid, consent: {...} }.
  // Backwards-compat: flat { uid, services, purposes, vendors, feedback }.
  // Ternary kept on a single line for the GTM sandboxed-JS parser.
  const cpConsent = (cpData.consent && typeof cpData.consent === 'object') ? cpData.consent : {hasResponse: true, services: cpData.services || '', purposes: cpData.purposes || '', vendors: cpData.vendors || '', feedback: cpData.feedback || ''};
  const cpServices = cpConsent.services || '';
  const cpPurposes = cpConsent.purposes || '';
  const cpVendors = cpConsent.vendors || '';
  const granted = hasRequiredConsent(cpServices, cpPurposes, cpVendors);
  // Reject the auto-denial sentinel even if it ever leaked into a CMP-driven
  // POST: the server-side auto-denial constructs `services: ',aGTMconsent,'`
  // — a real CMP never emits that exact value, so a match here is either
  // misconfiguration or a replay of the auto-denial block. Combined with the
  // explicit-signal check below, this protects against promoting a
  // non-consenting visitor.
  const isAutoDenialSentinel = cpServices === ',aGTMconsent,';
  // Explicit consent signal: at least one of services/purposes/vendors must
  // be non-empty. Without this, hasRequiredConsent() returns true on empty
  // input when no requirement is configured AND cookie_without_condition is
  // ticked (the deliberate opt-out of F-165) — and a corrupt or empty POST
  // payload would otherwise be considered "granted" and trigger promote.
  const hasExplicitSignal = !!(cpServices || cpPurposes || cpVendors);
  if (CFG.debug) logToConsole('debug', '✓ Consent POST parsed', {uid: cpUid, services: cpServices, purposes: cpPurposes, granted: granted, explicit: hasExplicitSignal});
  // Say so when the missing requirement is what stopped the cookie (F-165) —
  // without log volume. A visitor who never gets a C.* never gets their stored
  // decision back as a preset either, so the library re-POSTs the same decision on every page view: a
  // warn line here would be one per page view for every visitor who answered
  // the CMP. A once-per-instance flag would need templateDataStorage, which is
  // deliberately not used (Andi, 2026-10-20: server-side storage at this
  // traffic). So: a response header, visible in the browser's network tab
  // (same pattern as x-agtm-preset), plus a debug line.
  if (consentConditionMissing && !CFG.cookieNoCondition && hasExplicitSignal && !isAutoDenialSentinel && isFingerprintUid(cpUid) && CFG.cookieMode !== 'never') {
    setResponseHeader('x-agtm-uid-cookie', 'no-consent-requirement');
    if (CFG.debug) logToConsole('debug', '✗ User ID cookie not created: no consent requirement configured (Consent Service/Purpose/Vendor are empty). Fill one in, or tick "Create the user ID cookie without a consent requirement".');
  }

  // F→C promote applicability: when the visitor still carries an F.*
  // fingerprint UID and the CMP just granted consent (with an explicit
  // services/purposes/vendors signal, not just an empty payload), atomically
  // transition to a stable C.* cookie UID via api4sgtm /promote (one Redis
  // TxPipeline: session pointer migration + consent record write).
  // cookieMode='never' skips because the new C.* could not be persisted
  // browser-side and would be lost on the next visit. Single-line form
  // because GTM's sandboxed-JS parser is brittle around multi-line boolean
  // chains in some template-import paths.
  const shouldPromote = granted && hasExplicitSignal && !isAutoDenialSentinel && isFingerprintUid(cpUid) && CFG.sessionApiUrl && CFG.tenantID && CFG.cookieMode !== 'never';

  // Final stage: cookie write + consent persistence + response. `finalUid`
  // is the post-promote C.* uid when promote succeeded, else the original
  // cpUid. `consentAlreadyWritten` is true only when /promote returned 2xx
  // (it bundles consent atomically — skip the legacy /consent POST in that
  // case to avoid a redundant write).
  const writeCookieAndPersist = function(finalUid, consentAlreadyWritten) {
    const promoted = !!finalUid && finalUid !== cpUid;

    // 1. Cookie management
    if (CFG.cookieName) {
      const cookieOpts = {domain: CFG.cookieDomain, path: '/', sameSite: 'none', httpOnly: true, secure: true};
      if (promoted) {
        // F→C migration: write the new C.* cookie regardless of cookieMode
        // (always/consent — never is gated out earlier). Without this the
        // browser would keep the old F.* and the migration would be one-way
        // server-only on next /aGTM.js the cookie still says F.*.
        const maxAge = CFG.cookieLifetimeDays > 0 ? Math.floor(CFG.cookieLifetimeDays * 86400) : 0;
        if (maxAge > 0) cookieOpts['max-age'] = maxAge;
        setCookie(CFG.cookieName, finalUid, cookieOpts, true);
        if (CFG.debug) logToConsole('debug', '✓ User ID cookie set after promote', finalUid);
      } else if (CFG.cookieMode === 'consent') {
        // Legacy consent-mode cookie management. cookieMode='always' cookie
        // is refreshed by /aGTM.js GET, not here.
        //
        // Same rule as the GET path, expressed as a whitelist: only a minted
        // C.* may be written. `finalUid` is still the fingerprint whenever no
        // promote ran (no explicit consent signal, auto-denial sentinel) or
        // the promote failed — the `promoted` branch above is the only one
        // guaranteed to carry a C.*. Without this guard the consent handler
        // re-created on its own exactly what the promote exists to remove.
        if (granted && isCookieUid(finalUid)) {
          const maxAge = CFG.cookieLifetimeDays > 0 ? Math.floor(CFG.cookieLifetimeDays * 86400) : 0;
          if (maxAge > 0) cookieOpts['max-age'] = maxAge;
          setCookie(CFG.cookieName, finalUid, cookieOpts, true);
          if (CFG.debug) logToConsole('debug', '✓ User ID cookie set (consent granted)', finalUid);
        } else if (!granted && !consentConditionMissing && data.cookie_delete) {
          // `!consentConditionMissing`: an EMPTY requirement is a configuration
          // gap, not a withdrawal. Without this, upgrading a 'consent'-mode
          // tag whose fields were left empty would delete the cookie of every
          // visitor on their next consent POST (F-165).
          cookieOpts['max-age'] = 0;
          deleteUidCookies(cookieOpts);
          if (CFG.debug) logToConsole('debug', '✓ User ID cookie deleted (consent withdrawn)');
        }
      }
    }

    // `status` is what the Session API made of the write, passed on so the
    // library's retry can see it (F-236). It used to be a constant 200: the
    // library keeps consent_hash on a non-2xx and retries on the next run_cc,
    // but it never saw one, set session_status='synced' and gave up.
    const finishConsentPost = function(status) {
      setResponseStatus(status || 200);
      setCorsHeaders();
      setResponseHeader('Content-Type', 'application/json');
      setResponseHeader('x-agtm-version', aGTMversion);
      // Always echo finalUid so the browser can update aGTM.d.session.uid
      // after a successful F→C promote. When no promote happened the value
      // matches what the browser already holds — browser-side noop.
      setResponseBody(JSON.stringify({ok: !status || status < 300, uid: finalUid || cpUid}));
      returnResponse();
    };

    // 2. Persist consent into the Session API record so the next library
    //    load returns it via cfg.session.consent. Skip when /promote
    //    already wrote it atomically.
    if (consentAlreadyWritten) {
      if (CFG.debug) logToConsole('debug', '✓ Consent persistence skipped (already written by /promote)');
      finishConsentPost();
      return;
    }

    if (CFG.sessionApiUrl && CFG.tenantID && finalUid) {
      const writeUrl = CFG.sessionApiUrl + '/' + CFG.tenantID + '/' + finalUid + '/consent';
      const writeBody = JSON.stringify(cpConsent);
      if (CFG.debug) logToConsole('debug', '→ Persisting consent to Session API', {url: writeUrl, body: writeBody});
      const writeOpts = {method: 'POST', headers: {'Content-Type': 'application/json'}, timeout: 5000};
      const isOk = function(res) { return res.statusCode >= 200 && res.statusCode < 300; };
      // A transport error has no status of its own; 502 says "the upstream
      // failed", which is what happened, and lets the library retry.
      const failTransport = function(e) {
        logToConsole('error', '✗ Consent persistence error', e);
        finishConsentPost(502);
      };
      // Logged at warn, outside debug: this is the one place a consent
      // decision can be lost, and in a live container a debug line is silent.
      // The uid is deliberately not logged.
      const failStatus = function(stage, res) {
        logToConsole('warn', '✗ Consent not persisted', {stage: stage, status: res.statusCode});
        finishConsentPost(res.statusCode || 502);
      };
      sendHttpRequest(writeUrl, writeOpts, writeBody).then(function(res) {
        if (isOk(res)) {
          if (CFG.debug) logToConsole('debug', '✓ Consent persisted', {uid: finalUid, status: res.statusCode});
          finishConsentPost(200);
          return;
        }
        // Healing is reserved for a cookie-bound C.* uid. An F.* is a
        // server-side fingerprint shared by everyone behind the same NAT and
        // browser build; reopening a session under it would write a consent
        // into exactly the shared record F-156 is about. Its 404 goes to the
        // browser unhealed, and the library takes a 404 as final (F-248).
        // It still logs at warn: it is not healed by design, but WHY it
        // happens as often as it does (10,000 to 126,000 a day on one
        // tenant, sharply up with the 30.09. update) is open (F-249), and
        // while it is, this line is the Client's only live signal for it.
        // The header names the case for whoever reads a single response.
        if (res.statusCode === 404 && !isCookieUid(finalUid)) {
          setResponseHeader('x-agtm-consent', 'not-persisted-fingerprint');
          failStatus('write', res);
          return;
        }
        if (res.statusCode !== 404) {
          failStatus('write', res);
          return;
        }
        // 404 = no active session under this uid (api4sgtm /consent never
        // creates one). Typical cause: the session window ran out between the
        // page load and the decision — a banner or tab left open. Retrying
        // from the browser cannot help, so read the session — the same GET the
        // /aGTM.js path sends — and write once more (F-236). api4sgtm (stated
        // by its maintainer for the deployed build, 2026-09-29): /consent
        // answers 404 when no session pointer/object exists or more than
        // 30 min passed since the last session GET, and does NOT extend the
        // session; a session GET outside that window starts a new session
        // with counter 0. If the rewrite still fails, that status goes to the
        // browser, whose retry is capped.
        // Exactly one attempt.
        if (CFG.debug) logToConsole('debug', '↻ No active session — opening one and retrying the consent write', {uid: finalUid});
        sendHttpGet(CFG.sessionApiUrl + '/' + CFG.tenantID + '/' + finalUid, {timeout: 5000}).then(function(sres) {
          if (!isOk(sres)) {
            failStatus('session_open', sres);
            return;
          }
          sendHttpRequest(writeUrl, writeOpts, writeBody).then(function(rres) {
            if (!isOk(rres)) {
              failStatus('rewrite', rres);
              return;
            }
            if (CFG.debug) logToConsole('debug', '✓ Consent persisted into a reopened session', {uid: finalUid, status: rres.statusCode});
            finishConsentPost(200);
          }, failTransport);
        }, failTransport);
      }, failTransport);
    } else {
      if (CFG.debug) logToConsole('debug', '✗ Consent persistence skipped (no Session API or no uid)');
      finishConsentPost();
    }
  };

  // No Session API means there is no session pointer to migrate — and
  // therefore no reason to withhold the stable ID. `/promote` exists to move
  // server-side state; where there is none, the Client mints the C.* locally,
  // exactly as the pre-1.5 user-ID template did. Without this branch a tenant
  // running the Client WITHOUT api4sgtm would never receive a user-ID cookie
  // again once the fingerprint guard landed: both C.* producers hang off
  // `sessionApiUrl`, so `cookie_mode` and `cookie_lifetime` would silently
  // become dead options rather than the feature they advertise.
  const mintLocalUid = granted && hasExplicitSignal && !isAutoDenialSentinel && isFingerprintUid(cpUid) && (!CFG.sessionApiUrl || !CFG.tenantID) && CFG.cookieMode !== 'never';

  if (shouldPromote) {
    const newUid = generateCookieUid();
    if (CFG.debug) logToConsole('debug', '→ F→C promote applicable', {old: cpUid, new: newUid});
    tryPromote(cpUid, newUid, cpConsent, function(promotedUid) {
      if (promotedUid) {
        writeCookieAndPersist(promotedUid, true);
      } else {
        // Promote failed — fall back to legacy path under the original F.*.
        // No local mint here: the session record still lives under the F.*
        // key, and handing the browser an unrelated C.* would orphan it.
        writeCookieAndPersist(cpUid, false);
      }
    });
  } else if (mintLocalUid) {
    const localUid = generateCookieUid();
    if (CFG.debug) logToConsole('debug', '→ Minting local C.* (no Session API to migrate)', {old: cpUid, new: localUid});
    writeCookieAndPersist(localUid, false);
  } else {
    writeCookieAndPersist(cpUid, false);
  }
  return;
}

// ── GET /aGTM.js handler ─────────────────────────────────────────────────────
if (rpath.length < 8 || rpath.slice(rpath.length - 8) !== '/aGTM.js') return;

// ── Foreign embed (F-189 via <script src>, F-239) ────────────────────────────
// CORS only governs fetch(). A foreign page can include this URL as a classic
// <script src>: no Origin header, the SameSite=None user-id cookie travels, and
// the served script runs in the FOREIGN window, which then reads uid, sid and
// the stored consent straight out of aGTM.d. The same request would also push
// its ?c= page URL and referrer into the visitor's Sources record. So a request
// the browser marks `cross-site` gets the library WITHOUT anything personal -
// no session lookup, no cookie, no Sources write, no bot verdict, no consent
// store - unless the embedding page (its Referer; a script request carries no
// Origin) is on the allow-list. The library still loads and the CMP flow still
// works; only the preset is missing. same-site (www. embedding rp.) and
// same-origin pass, and so does a request without Sec-Fetch-Site (older
// browsers): refusing those would hit real visitors.
// A listed page that sends no Referer (Referrer-Policy no-referrer) can load the
// script with crossorigin="use-credentials": the browser then sends an Origin,
// which page script cannot forge.
const foreignEmbed = makeString(getRequestHeader('sec-fetch-site') || '').toLowerCase() === 'cross-site' && !hostAllowed(httpsHost(getRequestHeader('referer'))) && !corsOrigin();
// Only the host: a Referer can carry a full page URL with personal data in its
// query, and any foreign page can trigger this line.
if (foreignEmbed && CFG.debug) logToConsole('debug', '✗ Cross-site embed from a page not on the allow-list - serving without session data', httpsHost(getRequestHeader('referer')));

// cors_origins takes exact ASCII hosts. A wildcard or leading-dot entry looks like
// it should cover subdomains, and an internationalised name typed as Unicode looks
// like the host the browser sends as Punycode - both silently cover nothing. Say
// so, once per /aGTM.js request (tenant configuration, so `warn`). A dotless entry
// (localhost, an intranet name) is valid and stays quiet.
const corsOriginsNeverMatch = CFG.corsOrigins.filter(function(h) { return h.charAt(0) === '.' || h.charAt(0) === '*' || encodeUriComponent(h) !== h; });
if (corsOriginsNeverMatch.length > 0) logToConsole('warn', '\u2717 Additional CORS Origins: entries that never match (exact ASCII hosts only - no wildcard, no leading dot, Punycode for internationalised names): ' + corsOriginsNeverMatch.join(','));

// Decode ?c= → {u: pageUrl, r: referrer}
const queryParameters = getRequestQueryParameters();
const id = queryParameters.id || null;
let pageUrl = '', pageRef = '';
if (queryParameters.c) {
  const dec = JSON.parse(fromBase64(queryParameters.c));
  if (dec && typeof dec.u === 'string') pageUrl = dec.u;
  if (dec && typeof dec.r === 'string') pageRef = dec.r;
}

// ── Opt-out = the visitor's objection (F-259) ───────────────────────────────
// The library stops completely when it finds `aGTMoptout` (cookie, or the
// ?aGTMoptout= parameter on the page that loads it). The calls this Client makes
// on its own before the library runs - Session API, Sources API, the user-ID
// cookie - have to stop as well, or the objection holds only in the browser.
// The page parameter decides first, as in the library: "0" withdraws the
// objection on this very request, anything else declares it before the library
// has written the cookie. Read exactly like aGTM.f.urlParam: the first
// occurrence after a "?", "&" or "#" anywhere in the URL (hash routers put the
// query behind the "#"), the value URL-decoded, an empty value counts as absent.
// A for-of loop at top level, not a forEach callback: rebinding a top-level
// binding from a closure has no precedent in this file (see the bot check).
// The library writes the cookie for the registrable domain, so it reaches this
// Client on a subdomain. The script itself is still served: the library has to
// run to keep, renew or withdraw the objection.
let optOut = '';
let optOutSeen = false;
for (const kv of pageUrl.split('#').join('&').split('?').join('&').split('&')) {
  const p = kv.split('=');
  if (!optOutSeen && p[0] === 'aGTMoptout') { optOutSeen = true; optOut = p.length > 1 ? (decodeUriComponent(p.slice(1).join('=')) || '') : ''; }
}
if (!optOut) optOut = (getCookieValues('aGTMoptout', true) || [])[0] || '';
const optedOut = !!optOut && optOut !== '0';
if (optedOut && CFG.debug) logToConsole('debug', '\u2717 Opt-out (aGTMoptout) - serving without session data, no Session/Sources API call');

// ── URL parameters for the GTM container URL ─────────────────────────────────
// The library appends this string VERBATIM to the gtm.js URL
// (…gtm.js?id=GTM-X&l=dataLayer<env>), so it has to start with "&". Built once
// per request; the container table decides PER ROW which variant is used.
//
// This exists because the "Use env Parameter" column was a field with no effect:
// the column is named `gtm_use`, the code read `val.gtm_env`, and that column
// does not exist — so `env` was never set, in any configuration, since the
// column was introduced (e8a8207, 2025-09-24). Same class as F-159.
const MAX_REPEATS = 10;     // bounds the WORK, not just the output
const MAX_PARAM_LEN = 1000; // total budget for one container's parameter string
const buildParam = function(k, v) {
  if (typeof k !== 'string' || !k) return '';
  if (typeof v === 'string') {
    if (!v) return '';
    return '&' + encodeUriComponent(k) + '=' + encodeUriComponent(v);
  }
  // A repeated parameter (?a=1&a=2) arrives as an ARRAY of values, not a string.
  // Every value is reproduced in order — the only answer that is not a guess: it
  // hands GTM exactly the query string the caller sent. Dropping the parameter
  // would silently lose an env setting, and taking "the first one" would invent
  // a rule nobody agreed to. The string check has to come FIRST: a string has a
  // numeric .length too, and the sandbox has no Array.isArray to tell them apart.
  if (typeof v !== 'object' || !v || typeof v.length !== 'number') return '';
  const nrep = v.length > MAX_REPEATS ? MAX_REPEATS : v.length;
  // Caller-driven too — see the note on the length cap below.
  if (v.length > MAX_REPEATS) logToConsole('debug', '✗ URL parameter repeated more than ' + MAX_REPEATS + ' times, rest dropped', k);
  let outv = '';
  for (let ri = 0; ri < nrep; ri++) {
    if (typeof v[ri] === 'string' && v[ri]) outv = outv + '&' + encodeUriComponent(k) + '=' + encodeUriComponent(v[ri]);
  }
  return outv;
};
// Parameters aGTM owns and never forwards: `id` selects the container, `c`
// carries the base64 page payload, and `l` names the dataLayer — the library
// sets that one itself, so a caller's copy could only redirect GTM onto a
// dataLayer nobody writes to (a silent total measurement outage).
const ownParam = function(k) { return k === 'id' || k === 'c' || k === 'l'; };
// Appends `piece` to `str` while keeping the total under MAX_PARAM_LEN, checked
// BEFORE appending: a parameter is either fully present or absent. Truncating
// mid-parameter would yield a valid-looking but wrong URL — worse than a
// missing one. Returns null when it did not fit, so callers can report WHICH
// parameter was lost rather than only how many.
const addParam = function(str, piece) {
  if (!piece) return str;
  if (str.length + piece.length > MAX_PARAM_LEN) return null;
  return str + piece;
};
// "env": the three parameters GTM itself defines for environments.
const ENV_KEYS = ['gtm_auth', 'gtm_preview', 'gtm_cookies_win'];
let envParams = '';
let envOverflow = false;
for (const ek of ENV_KEYS) {
  const fit = addParam(envParams, buildParam(ek, queryParameters[ek]));
  if (fit === null) envOverflow = true;
  else envParams = fit;
}
// The three are an ATOMIC set: an environment request carrying gtm_preview but
// not gtm_auth is not a partial success, it is a request GTM answers with a
// stub. Keeping the survivors would turn "too long" into "GTM does not load"
// with no hint why, so the whole set goes. `debug` for the same reason as the
// "all" cap below: with the page query forwarded, any caller can trigger it.
if (envOverflow) {
  envParams = '';
  logToConsole('debug', '✗ env parameters exceed ' + MAX_PARAM_LEN + ' chars - none applied (the set is atomic)');
}
// "all": every query parameter except the ones aGTM owns — but the env
// parameters FIRST. Order decides what survives the budget, and it used to be
// the order of the request URL: a landing page carrying gclid/_gl/utm_* ahead
// of gtm_auth could push exactly the parameter out that the column exists for,
// leaving an environment request without its auth. GTM answers that with a
// stub, so GTM would fail to load for those visitors only — traffic-source
// dependent and near-impossible to diagnose.
let allParams = envParams;
let allDropped = [];
const qpKeys = Object.keys(queryParameters);
for (const qk of qpKeys) {
  if (!ownParam(qk) && ENV_KEYS.indexOf(qk) < 0) {
    const fit = addParam(allParams, buildParam(qk, queryParameters[qk]));
    if (fit === null) allDropped.push(qk);
    else allParams = fit;
  }
}
// Caller-driven, so `debug`: with the page query forwarded to /aGTM.js anyone
// can trigger it on every request. At `warn` it would both cost logging volume
// and drown the one line that means "your setup is broken" (an unusable value
// in the column), which stays at `warn` below.
if (allDropped.length > 0) logToConsole('debug', '✗ URL parameters exceed ' + MAX_PARAM_LEN + ' chars, dropped: ' + allDropped.join(','));
// Anything else: the column's own resolved value, taken verbatim — tenant-
// authored configuration, same trust level as the container URL itself. Only a
// leading "?"/"&" is normalised away.
const normParams = function(str) {
  // Only a string can be a parameter string. A variable may hand us a number,
  // a boolean or an object, and none of those belong in a URL.
  if (typeof str !== 'string') return '';
  let t = str;
  while (t.length > 0 && (t.charAt(0) === '?' || t.charAt(0) === '&')) { t = t.slice(1); }
  if (!t) return '';
  return '&' + t;
};
// Does a verbatim parameter string try to set a parameter aGTM owns? The column
// takes a VARIABLE, and the README teaches deriving a variable from the request
// URL two columns further up — so this value can be caller-influenced even
// though it is meant to be tenant-authored. `id` and `l` are refused here for
// the same reason they are never forwarded by "all from URL"; that the served
// googletagmanager.com honours the FIRST occurrence (measured, not promised)
// must not be what keeps this safe, and a self-hosted /gtm.js may differ.
const claimsOwnParam = function(str) {
  const parts = str.split('&');
  for (const pt of parts) {
    const eq = pt.indexOf('=');
    const key = eq < 0 ? pt : pt.slice(0, eq);
    if (ownParam(key)) return true;
    // A percent-escape in the KEY defeats a raw-name comparison: `%69d=` and
    // `%6C=` reach the receiving server as `id=` and `l=`. Rather than decode
    // (the sandbox would need another require, and double-encoding would still
    // need thought), any key carrying a `%` is refused — a legitimate GTM
    // parameter name never contains one.
    if (key.indexOf('%') >= 0) return true;
  }
  return false;
};
if (CFG.debug) logToConsole('debug', 'Request', {path: rpath, id: id, url: pageUrl, ref: pageRef});

if (!data.gtm) logToConsole('warn', '\u2717 No GTM Container configured');

if (id && data.gtm) {
  let ok = false;
  for (const v of data.gtm) { if (v.gtm_id === id) { ok = true; break; } }
  if (!ok) { logToConsole('warn', '\u2717 No matching GTM ID', id); return; }
}

claimRequest();

// Shared state
// F-278: without an IP variable the Client falls back to getRemoteAddress(),
// which (per Google) reads Forwarded / X-Forwarded-For - headers a visitor can
// send themselves unless every proxy in front overwrites them. Whoever knows a
// visitor's IP, User-Agent and Accept-Language can then derive that visitor's
// fingerprint uid and read the session data served for it (session id,
// counters, GA4/Microsoft ids, source, attribution; no consent since F-280).
// The same uid can also be sent as F.* cookie, so a trusted IP variable closes
// only the header path. The fallback
// stays - without it a setup with no IP variable would have no IP in the
// fingerprint at all, i.e. far more collisions - but it is announced: a debug
// line here and the field's help text. No warn per request (production logs),
// no response header (it would tell an attacker that spoofing works).
const clientIpFromVariable = !!data.client_ip;
const clientIP = data.client_ip || getRemoteAddress() || '';
if (!clientIpFromVariable && clientIP && CFG.debug) logToConsole('debug', '\u26a0 Client IP from getRemoteAddress() (no IP variable set) - spoofable via Forwarded/X-Forwarded-For unless your proxy overwrites them; set a trusted IP variable, e.g. request_header_data v1.2');
const userAgent = getRequestHeader('User-Agent') || '';

// ── Helper: generate fingerprint (counterpart: serverside_fingerprint v1.4)
// The day is part of the HASHED input, not only the trailing .YYYYMMDD: with the
// suffix alone the hash itself stayed the same across days and was visible in
// the value — the stable component CNIL's criterion 2 (a time-varying
// component) is about. The full uid rotated daily before as well, so from the
// day after the publish session keys change exactly as often as they did (on the
// publish day itself every cookieless visitor gets a new key once). Declared
// first: getFingerprint calls it. The day is read once per uid and passed in, so
// hash and suffix cannot straddle midnight. Same key, value and position as
// serverside_fingerprint (since v1.2) - change both together.
var getFingerprintTimestamp = function() {
  var ms = getTimestampMillis();
  var z = Math.floor(ms / 86400000);
  var rd = z + 719163;
  var d = rd - 1;
  var n400 = Math.floor(d / 146097); d = d - n400 * 146097;
  var n100 = Math.floor(d / 36524);  d = d - n100 * 36524;
  var n4   = Math.floor(d / 1461);   d = d - n4   * 1461;
  var n1   = Math.floor(d / 365);    d = d - n1   * 365;
  var year = 400 * n400 + 100 * n100 + 4 * n4 + n1 + 1;
  var doy  = d + 1;
  var ml   = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
  if ((year % 4 === 0) && (year % 100 !== 0 || year % 400 === 0)) ml[1] = 29;
  var month = 0;
  while (doy > ml[month]) { doy = doy - ml[month]; month = month + 1; }
  return '' + year + (month + 1 < 10 ? '0' : '') + (month + 1) + (doy < 10 ? '0' : '') + doy;
};
var getFingerprintString = function(day) {
  var requestHeaders = {
    'fp-day': day,
    'accept-language': getRequestHeader('accept-language'),
    'client-ip': clientIP,
    'sgtm-host': CFG.sgtmHost,
    'user-agent': userAgent,
    // No sec-ch-ua / -mobile / -platform since 1.5.1 (F-378): the Google tag
    // sends part of its GA4 hits from a service worker without Client Hints,
    // and since empty fields are skipped below, the same browser got two F-IDs
    // within one visit. Their value depends on the transport, not the visitor;
    // major version, platform and mobile are in the (reduced) User-Agent anyway.
    // Geo (F-279): the gateway's X-Geo-* first, x-geoip-* only as a fallback,
    // under the OLD key names so the uid stays the same wherever only x-geoip-*
    // arrives. Behind the measured Envoy-based gateway X-Geo-* is set by the
    // gateway and overwrites a value the visitor sends, while x-geoip-* passes
    // through unchanged - i.e. there it only ever came from the visitor
    // (measured 2026-11-05). The reverse holds where a proxy sets x-geoip-* and
    // passes X-Geo-* through: there the visitor could set X-Geo-* - such a proxy
    // must strip X-Geo-* (README, F-281).
    // x-geoip-country (country name) has no X-Geo counterpart. Same order and
    // keys as serverside_fingerprint v1.4 - change both together (shared test
    // vector: test/sgtm/fixtures/fingerprint-vector.json).
    'x-geoip-asn': getRequestHeader('x-geo-asn') || getRequestHeader('x-geoip-asn'),
    'x-geoip-country': getRequestHeader('x-geoip-country'),
    'x-geoip-country-code': getRequestHeader('x-geo-country') || getRequestHeader('x-geoip-country-code'),
    'x-geoip-org': getRequestHeader('x-geo-asn-org') || getRequestHeader('x-geoip-org'),
    'x-scheme': getRequestHeader('x-scheme')
  };
  var buildStr = '';
  for (var key in requestHeaders) {
    if (requestHeaders[key]) buildStr += key + ':' + requestHeaders[key];
  }
  if (CFG.debug) logToConsole('debug', 'FP buildStr:', buildStr);
  return toBase64(sha256Sync(buildStr));
};
const getFingerprint = function() {
  const day = getFingerprintTimestamp();
  return 'F' + CFG.fipLimiter + '1' + CFG.fipLimiter + CFG.tenantID + CFG.fipLimiter + getFingerprintString(day) + '.' + day;
};

// ── Helper: write cookie ──────────────────────────────────────────────────────
const writeCookie = function(val, maxAgeSec) {
  if (!CFG.cookieName) return;
  const opts = {domain: CFG.cookieDomain, path: '/', sameSite: 'none', httpOnly: true, secure: true};
  // An explicit maxAgeSec is always honoured — that is how deletion is
  // expressed (`writeCookie('', 0)`). Without one, a non-positive
  // cookie_lifetime must yield a SESSION cookie, not `max-age: 0`: the old
  // form turned every write into a delete header, so a tenant who set the
  // lifetime to 0 silently had no cookie at all while the code read as if it
  // were writing one. The consent handler always did it this way.
  if (typeof maxAgeSec === 'number') {
    opts['max-age'] = maxAgeSec;
  } else if (CFG.cookieLifetimeDays > 0) {
    opts['max-age'] = Math.floor(CFG.cookieLifetimeDays * 86400);
  }
  setCookie(CFG.cookieName, val, opts, true);
};

// (generateCookieUid, isFingerprintUid, fingerprintPrefix, tryPromote
// are declared earlier — before the /aGTMconsent POST handler — because
// that handler uses them. GTM's sandboxed-JS parser rejects forward
// references to const-bound function expressions even at parse time
// ("Illegal variable reference before declaration"), and at runtime
// the const TDZ would throw before the function existed anyway.)

// SOURCES_META: api4sources response fields that are POST/transport status,
// NOT tracking payload. Every OTHER top-level field is passed through to
// sessionData verbatim (e.g. `source`); `attribution` is handled separately
// (wrapped by method). Reserved session keys (uid/sid/consent/...) are listed
// too so a future API field can never clobber the session record.
// The Session API counters are listed for the same reason: fireSources() runs
// AFTER afterSession() has filled them in, so without them here a Sources
// response carrying e.g. its own `created` would overwrite the session record's
// value and the Inspector would show a wrong session age.
const SOURCES_META = {ok: 1, tenant: 1, session_id: 1, ts: 1, skipped: 1, reason: 1, attribution: 1, uid: 1, sid: 1, consent: 1, ret: 1, vct: 1, sst: 1, ga4sid: 1, muidga4: 1, created: 1, lastInteraction: 1, pvCount: 1, eventCount: 1, sessionCount: 1};

// ── Helper: fire Sources API POST (sequential before buildAndSend) ───────────
// Called from afterSession() once the session is committed in Redis. The POST
// is awaited because its response carries tracking payload: `source` (the
// affiliate cookie value, last-cookie-win) and, when sourcesAttribution is on
// (?attribution=true&method=...), an `attribution` object. Every non-meta field
// is captured into sessionData so it flows through cfg.session into
// aGTM.d.session.* — readable in webGTM via a JS variable. attribution is
// wrapped by method into sessionData.attribution so the library's
// resolveAttribution() HYBRID merge lights up (aGTM.d.attribution[method]).
// page_location/referrer come from the ?c= payload; tenant from CFG; user_id
// from the resolved uid. api4sources looks up the active session_id from Redis
// (key customer_sessions:{tenant}:{user_id}) — race-free because the Session
// API write completed before this runs. On timeout/error/non-2xx nothing is
// captured and the rest proceeds (then() always runs).
const fireSources = function(sessionData, then) {
  const uid = sessionData && sessionData.uid;
  if (!CFG.sourcesEnabled) { then(); return; }
  if (!CFG.sourcesApiUrl || !CFG.tenantID || !uid || !pageUrl) {
    if (CFG.debug) logToConsole('debug', '✗ Sources skipped', {enabled: CFG.sourcesEnabled, url: !!CFG.sourcesApiUrl, tenant: !!CFG.tenantID, uid: !!uid, pageUrl: !!pageUrl});
    then();
    return;
  }
  const sep = CFG.sourcesApiUrl.charAt(CFG.sourcesApiUrl.length - 1) === '/' ? '' : '/';
  // Tenant is appended at runtime (field holds the bare base URL, WITHOUT tenant
  // or query). The attribution query, when enabled, goes AFTER the tenant so the
  // path stays /tp/sources/{tenant}?attribution=true&method=... per api4sources.
  let url = CFG.sourcesApiUrl + sep + CFG.tenantID;
  if (CFG.sourcesAttribution) url = url + '?attribution=true&method=' + CFG.sourcesMethod;
  const body = JSON.stringify({
    user_id: uid,
    page_location: pageUrl,
    referrer: pageRef,
    timestamp: getTimestampMillis()
  });
  if (CFG.debug) logToConsole('debug', '→ Sources POST', {url: url, body: body});
  sendHttpRequest(url, {method: 'POST', headers: {'Content-Type': 'application/json'}, timeout: 1500}, body).then(function(res) {
    if (res.statusCode >= 200 && res.statusCode < 300 && res.body) {
      const parsed = JSON.parse(res.body);
      if (parsed && typeof parsed === 'object') {
        // Pass through every non-meta top-level field verbatim. JSON.parse output
        // has only own enumerable keys, so no hasOwnProperty guard is needed.
        // Empty/null values are skipped so a present-but-empty field (e.g.
        // source='' when no affiliate cookie is set) creates no hollow session
        // entry — keeps the library's truthy preset gate meaningful.
        for (const k in parsed) {
          if (!SOURCES_META[k] && parsed[k] !== '' && parsed[k] !== null) sessionData[k] = parsed[k];
        }
        // attribution: wrap the flat object under the requested method key so the
        // library expects aGTM.d.session.attribution keyed by method. Only a
        // NON-empty object is wrapped — an empty {} would create a dead
        // aGTM.d.attribution[method] entry (F-02); CFG.sourcesMethod is already
        // validated (F-01) so no fallback is needed here.
        let hasAttr = false;
        if (parsed.attribution && typeof parsed.attribution === 'object') {
          for (const ak in parsed.attribution) { hasAttr = true; break; }
        }
        if (hasAttr) {
          sessionData.attribution = {};
          sessionData.attribution[CFG.sourcesMethod] = parsed.attribution;
        }
        if (CFG.debug) logToConsole('debug', '✓ Sources response', {status: res.statusCode, source: parsed.source, attribution: !!parsed.attribution});
      } else if (CFG.debug) {
        logToConsole('debug', '✗ Sources response not an object', res.body);
      }
    } else if (CFG.debug) {
      logToConsole('debug', '✗ Sources non-2xx', {status: res.statusCode, body: res.body});
    }
    then();
  }, function(e) {
    logToConsole('error', '✗ Sources error', e);
    then();
  });
};

// ── 1. Bot Check (first — no session/cookie for bots) ────────────────────────
const botCheckEnabled = data.botCheckEnabled === true;
const botCheckUrl = data.botCheck || '';

// Bot-check verdict forwarded to the browser as cfg.bot -> aGTM.d.bot. Only
// reachable when the visitor was NOT blocked (a detected bot gets a 403 and no
// library at all), so this is the "clean or borderline" case: webGTM can derive
// a traffic-type dimension from `band`/`score` instead of only hard-blocking.
//
// Deliberately a WHITELIST — the opposite of the Sources API capture, which
// blacklists known-bad keys and passes the rest through. Reason: this payload
// is readable by every script on the page, so a field the filter service adds
// later must be opted in by a code change rather than leaking on the next API
// deploy. api4filter response contract (2026-07-14, service README):
//   {"isBot":false,"score":0,"band":"clean","signals":[],"primarySignal":null}
//   signals[] = {type, category, score, confirmed?, detail{…}}
// `isBot` is the sole block trigger (definitive signals only) and `band==="bot"`
// holds exactly when `isBot===true`; `score`/`band`/`signals` never block by
// themselves — whether a tenant acts on them (e.g. a traffic_type dimension
// towards GA4) is decided here in webGTM, which is what this passthrough is for.
// A whitelisted key is only half the promise: an existing key whose VALUE the
// service later widens still leaks. A `primarySignal` refined from "asn_spam"
// to "asn_spam:AS55967/Baidu/76ip" carries exactly the detail stripped below —
// and at 27 characters a length cap would not have stopped it. Length is a
// volume defence; this is a content question. So the VALUES are whitelisted
// too. Anything outside the vocabulary collapses to 'other': a widened or
// invented value can still be seen ("something unknown fired"), but it cannot
// carry a payload. Adding a value to the service means adding it here — which
// is the point, PROVIDED the collapse is loud. It is: botFieldsFromResponse
// counts collapses and logs a warning, otherwise a vocabulary drift would go
// unnoticed exactly like the bugs this whole hardening pass was about.
//
// HOW WELL EACH TABLE IS BACKED — do not read this as "the contract says so":
//  - BOT_CATEGORIES: enumerated verbatim in the service spec. Solid.
//  - BOT_BANDS: `clean` and `bot` are documented ("band==='bot' iff isBot").
//    `suspicious` is INFERRED from the scoring description, not stated.
//  - BOT_TYPES: only `bot_string` and `asn_reputation` appear in the spec's
//    examples; the other four are BACK-TRANSLATED from a prose sentence
//    ("invalid client IP, detected cache hit, CIDR blocklist, UA bot string,
//    referrer string") and may not match the real identifiers. `type` has no
//    enumeration in the spec at all. Consequence of a wrong guess is a silent
//    'other' — visible in the log, not a security issue, but a loss of
//    resolution. Get the enumerations confirmed by the service owner.
// `unknown` is deliberately NOT a band value here: the Client uses it as its
// own "no usable verdict" sentinel (see botState below). Keeping it in the
// table would let a service-sent `unknown` masquerade as our outage marker.
const BOT_BANDS = {clean: 1, suspicious: 1, bot: 1};
const BOT_CATEGORIES = {known_bot: 1, cidr_block: 1, asn_spam: 1, invalid_request: 1};
const BOT_TYPES = {bot_string: 1, referrer_string: 1, cidr_block: 1, asn_reputation: 1, invalid_ip: 1, detected_cache: 1};

// Collects the values that fell outside the whitelist during one response, so
// the drift is reported once per request instead of once per field — and with
// the offending values, not just a count. A bare number is not actionable: an
// operator cannot tell which field moved without reproducing the request.
//
// Naming the values in the SERVER log is safe and deliberate: they come from the
// tenant's own filter service, not from the visitor. The whitelist exists to
// keep them out of the BROWSER, which it still does. Capped at 3 so a service
// that renames everything cannot turn one line into a payload.
const botDrift = {vals: []};

const botDriftNote = function(v) {
  if (botDrift.vals.length < 3) botDrift.vals.push(v);
};

const botEnum = function(v, allowed) {
  if (typeof v !== 'string' || !v) return '';
  if (allowed[v] !== 1) botDriftNote(v);
  // `=== 1`, not truthiness: a bare lookup walks the prototype chain, so
  // "toString" and "constructor" would come back truthy and be forwarded
  // verbatim — the whitelist would have a hole exactly where an attacker
  // looks first. Every table value is the literal 1, so an inherited function
  // can never match. (Same class as the session_status lookup fixed in F-55;
  // this way needs no hasOwnProperty, which has no precedent in this file.)
  return allowed[v] === 1 ? v : 'other';
};

// Scores are floored to an integer and bounded to the contract's 0..100, so the
// field carries a score and nothing else — a fractional score would otherwise be
// ~15 significant digits of free payload per signal. Returns null when there is
// no usable number, INCLUDING a value above 100 (see below).
const botScore = function(v) {
  // `v !== v` is the NaN test (no isNaN needed). No Infinity literal either —
  // the clamp below swallows both infinities on its own, and Math.floor is the
  // only global here with a precedent in this file.
  if (typeof v !== 'number' || v !== v) return null;
  if (v < 0) return 0;
  // Floor FIRST, then bound: 100.4 is a float artefact of a legal score and
  // becomes 100; only a genuine 101+ is rejected. Testing `v > 100` before
  // flooring made the field vanish for 100.0000001.
  //
  // A score above 100 is not "very suspicious", it is a contract violation —
  // clamping it to 100 would hand the most incriminating legal value to a
  // broken response, and a webGTM rule like `score >= 80 -> spam` would act on
  // it. No verdict is the honest answer. (This also swallows +Infinity, which
  // is why no Infinity literal is needed.)
  const f = Math.floor(v);
  if (f > 100) return null;
  return f;
};

const botFieldsFromResponse = function(body) {
  const out = {};
  botDrift.vals = [];
  if (typeof body !== 'string' || !body) return out;
  // The server sandbox's JSON.parse returns undefined (it does not throw) on
  // malformed input — the guard below covers that.
  const o = JSON.parse(body);
  if (!o || typeof o !== 'object') return out;
  // Only a real boolean counts as a verdict. A 5xx whose body happens to parse
  // (e.g. {"error":"upstream down"}) must NOT be reported to the browser as a
  // clean visitor — without this guard it would arrive as {isBot:false}.
  if (typeof o.isBot !== 'boolean') return out;
  out.isBot = o.isBot;
  // Each helper is called ONCE per field and its result reused. Calling twice
  // ("if (f(x)) out.k = f(x)") doubled the drift counter and the work.
  const oScore = botScore(o.score);
  if (oScore !== null) out.score = oScore;
  const oBand = botEnum(o.band, BOT_BANDS);
  if (oBand) out.band = oBand;
  const oPrim = botEnum(o.primarySignal, BOT_CATEGORIES);
  if (oPrim) out.primarySignal = oPrim;
  // Array duck-check: the sandbox has no Array.isArray. Index loop, not for…of:
  // the duck-check accepts any object with a numeric `length`, which for…of
  // would reject with a TypeError — and the sandbox has no try/catch, so that
  // would abort the whole /aGTM.js response.
  //
  // TWO bounds, not one. `sig.length < 10` caps the OUTPUT, but an object like
  // {"length": 50000000} with no index properties never grows `sig`, so that
  // bound never fires and the loop runs 50 million times — ~40 bytes of
  // response body stalling /aGTM.js, and with it the GTM load, for every
  // visitor. `i < 50` caps the WORK. Cap what the input controls, not only
  // what you emit.
  if (o.signals && typeof o.signals === 'object' && typeof o.signals.length === 'number') {
    const sig = [];
    for (let i = 0; i < o.signals.length && i < 50 && sig.length < 10; i++) {
      const s = o.signals[i];
      if (s && typeof s === 'object') {
        const e = {};
        const sType = botEnum(s.type, BOT_TYPES);
        if (sType) e.type = sType;
        const sCat = botEnum(s.category, BOT_CATEGORIES);
        if (sCat) e.category = sCat;
        const sScore = botScore(s.score);
        if (sScore !== null) e.score = sScore;
        if (s.confirmed === true) e.confirmed = true;
        // `detail` is deliberately NOT forwarded. For asn_reputation it carries
        // tenant-wide aggregates about OTHER visitors (asn, asnOrg, uniqueIps,
        // requests, consecutiveWindows) — that has no business being readable
        // by every script on the page. `category` is the stable, language-
        // neutral key templates are meant to branch on anyway.
        sig.push(e);
      }
    }
    out.signals = sig;
  }
  // One line per affected request, not per field. If this ever shows up in
  // production the service vocabulary has moved and the tables above are stale
  // — without it the loss is completely silent, in the browser and in the log.
  if (botDrift.vals.length > 0) logToConsole('warn', '\u2717 Bot check: value(s) outside the known vocabulary, collapsed to "other" - the api4filter contract may have changed. Seen (max 3):', botDrift.vals.join(', '));
  return out;
};

// Filled by the bot check before afterBotCheck() runs; read by buildAndSend().
// A const container mutated by property, NOT a rebound top-level `let`: writing
// a property from inside a callback is the pattern already proven live in this
// file (sessionData.uid in the promote callback, sessionData[k] in the sources
// callback), whereas rebinding a top-level binding from a closure has no
// precedent here and would be an unverified assumption in server-sandbox code.
const botState = {verdict: null};

// The six keys a consent-condition row may write, and the ONLY ones. Both Type
// columns are SELECTs, but both carry `macrosInSelect`, so the value is whatever
// a GTM variable resolved to at request time — and the row writes straight into
// the config object the browser receives. Without this gate a variable that
// resolves to `allowEmptyConsentConditions` sets it to a non-empty string, which
// is truthy at `aGTM.js` ("noConditions && !noGate && !allowEmptyConsentConditions"),
// i.e. it switches the whole F-167 fail-closed gate back OFF — and the checkbox
// below only overwrites it when it is ticked, so the value survives in exactly
// the default configuration. `cmp` -> `'none'` and `gtm` (which would corrupt the
// container table into a string) are reachable the same way. The README teaches
// deriving a GTM variable from the request URL, so this is not purely
// tenant-authored either.
//
// Whitelisted VALUES, not just shape — the same doctrine as the bot check, and
// `=== 1` rather than truthiness so `toString`/`constructor`/`__proto__` cannot
// inherit their way through (the F-01 lesson).
const CONSENT_KEYS = {gtmPurposes: 1, gtmServices: 1, gtmVendors: 1, ckPurposes: 1, ckServices: 1, ckVendors: 1};

// Types that appeared on more than one row, reported once each after the tables
// are read. A const container mutated by property, the pattern this file already
// uses for `botState` — and "one line per affected type" is the same shape as
// the bot-check drift line, for the same reason: a line per row would print
// intermediate values (`gtmVendors = v1,v2`) that are never actually served.
const dupCondTypes = {};

// Trim, written out because the server sandbox is not guaranteed to carry
// String.prototype.trim and this file uses no regex literals at all. Same
// charAt/slice shape as normParams() above.
const trimCond = function(s) {
  let a = 0;
  let b = s.length;
  while (a < b && ' \t\n\r'.indexOf(s.charAt(a)) >= 0) { a = a + 1; }
  while (b > a && ' \t\n\r'.indexOf(s.charAt(b - 1)) >= 0) { b = b - 1; }
  return s.slice(a, b);
};

// Merges a cell into an existing requirement and returns the CANONICAL comma
// form: every token trimmed, blanks dropped, repetitions dropped, order kept.
//
// Normalising rather than concatenating is what makes the join safe. A raw
// `existing + ',' + value` turns a single typed trailing comma — the likeliest
// typo in a column whose own help text says "comma-separated" — into
// `ga4,,meta`, and chelp() at the time required an EMPTY token: it searched
// for ",," in the granted string, which no consent string contains. The gate
// would have been shut for 100% of visitors on a site where the same configuration worked
// before the join existed, i.e. this fix would have caused a total measurement
// outage on the next template re-import. A blank-only cell ('   ') is the same
// failure with no trailing comma needed, and it passed the old truthiness
// guard untouched.
// The library's chelp() now skips empty tokens itself (a requirement typed in
// consent-string form, ",x,", blocked GTM silently behind a pre-1.5 Client), so
// this normalisation is defence in depth and the basis of the "adds nothing"
// report — it no longer decides the gate on its own.
const condTokens = function(existing, value) {
  const out = [];
  const parts = (existing ? existing + ',' + value : value).split(',');
  for (const p of parts) {
    const t = trimCond(p);
    if (t && out.indexOf(t) < 0) out.push(t);
  }
  return out.join(',');
};

// Adds one row of a consent-condition table to the config. Rows of the SAME
// type are merged instead of overwriting each other (F-173): a plain
// `c[type] = value` kept only the LAST row while the UI kept showing all of
// them, so an operator who required two services silently got the weaker gate —
// and the error direction was fail-open. A comma-joined value is exactly the
// form the library splits and ANDs (aGTM.f.chelp), so two rows now mean what
// the table looks like it means.
//
// Three ways a row can fail to carry a requirement, three distinct log lines,
// because they call for three different corrections: a type outside the six
// known keys (a variable resolved to something else), a value that is not a
// string at all (a variable resolved to a number — it would reach `.split()` in
// aGTM.f.chelp() and take run_cc() down for every visitor of that site), and a
// value that normalises away to nothing new (empty, blank, or a repetition of
// what is already required).
//
// All three are `warn`, not `debug`: unlike the caller-driven URL parameter
// caps, nobody but the tenant can produce them, and the consequence is a consent
// gate that differs from the one in the form. A row that vanishes without a
// trace is precisely what F-173 was — so no path here returns silently.
const addConsentCond = function(c, type, value) {
  if (CONSENT_KEYS[type] !== 1) {
    logToConsole('warn', '✗ Consent condition type is not one of gtmPurposes/gtmServices/gtmVendors/ckPurposes/ckServices/ckVendors, row ignored:', type);
    return;
  }
  if (typeof value !== 'string') {
    logToConsole('warn', '✗ Consent condition value is not a string (check that row\'s variable), row ignored:', type);
    return;
  }
  const before = c[type] || '';
  const merged = condTokens(before, value);
  // Covers the empty cell, the blank-only cell and the duplicate row that
  // repeats a value already required. All three are "this row changes nothing",
  // and none of them should reach the browser: an empty token used to close
  // the gate for everybody (chelp() now tolerates it), and a repetition would
  // make the line below claim a tightening that did not happen.
  if (merged === before) {
    logToConsole('warn', '✗ Consent condition row adds nothing (empty, blank, or a value already required), row ignored:', type);
    return;
  }
  c[type] = merged;
  if (before) dupCondTypes[type] = 1;
};

// Reports the joins of addConsentCond(), one line per affected TYPE with the
// final value. This is the more important of the two warnings. For a
// configuration written before v1.5 the join CHANGES what the gate requires: it
// used to demand the last row, now it demands all of them. That is the correct
// reading of the form and the direction is fail-closed, but a tenant must not
// have to read a changelog to find out why GTM stopped loading after an update.
// The line sits in the container log, i.e. where the symptom is.
//
// `isUnique` on the column cannot replace it: it only stops a NEW duplicate in
// the UI, it never sees a configuration that already exists, and it cannot see
// two rows whose type comes from a variable.
const logDupCondTypes = function(c) {
  for (const dt in dupCondTypes) {
    logToConsole('warn', '✗ Consent condition type listed more than once - the values are combined with AND, which is STRICTER than before v1.5. Merge them into a single comma-separated row:', dt, '=', c[dt]);
  }
};

// Declared BEFORE its callers on purpose. It used to sit at the end of the file,
// which made every synchronous serve path a forward reference to a `const`
// function expression — a temporal-dead-zone error in the server sandbox that
// killed /aGTM.js for any config without a Session API (the async path masked
// it, which is why it survived unnoticed). Helper before caller, always.
// ── Build and send response ───────────────────────────────────────────────────
const buildAndSend = function(sessionData) {
  // CMP
  let cmp = data.cmp || '';
  if (!cmp && data.cmp_custom_active) cmp = data.cmp_custom_code || '';

  // Config
  const c = {};
  if (data.gtm) {
    // `gtm_id_match` decides whether the ?id= parameter FILTERS the configured
    // containers or is merely validated. The v1.5 refactor dropped the flag and
    // filtered unconditionally, which broke the field's own promise ("If not
    // checked, all of the following GTM Containers will be fired") and, worse,
    // produced an EMPTY container list for a request without ?id= at all — the
    // library then loads and never injects GTM. Restored to the v1.4 semantics.
    const gtmIdMatch = typeof data.gtm_id_match === 'boolean' ? data.gtm_id_match : false;
    const qp_id = typeof id === 'string' ? id : '';
    if (gtmIdMatch && !qp_id) logToConsole('warn', '✗ ID matching is on but the request carries no ?id= - no container will load');
    const gtm = {};
    for (const v of data.gtm) {
      if (v.gtm_id && (!gtmIdMatch || v.gtm_id === qp_id)) {
        // Same shape as F-173 one table further down, and the same fail-open
        // direction: two rows carrying the same container id used to collapse
        // into the LAST one, the earlier row's settings vanished, and the UI
        // kept showing both. If the surviving row was the one WITHOUT a consent
        // check, the container loaded before any decision — a row the operator
        // wrote to gate it was simply gone. The id column has `isUnique`, but it also accepts a
        // variable (its own help text teaches deriving it from `?id=`), so the
        // UI cannot see a collision that only happens at request time.
        //
        // Decided for v1.5 (F-192): the STRICTER row wins — the one with a
        // consent check — and it wins as a whole row: its URL and its URL
        // parameters apply, nothing of the other row is merged in. Merging
        // would build a container setting nobody wrote. Between two rows of the
        // same strictness the later one wins, as it always did. The dropped row
        // stays visible as a warn line, because the UI keeps showing both.
        const row = {};
        if (!v.gtm_consent) row.noConsent = true;
        // The column accepts a VARIABLE (macrosInSelect), so this value is not
        // limited to the three listed options — it is whatever the variable
        // resolved to at request time. Anything else IS the parameter string:
        // one field carries both the choice and, when it is neither of the
        // three, the value. That is why there is no second column.
        //
        // An UNSET column is deliberately not a parameter string: ''/undefined/
        // false is what an untouched row looks like, and appending something to
        // rows nobody configured would be the opposite of a default. A stored
        // boolean true is the former "yes" and keeps meaning the env parameters.
        let envStr = '';
        const mode = v.gtm_use;
        if (mode === 'env' || mode === true) {
          envStr = envParams;
          // The most common first-setup mistake: the column is set, but the
          // integration snippet does not carry the parameters. Every other
          // failure in here leaves a trace; this one used to be the silent one,
          // and it is the likeliest. `debug`, not `warn` — a setup where the
          // parameters appear only sometimes is legitimate.
          if (!envStr) logToConsole('debug', '✗ URL Parameters is "env" but the request carries none of ' + ENV_KEYS.join('/'));
        }
        else if (mode === 'all') envStr = allParams;
        else if (mode !== 'no' && mode !== false && mode !== '' && typeof mode !== 'undefined' && mode !== null) {
          // A resolved value only counts as a parameter string if it LOOKS like
          // one — it goes verbatim into the address the page loads GTM from, so
          // a variable that returns a container id, a stale "yes" or an error
          // message must not end up there. No "=", no parameters, and the
          // rejection is logged: a renamed variable would otherwise change which
          // environment a container loads without leaving a trace anywhere.
          // "> 1", not "> 0": cand starts with the "&" normParams prepends, so
          // an "=" at index 1 means a parameter with an EMPTY name ("&=value").
          // Caught by the test, not by reading it.
          const cand = normParams(mode);
          // Same budget as the request-derived paths. It ends up in the same
          // URL, so exempting it would have capped the mode nobody should use
          // and left the ones they do use open.
          if (!cand || cand.indexOf('=') < 2) logToConsole('warn', '✗ URL Parameters is neither no/env/all nor a k=v parameter string, ignored', mode);
          else if (cand.length > MAX_PARAM_LEN) logToConsole('warn', '✗ URL Parameters value exceeds ' + MAX_PARAM_LEN + ' chars, ignored');
          else if (claimsOwnParam(cand)) logToConsole('warn', '✗ URL Parameters must not set id, c or l - ignored', mode);
          else envStr = cand;
        }
        if (envStr) row.env = envStr;
        if (v.gtm_url) row.gtmURL = v.gtm_url;
        const prevRow = gtm[v.gtm_id];
        const keepPrevRow = !!prevRow && !prevRow.noConsent && !!row.noConsent;
        if (prevRow) logToConsole('warn', '✗ GTM container listed more than once - the row with a consent check wins as a whole (its URL and parameters), nothing is merged; same strictness: the later row wins. Dropped:', v.gtm_id, keepPrevRow ? 'later row' : 'earlier row');
        if (!keepPrevRow) gtm[v.gtm_id] = row;
      }
    }
    c.gtm = gtm;
  }
  if (data.consent) { for (const v of data.consent) { addConsentCond(c, v.consent_type, v.consent_value); } }
  if (data.ck_consent) { for (const v of data.ck_consent) { addConsentCond(c, v.ck_consent_type, v.ck_consent_value); } }
  logDupCondTypes(c);
  // Opt-out of the consent gate. Only reaches the library as `true`, so a
  // container that never saw this field keeps the safe default (fail-closed on
  // an empty condition table, F-167). Deliberately independent of the table
  // above: it must stay expressible to run no gate at all — that is a valid
  // setup for a container that carries nothing requiring consent — but it has
  // to be said out loud rather than fall out of an empty form.
  if (data.allow_empty_consent_conditions) c.allowEmptyConsentConditions = true;
  if (data.sendConsentEvent) c.sendConsentEvent = true;
  // Opt-out semantics: only an explicit false switches the error capture off,
  // so a container saved before the field existed keeps the library default (F-190).
  if (data.jsErrors === false) c.jsErrors = false;
  if (data.useListener) c.useListener = true;
  if (data.consent_events) c.consent_events = data.consent_events;
  if (data.aPageview) c.aPageview = true;
  if (data.vPageview) c.vPageview = true;
  if (data.vPageviews) c.vPageviews = true;
  if (data.dlStateEvents) c.dlStateEvents = true;
  if (data.gdl) c.gdl = data.gdl;
  if (data.dlOrgPush) c.dlOrgPush = data.dlOrgPush;
  if (typeof c.dlOrgPush !== 'string' || c.dlOrgPush === '-') c.dlOrgPush = '';
  if (data.iframeSupport) c.iframeSupport = true;
  if (data.iframeOrigins) c.iframeOrigins = data.iframeOrigins;
  if (data.nonce) c.nonce = data.nonce;
  // The user-ID cookie requirement, handed to the library so that it can tell
  // the sGTM serving gtm.js whether that requirement is granted (`&uidc=1|0`,
  // aGTM.f.uidc). The GTM Client cannot ask this Client and has no consent of
  // its own on that request. Same fields, same rule as hasRequiredConsent;
  // nothing is sent while no requirement is configured and the
  // no-condition opt-out is off, so the receiver reads its own fail-closed
  // default (missing = not granted). Not under 'never' either: the fields are
  // hidden there, and values left over from an earlier mode would still say
  // "granted". It reports the consent, not this Client's cookie rule.
  if (CFG.cookieMode !== 'never' && (!consentConditionMissing || CFG.cookieNoCondition)) c.uidc = {service: CFG.consentService, purpose: CFG.consentPurpose, vendor: CFG.consentVendor, any: consentConditionMissing && CFG.cookieNoCondition};
  // debug makes the library ignore the opt-out cookie - never hand it a visitor who objected.
  if (data.debug && !optedOut) c.debug = true;
  // Session (pre-populated by sGTM Client; aGTM consumes via cfg.session).
  // aGTM's preset gate requires sid OR a valid consent block OR an attribution
  // object OR a source string — uid alone is ignored, so we don't bother
  // emitting in that case.
  if (sessionData && (sessionData.sid || sessionData.consent || sessionData.attribution || sessionData.source)) {
    c.session = sessionData;
  } else if (CFG.debug) {
    logToConsole('debug', '✗ session: nothing to pass through', sessionData);
  }
  // Bot-check verdict -> aGTM.d.bot. Its own top-level key rather than a field
  // of `session`, because the bot check runs BEFORE and independently of the
  // Session API: a session outage must not drop the verdict, and the verdict
  // must not open aGTM's session preset gate (which drives session_status).
  // botCheckExpose defaults to ON — not for backwards compatibility (nothing
  // published this before, the whole passthrough is new), but because the
  // verdict is the only way to measure anything: under `mark` a switched-off
  // expose makes the check a paid no-op. A tenant who wants filtering WITHOUT
  // telling the page can still uncheck it, and that choice has to exist,
  // because the verdict is a classification of this visitor written into a
  // global object before any consent decision.
  if (!foreignEmbed && botCheckEnabled && CFG.botCheckExpose && botState.verdict && typeof botState.verdict.isBot === 'boolean') c.bot = botState.verdict;
  // Reachable in two clicks and otherwise silent: the check costs an HTTP round
  // trip on every /aGTM.js, blocks nothing and publishes nothing.
  if (botCheckEnabled && botCheckUrl && CFG.botCheckMode === 'mark' && !CFG.botCheckExpose) {
    logToConsole('warn', '\u2717 Bot check: mode=mark with the browser passthrough off - the check runs, blocks nothing and reports nothing');
  }
  // Consent-store endpoint: NOT set server-side. The browser builds the URL
  // at runtime from document.currentScript.src (the URL it actually fetched
  // aGTM.js from) — see the IIFE injected into `config` below. Reason:
  // reverse-proxy setups (e.g. site /rp/tp/aGTM.js → upstream /aGTM.js)
  // strip the path prefix before the request reaches us, so rpath is wrong
  // here. Only the browser knows the real prefix. Standalone integrators
  // (without sGTM Client) set aGTM.c.consent_store_url manually.
  if (CFG.debug) {
    logToConsole('debug', CFG.consentStoreEnabled ? '✓ consent_store_url will be built browser-side from document.currentScript.src' : '✗ consent_store_url disabled by template config');
  }
  if (data.consent_store_enc) c.consent_store_enc = true;
  // session_salt is reused by aGTM for the consent-store POST encryption
  // (consent_store_enc) AND as a fallback for transport_salt.
  if (data.session_salt) { const ss = makeInteger(data.session_salt); if (ss > 0) c.session_salt = ss; }
  // POST Transport
  if (data.transport_url) c.transport_url = data.transport_url;
  if (data.transport_enc) c.transport_enc = true;
  if (data.transport_salt) { const ts = makeInteger(data.transport_salt); if (ts > 0) c.transport_salt = ts; }

  // Wrap config(c) in an IIFE that builds consent_store_url at runtime from
  // document.currentScript.src (the URL the browser actually fetched aGTM.js
  // from). This handles reverse-proxy setups: server sees /aGTM.js but the
  // browser came from /rp/tp/aGTM.js — only the browser knows the real
  // prefix. Builder runs before aGTM.f.config() so the URL is already on
  // aGTM.c.consent_store_url when run_cc fires from the B1 sync trigger.
  const storeUrlBuilder = (CFG.consentStoreEnabled && !foreignEmbed) ? '(function(c){var s=document.currentScript;if(s&&s.src){var i=s.src.lastIndexOf("/aGTM.js");if(i>=0)c.consent_store_url=s.src.substring(0,i)+"' + CONSENT_STORE_PATH + '";}return c;})' : '(function(c){return c;})';
  const config = 'aGTM.f.config(' + storeUrlBuilder + '(' + JSON.stringify(c) + '));';
  // Debug only: uid and sid identify the visitor, and an unconditional line put
  // them into the server log on every request (logging is scoped to all
  // environments) - readable by anyone with log access (Kritiker 2026-10-22, K3).
  if (CFG.debug) logToConsole('debug', '\u2713 aGTM Config built', {uid: sessionData && sessionData.uid, sid: sessionData && sessionData.sid, ret: sessionData && sessionData.ret});

  // aGTM base64 payload (updated by build.sh)
  const agtm = fromBase64('d2luZG93LmFHVE09d2luZG93LmFHVE18fHt9LHdpbmRvdy5hR1RNLmM9d2luZG93LmFHVE0uY3x8e30sd2luZG93LmFHVE0uZD13aW5kb3cuYUdUTS5kfHx7fSx3aW5kb3cuYUdUTS5mPXdpbmRvdy5hR1RNLmZ8fHt9LHdpbmRvdy5hR1RNLmw9d2luZG93LmFHVE0ubHx8W10sd2luZG93LmFHVE0ubj13aW5kb3cuYUdUTS5ufHx7fTt0cnl7YUdUTS5kLm5vbmNlPWFHVE0uZC5ub25jZXx8ZG9jdW1lbnQuY3VycmVudFNjcmlwdCYmZG9jdW1lbnQuY3VycmVudFNjcmlwdC5ub25jZXx8IiJ9Y2F0Y2goZSl7fWFHVE0uZi5wcm9wc2V0PWZ1bmN0aW9uKGUsdCxuKXt0cnl7ZVt0XT1lW3RdfHxufWNhdGNoKGUpe319LGFHVE0uZi5vYmppbml0PWZ1bmN0aW9uKCl7W1thR1RNLmQsInZlcnNpb24iLCIxLjYtcHJlIl0sW2FHVE0uZCwiZiIsW11dLFthR1RNLmQsImNvbmZpZyIsITFdLFthR1RNLmQsImluaXQiLCExXSxbYUdUTS5kLCJkb21fcmVhZHkiLCExXSxbYUdUTS5kLCJwYWdlX3JlYWR5IiwhMV0sW2FHVE0uZCwiaXNfaWZyYW1lIix3aW5kb3cuc2VsZiE9PXdpbmRvdy50b3BdLFthR1RNLmQsImV2X2ZjdF9jdHIiLDBdLFthR1RNLmQsInRpbWVyIix7fV0sW2FHVE0uZCwiZXJyb3JfY291bnRlciIsMF0sW2FHVE0uZCwiZXJyb3JzIixbXV0sW2FHVE0uZCwiZGwiLFtdXSxbYUdUTS5kLCJzZXNzaW9uIix7fV0sW2FHVE0uZCwic2Vzc2lvbl9zdGF0dXMiLCIiXSxbYUdUTS5kLCJib3QiLHt9XSxbYUdUTS5kLCJjb25zZW50X2hhc2giLCIiXSxbYUdUTS5kLCJsYXN0X2NvbnNlbnRfaGFzaCIsIiJdLFthR1RNLmQsImFkV2FpdCIsMF0sW2FHVE0uZCwiYXR0cmlidXRpb24iLHt9XSxbYUdUTS5kLCJpZnJhbWUiLHtjb3VudGVyOntldmVudHM6MH0sb3JpZ2luOiIiLGlmTGlzdGVuOiExLHRvcExpc3RlbjohMSxoYW5kc2hha2U6ITEsdGltZXI6bnVsbH1dLFthR1RNLmQsImxhc3RfdXJsIixsb2NhdGlvbi5ocmVmXSxbYUdUTS5kLCJ1cmxMaXN0ZW5lcl9hY3RpdmUiLCExXSxbYUdUTS5kLCJwYXNzaXZlX3N1cHBvcnRlZCIsbnVsbF0sW2FHVE0uZiwidGwiLHt9XSxbYUdUTS5mLCJkbCIse31dLFthR1RNLmYsInBsIix7fV0sW2FHVE0sImwiLFtdXSxbYUdUTS5uLCJjayIsImNvb2tpZSJdLFthR1RNLm4sInRtIiwiZ29vZ2xldGFnbWFuYWdlciJdLFthR1RNLm4sInRhIiwidGFnYXNzaXN0YW50Lmdvb2dsZSJdXS5mb3JFYWNoKGZ1bmN0aW9uKGUpe2FHVE0uZi5wcm9wc2V0KGVbMF0sZVsxXSxlWzJdKX0pfSxhR1RNLmYub2JqaW5pdCgpLGFHVE0uZi5sb2c9ZnVuY3Rpb24oZSx0KXt2YXIgbj0ib2JqZWN0Ij09dHlwZW9mIHQmJnQ/SlNPTi5wYXJzZShKU09OLnN0cmluZ2lmeSh0KSk6dDthR1RNLmwucHVzaCh7aWQ6ZSx0aW1lc3RhbXA6RGF0ZS5ub3coKSxvYmo6bn0pfSxhR1RNLmYuc3RyY2xlYW49ZnVuY3Rpb24oZSl7cmV0dXJuIHZvaWQgMD09PWV8fCJvYmplY3QiPT10eXBlb2YgZSYmIWU/IiI6KCJzdHJpbmciIT10eXBlb2YgZSYmKGU9ZS50b1N0cmluZygpKSxlLnJlcGxhY2UoL1teYS16w6TDtsO8w59BLVrDhMOWw5wwLTlfLV0vZywiIikpfSxhR1RNLmYuc1N0cmY9ZnVuY3Rpb24oZSl7aWYoIm9iamVjdCIhPXR5cGVvZiBlfHwhZSl7dmFyIHQ9SlNPTi5zdHJpbmdpZnkoe2V2ZW50OiJleGNlcHRpb24iLGVycm1zZzoiRGF0YUxheWVyIEVudHJ5IGlzIG5vIG9iamVjdCIsZXJydHlwZToiREwgRXJyb3IiLG9ial90eXBlOnR5cGVvZiBlLG9ial92YWx1ZTplfSk7cmV0dXJuIGFHVE0uZi5sb2coImUxNiIsSlNPTi5wYXJzZSh0KSksSlNPTi5zdHJpbmdpZnkobnVsbCl9dmFyIG49W107cmV0dXJuIEpTT04uc3RyaW5naWZ5KGUsZnVuY3Rpb24oZSx0KXtpZigib2JqZWN0Ij09dHlwZW9mIHQmJm51bGwhPT10KXtpZigtMSE9PW4uaW5kZXhPZih0KSlyZXR1cm4iW0NpcmN1bGFyXSI7bi5wdXNoKHQpfXJldHVybiB0fSl9LGFHVE0uZi5hbj1mdW5jdGlvbihlLHQsbixhKXtlW3RdPW4uaGFzT3duUHJvcGVydHkodCk/blt0XTphfSxhR1RNLmYuY29uc2VudF9zZXJpYWxpemU9ZnVuY3Rpb24oZSl7aWYoIWV8fCJvYmplY3QiIT10eXBlb2YgZSlyZXR1cm4iIjt2YXIgdD17Z3RtQ29uc2VudDoxLGJsb2NrZWQ6MX0sbj1bXTtmb3IodmFyIGEgaW4gZSllLmhhc093blByb3BlcnR5KGEpJiYhdFthXSYmbi5wdXNoKGEpO24uc29ydCgpO2Zvcih2YXIgbz1bXSxyPTA7cjxuLmxlbmd0aDtyKyspe3ZhciBzPW5bcl0saT1lW3NdOyIiIT09aSYmbnVsbCE9aSYmby5wdXNoKHMrIj0iKygib2JqZWN0Ij09dHlwZW9mIGk/SlNPTi5zdHJpbmdpZnkoaSk6U3RyaW5nKGkpKSl9cmV0dXJuIG8uam9pbigifCIpfSxhR1RNLmYucGFyc2VVcmxQYXJhbXM9ZnVuY3Rpb24oZSl7dmFyIHQ9e307aWYoIWV8fCI/IiE9PWUuY2hhckF0KDApKXJldHVybiB0O2Zvcih2YXIgbj1lLnN1YnN0cmluZygxKS5zcGxpdCgiJiIpLGE9MDthPG4ubGVuZ3RoO2ErKyl7dmFyIG89blthXS5zcGxpdCgiPSIpO2lmKG9bMF0pe3ZhciByLHM7dHJ5e3I9ZGVjb2RlVVJJQ29tcG9uZW50KG9bMF0pfWNhdGNoKGUpe3I9b1swXX1pZihvWzFdKXt2YXIgaT1vWzFdLnJlcGxhY2UoL1wrL2csIiAiKTt0cnl7cz1kZWNvZGVVUklDb21wb25lbnQoaSl9Y2F0Y2goZSl7cz1pfX1lbHNlIHM9IiI7dFtyXT1zfX1yZXR1cm4gdH0sYUdUTS5mLnJlc29sdmVBdHRyaWJ1dGlvbj1mdW5jdGlvbihlKXt2YXIgdD1hR1RNLmYucGFyc2VVcmxQYXJhbXMod2luZG93LmxvY2F0aW9uLnNlYXJjaCksbj0oYUdUTS5kLnNlc3Npb24mJmFHVE0uZC5zZXNzaW9uLmF0dHJpYnV0aW9ufHx7fSlbZV07biYmIm9iamVjdCI9PXR5cGVvZiBufHwobj17fSk7Zm9yKHZhciBhPVsiZ2NsaWQiLCJmYmNsaWQiLCJtc2Nsa2lkIiwidHRjbGlkIiwiZ2JyYWlkIiwid2JyYWlkIl0sbz0iIixyPSIiLHM9MDtzPGEubGVuZ3RoO3MrKyl7dmFyIGk9YVtzXTtpZih0W2ldKXtvPWkscj10W2ldO2JyZWFrfX1yZXR1cm57c291OnQudXRtX3NvdXJjZXx8bi5zb3V8fCIiLGNhbTp0LnV0bV9jYW1wYWlnbnx8bi5jYW18fCIiLG1lZDp0LnV0bV9tZWRpdW18fG4ubWVkfHwiIixjYW1pZDp0LnV0bV9pZHx8bi5jYW1pZHx8IiIsY2xpOnJ8fG4uY2xpfHwiIixjbHA6b3x8bi5jbHB8fCIiLGNsczpvJiZ7Z2NsaWQ6Ikdvb2dsZSBBZHMiLGZiY2xpZDoiTWV0YSIsbXNjbGtpZDoiTWljcm9zb2Z0IEFkcyIsdHRjbGlkOiJUaWtUb2sgQWRzIixnYnJhaWQ6Ikdvb2dsZSBBZHMiLHdicmFpZDoiR29vZ2xlIEFkcyJ9W29dfHxuLmNsc3x8IiIsYWZzOm4uYWZzfHwiIixzcmU6ZG9jdW1lbnQucmVmZXJyZXJ8fG4uc3JlfHwiIixsY3M6bi5sY3N8fCIiLGZzczpuLmZzc3x8IiJ9fSxhR1RNLmYuY29uZmlnPWZ1bmN0aW9uKGUpe2lmKGFHVE0uZC5jb25maWcpImZ1bmN0aW9uIj09dHlwZW9mIGFHVE0uZi5sb2cmJmFHVE0uZi5sb2coImUxIixhR1RNLmMpO2Vsc2UgaWYoZS5kZWJ1Z3x8IWFHVE0uZC5vcHRvdXQmJiFhR1RNLmYub3B0b3V0KCkpe3ZhciB0PWZ1bmN0aW9uKHQsbixhLG8pe2E/YUdUTS5mLmFuKGEsdCxvLG4pOmFHVE0uZi5hbihhR1RNLmMsdCxlLG4pfTtpZih0KCJkZWJ1ZyIsITEpLHQoInBhdGgiLCIiKSx0KCJmaWxlIiwiYUdUTS5qcyIpLHQoImNtcCIsIiIpLGFHVE0uYy5taW49ImJvb2xlYW4iIT10eXBlb2YgZS5taW58fGUubWluLHQoIm5vbmNlIiwiIiksYUdUTS5jLm5vbmNlPWFHVE0uYy5ub25jZXx8YUdUTS5kLm5vbmNlfHwiIix0KCJpZnJhbWVTdXBwb3J0IiwhMSksdCgidlBhZ2V2aWV3cyIsITEpLHQoInZQYWdldmlld3NUaW1lciIsMCksdCgidlBhZ2V2aWV3c0ZhbGxiYWNrIiwhMSksdCgiZ3RtSUQiLCIiKSxlLmd0bSlmb3IodmFyIG4gaW4gZS5ndG0pZS5ndG0uaGFzT3duUHJvcGVydHkobikmJihhR1RNLmMuZ3RtSUQ9YUdUTS5jLmd0bUlEfHxuLGFHVE0uYy5ndG09YUdUTS5jLmd0bXx8e30sYUdUTS5jLmd0bVtuXT1lLmd0bVtuXXx8e30sdCgibm9Db25zZW50IiwhMSxhR1RNLmMuZ3RtW25dLGUuZ3RtW25dKSx0KCJlbnYiLCIiLGFHVE0uYy5ndG1bbl0sZS5ndG1bbl0pLHQoImlkUGFyYW0iLCIiLGFHVE0uYy5ndG1bbl0sZS5ndG1bbl0pLHQoImd0bVVSTCIsIiIsYUdUTS5jLmd0bVtuXSxlLmd0bVtuXSksdCgiZ3RtSlMiLCIiLGFHVE0uYy5ndG1bbl0sZS5ndG1bbl0pKTtpZih0KCJnZGwiLCJkYXRhTGF5ZXIiKSx0KCJndG1QdXJwb3NlcyIsIiIpLHQoImd0bVNlcnZpY2VzIiwiIiksdCgiZ3RtVmVuZG9ycyIsIiIpLHQoImFsbG93RW1wdHlDb25zZW50Q29uZGl0aW9ucyIsITEpLHQoInVpZGMiLG51bGwpLHQoImd0bUF0dHIiLG51bGwpLHQoImRsU2V0Iix7fSksdCgidXNlTGlzdGVuZXIiLCExKSx0KCJkbE9yZ1B1c2giLCIiKSxhR1RNLmMuZGxTdGF0ZUV2ZW50cz0iYm9vbGVhbiI9PXR5cGVvZiBlLmRsU3RhdGVFdmVudHMmJmUuZGxTdGF0ZUV2ZW50cyxhR1RNLmMuYVBhZ2V2aWV3PSJib29sZWFuIj09dHlwZW9mIGUuYVBhZ2V2aWV3JiZlLmFQYWdldmlldyxhR1RNLmMudlBhZ2V2aWV3PSJib29sZWFuIj09dHlwZW9mIGUudlBhZ2V2aWV3JiZlLnZQYWdldmlldyxhR1RNLmMuc2VuZENvbnNlbnRFdmVudD0iYm9vbGVhbiI9PXR5cGVvZiBlLnNlbmRDb25zZW50RXZlbnQmJmUuc2VuZENvbnNlbnRFdmVudCxhR1RNLmMuanNFcnJvcnM9ImJvb2xlYW4iIT10eXBlb2YgZS5qc0Vycm9yc3x8ZS5qc0Vycm9ycyx0KCJjb25zZW50X2V2ZW50cyIsIiIpLGFHVE0uYy5jb25zZW50X2V2ZW50X2F0dHI9YUdUTS5jLmNvbnNlbnRfZXZlbnRfYXR0cnx8e30sInN0cmluZyI9PXR5cGVvZiBhR1RNLmMuY29uc2VudF9ldmVudHMmJmFHVE0uYy5jb25zZW50X2V2ZW50cyl7Zm9yKHZhciBhPWFHVE0uYy5jb25zZW50X2V2ZW50cy5zcGxpdCgiLCIpLG89W10scj0wO3I8YS5sZW5ndGg7cisrKXt2YXIgcz1hW3JdLnJlcGxhY2UoL15ccyt8XHMrJC9nLCIiKTtpZihzKXt2YXIgaT1zLmluZGV4T2YoIlsiKTtpZihpPj0wKXt2YXIgYz1zLnN1YnN0cmluZygwLGkpLGY9cy5zdWJzdHJpbmcoaSsxLHMuaW5kZXhPZigiXSIpKSxkPWYuaW5kZXhPZigiOiIpLE09e307ZD49MD9NW2Yuc3Vic3RyaW5nKDAsZCldPWYuc3Vic3RyaW5nKGQrMSk6TVtmXT0iIixhR1RNLmMuY29uc2VudF9ldmVudF9hdHRyW2NdPU0sby5wdXNoKGMpfWVsc2Ugby5wdXNoKHMpfX1hR1RNLmMuY29uc2VudF9ldmVudHM9by5qb2luKCIsIil9aWYodCgidHJhbnNwb3J0X3VybCIsIiIpLHQoInRyYW5zcG9ydF9lbmMiLCExKSx0KCJ0cmFuc3BvcnRfc2FsdCIsMCksdCgidXNlcl9pZCIsIiIpLHQoInNlc3Npb25fc2FsdCIsMCksdCgiY29uc2VudF9zdG9yZV91cmwiLCIiKSx0KCJjb25zZW50X3N0b3JlX2VuYyIsITEpLHQoImNvbnNlbnRfcG9sbF9tcyIsMmUzKSxlLnNlc3Npb24mJiJvYmplY3QiPT10eXBlb2YgZS5zZXNzaW9uJiYoZS5zZXNzaW9uLnNpZHx8ZS5zZXNzaW9uLmNvbnNlbnR8fGUuc2Vzc2lvbi5hdHRyaWJ1dGlvbnx8ZS5zZXNzaW9uLnNvdXJjZSkpe2FHVE0uZC5zZXNzaW9uPUpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKGUuc2Vzc2lvbikpO3ZhciBUPWUuc2Vzc2lvbi5jb25zZW50O1QmJiJvYmplY3QiPT10eXBlb2YgVCYmITA9PT1ULmhhc1Jlc3BvbnNlJiYic3RyaW5nIj09dHlwZW9mIFQuc2VydmljZXM/KGFHVE0uZC5jb25zZW50PUpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKFQpKSxhR1RNLmQuY29uc2VudF9oYXNoPWFHVE0uZi5jb25zZW50X3NlcmlhbGl6ZShhR1RNLmQuY29uc2VudCksYUdUTS5kLmxhc3RfY29uc2VudF9oYXNoPWFHVE0uZC5jb25zZW50X2hhc2gsYUdUTS5kLnNlc3Npb25fc3RhdHVzPSJwcmVzZXRfd2l0aF9jb25zZW50IixhR1RNLmYubG9nKCJtX3Nlc3Npb25fcHJlc2V0X2NvbnNlbnQiLFQpKTooYUdUTS5kLnNlc3Npb25fc3RhdHVzPSJwcmVzZXQiLGFHVE0uZi5sb2coIm1fc2Vzc2lvbl9wcmVzZXQiLGUuc2Vzc2lvbikpfWlmKGUuYm90JiYib2JqZWN0Ij09dHlwZW9mIGUuYm90JiYiYm9vbGVhbiI9PXR5cGVvZiBlLmJvdC5pc0JvdCYmKGFHVE0uZC5ib3Q9SlNPTi5wYXJzZShhR1RNLmYuc1N0cmYoZS5ib3QpKSxhR1RNLmYubG9nKCJtX2JvdF9wcmVzZXQiLGFHVE0uZC5ib3QpKSxlLmNvbnNlbnQ9ZS5jb25zZW50fHx7fSxhR1RNLmMuY29uc2VudD1hR1RNLmMuY29uc2VudHx8ZS5jb25zZW50LHQoImhhc1Jlc3BvbnNlIiwhMSxhR1RNLmMuY29uc2VudCxlLmNvbnNlbnQpLHQoImZlZWRiYWNrIiwiIixhR1RNLmMuY29uc2VudCxlLmNvbnNlbnQpLHQoInB1cnBvc2VzIiwiIixhR1RNLmMuY29uc2VudCxlLmNvbnNlbnQpLHQoInNlcnZpY2VzIiwiIixhR1RNLmMuY29uc2VudCxlLmNvbnNlbnQpLHQoInZlbmRvcnMiLCIiLGFHVE0uYy5jb25zZW50LGUuY29uc2VudCksdCgiY29uc2VudF9pZCIsIiIsYUdUTS5jLmNvbnNlbnQsZS5jb25zZW50KSx3aW5kb3dbYUdUTS5jLmdkbF09d2luZG93W2FHVE0uYy5nZGxdfHxbXSxhR1RNLmQuY29uc2VudD1hR1RNLmQuY29uc2VudHx8SlNPTi5wYXJzZShhR1RNLmYuc1N0cmYoYUdUTS5jLmNvbnNlbnQpKSwiYm9vbGVhbiIhPXR5cGVvZiBhR1RNLmQuY29uc2VudC5ndG1Db25zZW50JiYoYUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudD0hMSksYUdUTS5kLmNvbmZpZz0hMCxhR1RNLmQuZ3RtTG9hZGVkPVtdLGFHVE0uZC5zZXNzaW9uJiZhR1RNLmQuc2Vzc2lvbi5hdHRyaWJ1dGlvbiYmIm9iamVjdCI9PXR5cGVvZiBhR1RNLmQuc2Vzc2lvbi5hdHRyaWJ1dGlvbilmb3IodmFyIGwgaW4gYUdUTS5kLnNlc3Npb24uYXR0cmlidXRpb24pYUdUTS5kLnNlc3Npb24uYXR0cmlidXRpb24uaGFzT3duUHJvcGVydHkobCkmJihhR1RNLmQuYXR0cmlidXRpb25bbF09YUdUTS5mLnJlc29sdmVBdHRyaWJ1dGlvbihsKSk7ImZ1bmN0aW9uIj09dHlwZW9mIGFHVE0uZi5sb2cmJmFHVE0uZi5sb2coIm0xIixhR1RNLmMpLCEwPT09YUdUTS5kLmNvbnNlbnQuaGFzUmVzcG9uc2UmJiJmdW5jdGlvbiI9PXR5cGVvZiBhR1RNLmYuY2FsbF9jYyYmYUdUTS5mLmNhbGxfY2MoKX19LGFHVE0uZi5sb2FkX2NjPWZ1bmN0aW9uKGUsdCl7dmFyIG49ZG9jdW1lbnQuY3JlYXRlRWxlbWVudCgic2NyaXB0IiksYT1hR1RNLmMucGF0aHx8IiI7YS5sZW5ndGg+MCYmIi8iIT09YS5jaGFyQXQoYS5sZW5ndGgtMSkmJihhKz0iLyIpO3ZhciBvPSJjbXAvY2NfIithR1RNLmYuc3RyY2xlYW4oZSkrKGFHVE0uYy5taW4/Ii5taW4iOiIiKSsiLmpzIjtuLnNyYz1hK28sYUdUTS5jLm5vbmNlJiYobi5ub25jZT1hR1RNLmMubm9uY2UpLG4ub25yZWFkeXN0YXRlY2hhbmdlPW4ub25sb2FkPWZ1bmN0aW9uKCl7bi5yZWFkeVN0YXRlJiYhL2xvYWRlZHxjb21wbGV0ZS8udGVzdChuLnJlYWR5U3RhdGUpfHwiZnVuY3Rpb24iPT10eXBlb2YgdCYmdCgpfSxuLmFzeW5jPSEwLGRvY3VtZW50LmhlYWQuYXBwZW5kQ2hpbGQobil9LGFHVE0uZi5jaGVscD1mdW5jdGlvbihlLHQpe3ZhciBuPSEwO2lmKGUpe2lmKCF0KXJldHVybiExO3ZhciBhPTA7aWYoZS5zcGxpdCgiLCIpLmZvckVhY2goZnVuY3Rpb24oZSl7KGU9ZS50cmltKCkpJiYoYSsrLHQuaW5kZXhPZigiLCIrZSsiLCIpPDAmJihuPSExKSl9KSwhYSlyZXR1cm4hMX1yZXR1cm4gbn0sYUdUTS5mLmV2YWxDb25zPWZ1bmN0aW9uKGUsdCl7dmFyIG49ZnVuY3Rpb24oZSx0KXtyZXR1cm4gZS5ldmVyeShmdW5jdGlvbihlKXtyZXR1cm4gdC5pbmRleE9mKCIsIitlKyIsIik+PTB9KX0sYT0hZS5wdXJwb3Nlcy5sZW5ndGh8fG4oZS5wdXJwb3Nlcyx0LnB1cnBvc2VzKSxvPSFlLnNlcnZpY2VzLmxlbmd0aHx8bihlLnNlcnZpY2VzLHQuc2VydmljZXMpLHI9IWUudmVuZG9ycy5sZW5ndGh8fG4oZS52ZW5kb3JzLHQudmVuZG9ycyk7cmV0dXJuIGEmJm8mJnJ9LGFHVE0uZi5ydW5fY2M9ZnVuY3Rpb24oZSl7aWYoIWFHVE0uZC5jb25maWcpcmV0dXJuIGFHVE0uZi5sb2coImU0IixudWxsKSwhMTtpZigic3RyaW5nIiE9dHlwZW9mIGV8fCJpbml0IiE9PWUmJiJ1cGRhdGUiIT09ZSlyZXR1cm4gYUdUTS5mLmxvZygiZTUiLHthY3Rpb246ZX0pLCExO3ZhciB0PSJpbml0Ij09PWUmJmFHVE0uZC5jb25zZW50JiYiLGFHVE1jb25zZW50LCI9PT1hR1RNLmQuY29uc2VudC5zZXJ2aWNlcztpZigiZnVuY3Rpb24iIT10eXBlb2YgYUdUTS5mLmNvbnNlbnRfY2hlY2spcmV0dXJuIHQmJihhR1RNLmQuY29uc2VudC5ndG1Db25zZW50PSExKSxhR1RNLmYubG9nKCJlMTQiLHthY3Rpb246ZX0pLCExO3ZhciBuPW51bGw7aWYoKCJ1cGRhdGUiPT09ZXx8dCkmJmFHVE0uZC5jb25zZW50KXtuPUpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKGFHVE0uZC5jb25zZW50KSk7dmFyIGE9YUdUTS5kLmNvbnNlbnQ7YS5oYXNSZXNwb25zZT0hMSxhLnNlcnZpY2VzPSIiLGEucHVycG9zZXM9IiIsYS52ZW5kb3JzPSIiLGEuY29uc2VudF9pZD0iIixhLnNlcnZpY2VJRHM9IiIsYS5mZWVkYmFjaz0iIixkZWxldGUgYS5ibG9ja2VkfXZhciBvPSExLHI9bnx8YUdUTS5kLmNvbnNlbnQmJkpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKGFHVE0uZC5jb25zZW50KSk7dHJ5e289YUdUTS5mLmNvbnNlbnRfY2hlY2soZSl9Y2F0Y2godCl7YUdUTS5kLmNvbnNlbnQ9cnx8YUdUTS5kLmNvbnNlbnQsYUdUTS5kLmNjRXJyTG9nZ2VkfHwoYUdUTS5kLmNjRXJyTG9nZ2VkPSEwLGFHVE0uZi5sb2coImVfY29uc2VudF9jaGVjayIse2FjdGlvbjplLG1zZzp0JiZ0Lm1lc3NhZ2V9KSl9aWYoIW8mJihuJiYoYUdUTS5kLmNvbnNlbnQ9biksIXR8fCsrYUdUTS5kLmFkV2FpdDw1KSlyZXR1cm4gdCYmKGFHVE0uZC5jb25zZW50Lmd0bUNvbnNlbnQ9ITEpLGFHVE0uZi5sb2coIm04IixudWxsKSwhMTt3aW5kb3dbYUdUTS5jLmdkbF09d2luZG93W2FHVE0uYy5nZGxdfHxbXTt2YXIgcz0ibm9uZSI9PT1hR1RNLmMuY21wfHxhR1RNLmMuaWZyYW1lU3VwcG9ydCYmYUdUTS5kLmlzX2lmcmFtZTshKCFhR1RNLmMuZ3RtUHVycG9zZXMmJiFhR1RNLmMuZ3RtU2VydmljZXMmJiFhR1RNLmMuZ3RtVmVuZG9ycyl8fHN8fGFHVE0uYy5hbGxvd0VtcHR5Q29uc2VudENvbmRpdGlvbnM/YUdUTS5mLmNoZWxwKGFHVE0uYy5ndG1QdXJwb3NlcyxhR1RNLmQuY29uc2VudC5wdXJwb3NlcykmJmFHVE0uZi5jaGVscChhR1RNLmMuZ3RtU2VydmljZXMsYUdUTS5kLmNvbnNlbnQuc2VydmljZXMpJiZhR1RNLmYuY2hlbHAoYUdUTS5jLmd0bVZlbmRvcnMsYUdUTS5kLmNvbnNlbnQudmVuZG9ycyk/YUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudD0hMDphR1RNLmQuY29uc2VudC5ndG1Db25zZW50PSJib29sZWFuIj09dHlwZW9mIGFHVE0uZC5jb25zZW50LmJsb2NrZWQmJmFHVE0uZC5jb25zZW50LmJsb2NrZWQ6KGFHVE0uZC5jb25zZW50Lmd0bUNvbnNlbnQ9ITEsYUdUTS5kLm5vQ29uZExvZ2dlZHx8KGFHVE0uZC5ub0NvbmRMb2dnZWQ9ITAsYUdUTS5mLmxvZygibV9jb25zZW50X25vX2NvbmRpdGlvbnMiLG51bGwpKSk7dmFyIGk9YUdUTS5mLmNvbnNlbnRfc2VyaWFsaXplKGFHVE0uZC5jb25zZW50KSxjPWkhPT1hR1RNLmQubGFzdF9jb25zZW50X2hhc2g7aWYoYUdUTS5kLmxhc3RfY29uc2VudF9oYXNoPWksInVwZGF0ZSI9PWUmJmMmJihhR1RNLmQuaW5pdHx8YUdUTS5mLmluamVjdCgpLGFHVE0uZi5zZW5kbmF1cyh7ZXZlbnQ6ImFHVE1fY29uc2VudF91cGRhdGUiLGFHVE10czpEYXRlLm5vdygpLGFHVE1jb25zZW50OmFHVE0uZC5jb25zZW50P0pTT04ucGFyc2UoYUdUTS5mLnNTdHJmKGFHVE0uZC5jb25zZW50KSk6e319KSksInVwZGF0ZSI9PT1lJiYhY3x8ImZ1bmN0aW9uIiE9dHlwZW9mIGFHVE0uZi5jb25zZW50X2NhbGxiYWNrfHxhR1RNLmYuY29uc2VudF9jYWxsYmFjayhlKSxhR1RNLmMuY29uc2VudF9zdG9yZV91cmwpe3ZhciBmPWFHVE0uZC5jb25zZW50X3N0b3JlX3RyeTtpZihmJiZmLmhhc2g9PT1pfHwoZj1hR1RNLmQuY29uc2VudF9zdG9yZV90cnk9e2hhc2g6aSxuOjAsYnVzeTohMX0pLGkhPT1hR1RNLmQuY29uc2VudF9oYXNoJiYhZi5idXN5JiZmLm48Myl7Zi5uKys7dmFyIGQ9e307YUdUTS5kLnNlc3Npb24mJmFHVE0uZC5zZXNzaW9uLnVpZCYmKGQudWlkPWFHVE0uZC5zZXNzaW9uLnVpZCksYUdUTS5kLnNlc3Npb24mJmFHVE0uZC5zZXNzaW9uLnNpZCYmKGQuc2lkPWFHVE0uZC5zZXNzaW9uLnNpZCk7dmFyIE09e30sVD17Z3RtQ29uc2VudDoxLGJsb2NrZWQ6MX07Zm9yKHZhciBsIGluIGFHVE0uZC5jb25zZW50KWlmKGFHVE0uZC5jb25zZW50Lmhhc093blByb3BlcnR5KGwpJiYhVFtsXSl7dmFyIEc9YUdUTS5kLmNvbnNlbnRbbF07IiIhPT1HJiZudWxsIT1HJiYoTVtsXT1HKX1kLmNvbnNlbnQ9TTt2YXIgdT0hMD09PWFHVE0uYy5jb25zZW50X3N0b3JlX2VuYyxwPSJudW1iZXIiPT10eXBlb2YgYUdUTS5jLnNlc3Npb25fc2FsdCYmYUdUTS5jLnNlc3Npb25fc2FsdD49MT9hR1RNLmMuc2Vzc2lvbl9zYWx0OjA7YUdUTS5mLmxvZygibV9jb25zZW50X3N0b3JlX3Bvc3QiLHt1cmw6YUdUTS5jLmNvbnNlbnRfc3RvcmVfdXJsLGhhc2g6aX0pO3ZhciBnPWFHVE0uZi54c2VuZChhR1RNLmMuY29uc2VudF9zdG9yZV91cmwsZCx1LHAsITApOyFnJiZmLm4+PTMmJmFHVE0uZi5sb2coImVfY29uc2VudF9zdG9yZV9nYXZlX3VwIix7aGFzaDppfSksZyYmKGYuYnVzeT0hMCxnLm9ucmVhZHlzdGF0ZWNoYW5nZT1mdW5jdGlvbigpe2lmKDQ9PT1nLnJlYWR5U3RhdGUpaWYoZi5idXN5PSExLGcuc3RhdHVzPj0yMDAmJmcuc3RhdHVzPDMwMCl7aWYoYUdUTS5kLmNvbnNlbnRfaGFzaD1pLGFHVE0uZC5zZXNzaW9uX3N0YXR1cz0ic3luY2VkIixhR1RNLmYubG9nKCJtX2NvbnNlbnRfc3RvcmVfc3luY2VkIix7aGFzaDppfSksZy5yZXNwb25zZVRleHQpdHJ5e3ZhciBlPUpTT04ucGFyc2UoZy5yZXNwb25zZVRleHQpO2UmJiJzdHJpbmciPT10eXBlb2YgZS51aWQmJjA9PT1lLnVpZC5pbmRleE9mKCJDLiIpJiZhR1RNLmQuc2Vzc2lvbiYmZS51aWQhPT1hR1RNLmQuc2Vzc2lvbi51aWQmJihhR1RNLmYubG9nKCJtX3VpZF9wcm9tb3RlZCIse29sZDphR1RNLmQuc2Vzc2lvbi51aWQsbmV3OmUudWlkfSksYUdUTS5kLnNlc3Npb24udWlkPWUudWlkKX1jYXRjaChlKXthR1RNLmYubG9nKCJlX2NvbnNlbnRfc3RvcmVfcGFyc2UiLHttc2c6ZS5tZXNzYWdlfSl9fWVsc2V7YUdUTS5mLmxvZygiZV9jb25zZW50X3N0b3JlIix7c3RhdHVzOmcuc3RhdHVzLGF0dGVtcHQ6Zi5ufSk7dmFyIHQ9Zy5zdGF0dXM7KHQ+PTQwMCYmdDw1MDAmJjQwOCE9PXQmJjQyOSE9PXR8fDUwMT09PXQpJiYoZi5uPTMpLGYubj49MyYmYUdUTS5mLmxvZygiZV9jb25zZW50X3N0b3JlX2dhdmVfdXAiLHtoYXNoOml9KX19KX1lbHNlIGk9PT1hR1RNLmQuY29uc2VudF9oYXNoJiYoYUdUTS5kLnNlc3Npb25fc3RhdHVzPSJjb25maXJtZWQiKX1yZXR1cm4gYUdUTS5mLmxvZygibTMiLGFHVE0uZC5jb25zZW50KSwhMH0sYUdUTS5mLmNhbGxfY2M9ZnVuY3Rpb24oKXtyZXR1cm4hKCJmdW5jdGlvbiIhPXR5cGVvZiBhR1RNLmYucnVuX2NjfHwhYUdUTS5mLnJ1bl9jYygiaW5pdCIpKSYmKHZvaWQgMCE9PWFHVE0uZC50aW1lci5jb25zZW50JiYoY2xlYXJJbnRlcnZhbChhR1RNLmQudGltZXIuY29uc2VudCksZGVsZXRlIGFHVE0uZC50aW1lci5jb25zZW50KSwhIWFHVE0uZC5pbml0fHxhR1RNLmYuaW5qZWN0KCkpfSwiZnVuY3Rpb24iIT10eXBlb2YgYUdUTS5mLmNvbnNlbnRfbGlzdGVuZXImJihhR1RNLmYuY29uc2VudF9saXN0ZW5lcj1mdW5jdGlvbigpe2FHVE0uYy51c2VMaXN0ZW5lcnx8KCJmdW5jdGlvbiI9PXR5cGVvZiBhR1RNLmYuY2FsbF9jYyYmYUdUTS5mLmNhbGxfY2MoKT8iZnVuY3Rpb24iPT10eXBlb2YgYUdUTS5mLnN0YXJ0X2NvbnNlbnRfcG9sbCYmYUdUTS5mLnN0YXJ0X2NvbnNlbnRfcG9sbCgpOmFHVE0uZC50aW1lci5jb25zZW50PXNldEludGVydmFsKGZ1bmN0aW9uKCl7YUdUTS5mLmNhbGxfY2MoKSYmImZ1bmN0aW9uIj09dHlwZW9mIGFHVE0uZi5zdGFydF9jb25zZW50X3BvbGwmJmFHVE0uZi5zdGFydF9jb25zZW50X3BvbGwoKX0sNTAwKSl9KSxhR1RNLmYuc3RhcnRfY29uc2VudF9wb2xsPWZ1bmN0aW9uKCl7YUdUTS5jLmNvbnNlbnRfc3RvcmVfdXJsJiYoIm51bWJlciIhPXR5cGVvZiBhR1RNLmMuY29uc2VudF9wb2xsX21zfHxhR1RNLmMuY29uc2VudF9wb2xsX21zPD0wfHxhR1RNLmQudGltZXImJmFHVE0uZC50aW1lci5jb25zZW50X3BvbGx8fChhR1RNLmQudGltZXI9YUdUTS5kLnRpbWVyfHx7fSxhR1RNLmQudGltZXIuY29uc2VudF9wb2xsPXNldEludGVydmFsKGZ1bmN0aW9uKCl7ImZ1bmN0aW9uIj09dHlwZW9mIGFHVE0uZi5ydW5fY2MmJmFHVE0uZi5ydW5fY2MoInVwZGF0ZSIpfSxhR1RNLmMuY29uc2VudF9wb2xsX21zKSkpfSxhR1RNLmYuZ2M9ZnVuY3Rpb24oZSl7aWYoInN0cmluZyIhPXR5cGVvZiBlfHwhZSlyZXR1cm4gbnVsbDt2YXIgdD1lLnJlcGxhY2UoL1suKis/XiR7fSgpfFtcXVxcXS9nLCJcXCQmIiksbj1uZXcgUmVnRXhwKCIoPzpefDtcXHMqKSIrdCsiPShbXjtdKykiKSxhPW51bGw7dHJ5e3ZhciBvPWRvY3VtZW50LHI9bi5leGVjKG9bYUdUTS5uLmNrXSk7ciYmci5sZW5ndGg+MSYmKGE9ZGVjb2RlVVJJQ29tcG9uZW50KHJbMV0pKX1jYXRjaChlKXt9cmV0dXJuIGF9LGFHVE0uZi5zYz1mdW5jdGlvbihlLHQpe2lmKCJzdHJpbmciPT10eXBlb2YgZSYmZSYmdCYmIS9bOz1cc10vLnRlc3QoZSkpdHJ5e2RvY3VtZW50W2FHVE0ubi5ja109ZSsiPSIrZW5jb2RlVVJJQ29tcG9uZW50KHQpKyI7IFNlY3VyZTsgU2FtZVNpdGU9TGF4OyBwYXRoPS8ifWNhdGNoKGUpe319LGFHVE0uZi51cmxQYXJhbT1mdW5jdGlvbihlLHQpe2lmKCJzdHJpbmciIT10eXBlb2YgZXx8IWUpcmV0dXJuIG51bGw7dmFyIG49ZS5yZXBsYWNlKC9bLiorP14ke30oKXxbXF1cXF0vZywiXFwkJiIpLGE9bmV3IFJlZ0V4cCgiWz8mXSIrbisiKD0oW14mI10qKXwmfCN8JCkiKS5leGVjKHQpO3JldHVybiBhJiZhWzJdP2RlY29kZVVSSUNvbXBvbmVudChhWzJdLnJlcGxhY2UoL1wrL2csIiAiKSk6bnVsbH0sYUdUTS5mLm9wdG91dD1mdW5jdGlvbigpe3ZhciBlPWFHVE0uZi51cmxQYXJhbSgiYUdUTW9wdG91dCIsd2luZG93LmxvY2F0aW9uLmhyZWYpLHQ9YUdUTS5mLmdjKCJhR1RNb3B0b3V0Iiksbj13aW5kb3cubG9jYXRpb24uaG9zdG5hbWUuc3BsaXQoIi4iKSxhPWRvY3VtZW50LG89ZnVuY3Rpb24oZSx0LG4pe2FbYUdUTS5uLmNrXT0iYUdUTW9wdG91dD0iK2UrIjsgbWF4LWFnZT0iK3QrKG4/IjsgZG9tYWluPSIrbjoiIikrIjsgcGF0aD0vOyBTZWN1cmU7IFNhbWVTaXRlPUxheCJ9LHI9ZnVuY3Rpb24oZSx0KXt2YXIgYTtmb3IobyhlLDApLGE9MDthPG4ubGVuZ3RoLTE7YSsrKW8oZSwwLG4uc2xpY2UoYSkuam9pbigiLiIpKTtpZih0KXtmb3IoYT1uLmxlbmd0aC0yO2E+PTA7YS0tKWlmKG8oZSx0LG4uc2xpY2UoYSkuam9pbigiLiIpKSxhR1RNLmYuZ2MoImFHVE1vcHRvdXQiKT09PWUpcmV0dXJuO28oZSx0KX19O2lmKCIwIj09PWUpcmV0dXJuIHIoIjAiLDApLCExO3ZhciBzPSIiKzg2NGU1Kk1hdGguZmxvb3IoRGF0ZS5ub3coKS84NjRlNSksaT1lP3M6dCYmIjAiIT09dD8vXlxkezEzfSQvLnRlc3QodCk/dDpzOiIiO2lmKCFpKXJldHVybiExO2Zvcih2YXIgYyBpbiByKGksMzQxMjhlMyksYUdUTSlhR1RNLmhhc093blByb3BlcnR5KGMpJiYiZiIhPT1jJiZkZWxldGUgYUdUTVtjXTtyZXR1cm4gYUdUTS5jPXt9LGFHVE0uZD17fSxhR1RNLmw9W10sYUdUTS5uPXt9LGFHVE0uZi5vYmppbml0KCksYUdUTS5kLm9wdG91dD0hMCwiZnVuY3Rpb24iPT10eXBlb2YgYUdUTS5mLm9wdG91dF9jYWxsYmFjayYmYUdUTS5mLm9wdG91dF9jYWxsYmFjaygpLCEwfSxhR1RNLmYuYUdUTV9ldmVudD1mdW5jdGlvbihlKXsib2JqZWN0IiE9dHlwZW9mIGFHVE0uZC5jb25zZW50JiYoYUdUTS5kLmNvbnNlbnQ9bnVsbCksZXx8KGU9ImFHVE1fZXZlbnQiKTt2YXIgdD17ZXZlbnQ6ZSxhR1RNdHM6RGF0ZS5ub3coKSxhR1RNY29uc2VudDphR1RNLmQuY29uc2VudD9KU09OLnBhcnNlKGFHVE0uZi5zU3RyZihhR1RNLmQuY29uc2VudCkpOnt9fTtyZXR1cm4iYUdUTV9yZWFkeSI9PWUmJih0LmFHVE09e3ZlcnNpb246YUdUTS5kLnZlcnNpb24saXNfaWZyYW1lOmFHVE0uZC5pc19pZnJhbWUsaGFzdHlFdmVudHM6YUdUTS5kLmYsZXJyb3JzOmFHVE0uZC5lcnJvcnN9KSx0fSxhR1RNLmYucHJveHlTdXBwb3J0PWZ1bmN0aW9uKCl7aWYoImZ1bmN0aW9uIiE9dHlwZW9mIFByb3h5KXJldHVybiExO3RyeXtyZXR1cm4gbmV3IFByb3h5KGZ1bmN0aW9uKCl7fSx7YXBwbHk6ZnVuY3Rpb24oKXtyZXR1cm4hMH19KSgpfWNhdGNoKGUpe3JldHVybiExfX0sYUdUTS5mLnVybExpc3RlbmVyPWZ1bmN0aW9uKGUsdCxuKXtpZighYUdUTS5kLnVybExpc3RlbmVyX2FjdGl2ZSl7YUdUTS5kLnVybExpc3RlbmVyX2FjdGl2ZT0hMCwibnVtYmVyIiE9dHlwZW9mIHQmJih0PTUwMCksImJvb2xlYW4iIT10eXBlb2YgbiYmKG49ITEpLGFHVE0uZC5sYXN0X3VybD1hR1RNLmQubGFzdF91cmx8fGFHVE0uZi5nZXRWYWwoImwiLCJocmVmIiksInN0cmluZyI9PXR5cGVvZiBhR1RNLmQubGFzdF91cmwmJmFHVE0uZC5sYXN0X3VybHx8KGFHVE0uZC5sYXN0X3VybD0iIik7dmFyIGE9ZnVuY3Rpb24oKXt2YXIgdD1hR1RNLmYuZ2V0VmFsKCJsIiwiaHJlZiIpfHwiIjtpZih0IT1hR1RNLmQubGFzdF91cmwpeyJzdHJpbmciIT10eXBlb2YgZSYmKGU9InZQYWdldmlldyIpO3ZhciBuPXtldmVudDplfTtuLm9sZFVSTD1hR1RNLmQubGFzdF91cmwsbi5uZXdVUkw9dCxuLm5ld1RpdGxlPWRvY3VtZW50LnRpdGxlLGFHVE0uZi5maXJlKG4pLGFHVE0uZC5sYXN0X3VybD10fX07YUdUTS5mLmV2THN0bigid2luZG93IiwicG9wc3RhdGUiLGEpLGFHVE0uZi5ldkxzdG4oIndpbmRvdyIsImhhc2hjaGFuZ2UiLGEpO3ZhciBvPSExO2lmKGFHVE0uZi5wcm94eVN1cHBvcnQoKSl7dmFyIHI9e2FwcGx5OmZ1bmN0aW9uKGUsdCxuKXt2YXIgbz1lLmFwcGx5KHQsbik7cmV0dXJuIGEoKSxvfX07aGlzdG9yeS5wdXNoU3RhdGU9bmV3IFByb3h5KGhpc3RvcnkucHVzaFN0YXRlLHIpLGhpc3RvcnkucmVwbGFjZVN0YXRlPW5ldyBQcm94eShoaXN0b3J5LnJlcGxhY2VTdGF0ZSxyKSxvPSEwfSh0PjAmJiFvJiZufHx0PjAmJiFuKSYmYUdUTS5mLnRpbWVyKCJ1cmxMaXN0ZW5lciIsYSxudWxsLHQsMCl9fSxhR1RNLmYudWlkYz1mdW5jdGlvbigpe3ZhciBlPWFHVE0uYy51aWRjLHQ9YUdUTS5kLmNvbnNlbnR8fHt9LG49ITE7aWYoIWV8fCJvYmplY3QiIT10eXBlb2YgZSlyZXR1cm4iIjt2YXIgYT1mdW5jdGlvbih0KXtyZXR1cm4ic3RyaW5nIj09dHlwZW9mIGVbdF0/ZVt0XToiIn0sbz1mdW5jdGlvbihlLHQpe3JldHVybiEhKGEoZSkmJnQmJnQuaW5kZXhPZigiLCIrYShlKSsiLCIpPj0wKX07aWYodC5oYXNSZXNwb25zZSYmIixhR1RNY29uc2VudCwiIT10LnNlcnZpY2VzKXt2YXIgcj10LnNlcnZpY2VzLHM9dC5wdXJwb3NlcyxpPXQudmVuZG9ycztuPWEoInNlcnZpY2UiKXx8YSgicHVycG9zZSIpfHxhKCJ2ZW5kb3IiKT9vKCJzZXJ2aWNlIixyKXx8bygicHVycG9zZSIscyl8fG8oInZlbmRvciIsaSk6ITA9PT1lLmFueSYmISEocnx8c3x8aSl9cmV0dXJuIG4/IjEiOiIwIn0sYUdUTS5mLmd0bV9sb2FkPWZ1bmN0aW9uKGUsdCxuLGEsbyxyKXtpZihhR1RNLmQuY29uZmlnKXtpZigib2JqZWN0IiE9dHlwZW9mIGFHVE0uZC5ndG1Mb2FkZWQmJihhR1RNLmQuZ3RtTG9hZGVkPVtdKSxhR1RNLmQuZ3RtTG9hZGVkLmxlbmd0aDwxJiYoYUdUTS5mLnNlbmRuYXVzKGFHVE0uZi5hR1RNX2V2ZW50KCJhR1RNX3JlYWR5IikpLG4mJmFHVE0uZi5zZW5kbmF1cyh7ZXZlbnQ6Imd0bS5qcyIsImd0bS5zdGFydCI6RGF0ZS5ub3coKX0pLGFHVE0uYy5hUGFnZXZpZXcmJmFHVE0uZi5zZW5kbmF1cyh7ZXZlbnQ6ImFQYWdldmlldyIsYUdUTXRzOkRhdGUubm93KCl9KSxhR1RNLmMudlBhZ2V2aWV3JiZhR1RNLmYuc2VuZG5hdXMoe2V2ZW50OiJ2UGFnZXZpZXciLGFHVE10czpEYXRlLm5vdygpfSksYUdUTS5jLnZQYWdldmlld3MmJmFHVE0uZi51cmxMaXN0ZW5lcigidlBhZ2V2aWV3IixhR1RNLmMudlBhZ2V2aWV3c1RpbWVyLGFHVE0uYy52UGFnZXZpZXdzRmFsbGJhY2spKSxhR1RNLmQuY29uc2VudEV2ZW50X2ZpcmVkPSJib29sZWFuIj09dHlwZW9mIGFHVE0uZC5jb25zZW50RXZlbnRfZmlyZWQmJmFHVE0uZC5jb25zZW50RXZlbnRfZmlyZWQsYUdUTS5jLnNlbmRDb25zZW50RXZlbnQmJiFhR1RNLmQuY29uc2VudEV2ZW50X2ZpcmVkJiYib2JqZWN0Ij09dHlwZW9mIGFHVE0uZC5jb25zZW50JiZhR1RNLmQuY29uc2VudC5oYXNSZXNwb25zZSYmKGFHVE0uZi5zZW5kbmF1cyhhR1RNLmYuYUdUTV9ldmVudCgiYUdUTV9jb25zZW50IikpLGFHVE0uZC5jb25zZW50RXZlbnRfZmlyZWQ9ITApLGFHVE0uZC5ndG1Mb2FkZWQucHVzaChufHwibm9fZ3RtX2lkIiksbil7YXx8KGE9ImlkIik7dmFyIHM9ITEsaT1hR1RNLmYuZ2MoImFHVE1kZWJ1ZyIpO2lmKGkmJnBhcnNlSW50KGkpPjAmJihzPSEwKSxzfHxhR1RNLmYudXJsUGFyYW0oImd0bV9kZWJ1ZyIsZG9jdW1lbnQubG9jYXRpb24uaHJlZikmJihzPSEwKSwhcyYmZG9jdW1lbnQucmVmZXJyZXIpe3ZhciBjPXQuY3JlYXRlRWxlbWVudCgiYSIpO2MuaHJlZj1kb2N1bWVudC5yZWZlcnJlcixjLmhvc3RuYW1lPT1hR1RNLm4udGErIi5jb20iJiYocz0hMCl9IWkmJnMmJmFHVE0uZi5zYygiYUdUTWRlYnVnIiwiMSIpO3ZhciBmPXQuY3JlYXRlRWxlbWVudCgic2NyaXB0Iik7aWYoZi5pZD0iYUdUTV90bV8iK24sZi5hc3luYz0hMCwib2JqZWN0Ij09dHlwZW9mIGFHVE0uYy5ndG1BdHRyKWZvcih2YXIgZCBpbiBhR1RNLmMuZ3RtQXR0cilmLnNldEF0dHJpYnV0ZShkLGFHVE0uYy5ndG1BdHRyW2RdKTtpZihhR1RNLmMubm9uY2UmJihmLm5vbmNlPWFHVE0uYy5ub25jZSksci5ndG1KUyYmIXMpZi5pbm5lckhUTUw9YXRvYihyLmd0bUpTKTtlbHNle3ZhciBNPXIuZ3RtVVJMfHwiaHR0cHM6Ly93d3cuIithR1RNLm4udG0rIi5jb20vZ3RtLmpzIixUPXIuZW52fHwiIjtUJiYiJiIhPT1ULmNoYXJBdCgwKSYmKFQ9IiYiK1QpO3ZhciBsPS0xPT09TS5pbmRleE9mKCI/Iik/Ij8iOiImIixHPXIuZ3RtVVJMP2FHVE0uZi51aWRjKCk6IiI7Zi5zcmM9TStsK2ErIj0iK24rIiZsPSIrbytUKyhHPyImdWlkYz0iK0c6IiIpfXZhciB1PXQuZ2V0RWxlbWVudHNCeVRhZ05hbWUoInNjcmlwdCIpWzBdO3UucGFyZW50Tm9kZS5pbnNlcnRCZWZvcmUoZix1KX19ZWxzZSBhR1RNLmYubG9nKCJlNyIsbnVsbCl9LGFHVE0uZi5kb21yZWFkeT1mdW5jdGlvbihlKXt2YXIgdD0hMTthR1RNLmYudk9iKGUpfHwoZT17YU1TRzoiRW1wdHkgRE9NcmVhZHkgZXZlbnQgZmlyZWQuIn0sdD0hMCksZS5ldmVudHx8KGUuZXZlbnQ9ImFET01yZWFkeSIpLGFHVE0uZC5kb21fcmVhZHkmJnR8fCghYUdUTS5jLmRsU3RhdGVFdmVudHMmJnR8fGFHVE0uZi5maXJlKGUpLHQmJihhR1RNLmQuZG9tX3JlYWR5PSEwKSl9LGFHVE0uZi5wYWdlcmVhZHk9ZnVuY3Rpb24oZSl7dmFyIHQ9ITE7YUdUTS5mLnZPYihlKXx8KGU9e2FNU0c6IkVtcHR5IFBBR0VyZWFkeSBldmVudCBmaXJlZC4ifSx0PSEwKSxlLmV2ZW50fHwoZS5ldmVudD0iYVBBR0VyZWFkeSIpLGFHVE0uZC5wYWdlX3JlYWR5JiZ0fHwoIWFHVE0uYy5kbFN0YXRlRXZlbnRzJiZ0fHxhR1RNLmYuZmlyZShlKSx0JiYoYUdUTS5kLnBhZ2VfcmVhZHk9ITApKX0sYUdUTS5mLmluaXRHVE09ZnVuY3Rpb24oZSl7dmFyIHQ9ITE7aWYoIm9iamVjdCI9PXR5cGVvZiBhR1RNLmMuZ3RtJiZhR1RNLmMuZ3RtKWZvcih2YXIgbiBpbiBhR1RNLmMuZ3RtKWFHVE0uYy5ndG0uaGFzT3duUHJvcGVydHkobikmJih0PSEwLCJib29sZWFuIiE9dHlwZW9mIGFHVE0uYy5ndG1bbl0uaGFzTG9hZGVkJiYoYUdUTS5jLmd0bVtuXS5oYXNMb2FkZWQ9ITEpLGFHVE0uYy5ndG1bbl0uaGFzTG9hZGVkfHxlJiYhYUdUTS5jLmd0bVtuXS5ub0NvbnNlbnR8fChhR1RNLmYuZ3RtX2xvYWQod2luZG93LGRvY3VtZW50LG4sYUdUTS5jLmd0bVtuXS5pZFBhcmFtP2FHVE0uYy5ndG1bbl0uaWRQYXJhbToiIixhR1RNLmMuZ2RsLGFHVE0uYy5ndG1bbl0pLGFHVE0uYy5ndG1bbl0uaGFzTG9hZGVkPSEwKSk7dHx8ZXx8YUdUTS5kLmNvbnRhaW5lckxlc3NSdW58fGFHVE0uZC5pc19pZnJhbWV8fChhR1RNLmQuY29udGFpbmVyTGVzc1J1bj0hMCxhR1RNLmYuZ3RtX2xvYWQod2luZG93LGRvY3VtZW50LCIiLCIiLGFHVE0uYy5nZGwse30pKX0sYUdUTS5mLmNoa0RQcmVhZHk9ZnVuY3Rpb24oKXt2YXIgZT1kb2N1bWVudC5yZWFkeVN0YXRlOyJpbnRlcmFjdGl2ZSI9PT1lfHwiY29tcGxldGUiPT09ZT9hR1RNLmYuZG9tcmVhZHkobnVsbCk6YUdUTS5mLmV2THN0bihkb2N1bWVudCwiRE9NQ29udGVudExvYWRlZCIsZnVuY3Rpb24oKXthR1RNLmYuZG9tcmVhZHkobnVsbCl9KSwiY29tcGxldGUiPT09ZT9hR1RNLmYucGFnZXJlYWR5KG51bGwpOmFHVE0uZi5ldkxzdG4od2luZG93LCJsb2FkIixmdW5jdGlvbigpe2FHVE0uZi5wYWdlcmVhZHkobnVsbCl9KX0sYUdUTS5mLmluamVjdD1mdW5jdGlvbigpe2lmKCFhR1RNLmQuY29uZmlnKXJldHVybiBhR1RNLmYubG9nKCJlOCIsbnVsbCksITE7aWYoIm9iamVjdCIhPXR5cGVvZiBhR1RNLmQuY29uc2VudHx8ImJvb2xlYW4iIT10eXBlb2YgYUdUTS5kLmNvbnNlbnQuaGFzUmVzcG9uc2V8fCFhR1RNLmQuY29uc2VudC5oYXNSZXNwb25zZSlyZXR1cm4gYUdUTS5mLmxvZygiZTEzIixudWxsKSwhMTthR1RNLmQuaW5pdHx8KCh3aW5kb3dbYUdUTS5jLmdkbF18fFtdKS5mb3JFYWNoKGZ1bmN0aW9uKGUsdCl7aWYoIm9iamVjdCI9PXR5cGVvZiBlJiZlKXtpZighZS5hR1RNY2hrKXtlLmFHVE1kbD0hMDt2YXIgbj1KU09OLnBhcnNlKGFHVE0uZi5zU3RyZihlKSk7dm9pZCAwIT09blsiZ3RtLnVuaXF1ZUV2ZW50SWQiXSYmZGVsZXRlIG5bImd0bS51bmlxdWVFdmVudElkIl0sYUdUTS5kLmYucHVzaChuKX19ZWxzZSBhR1RNLmYubG9nKCJlMTciLHtvYmpfdHlwZTp0eXBlb2YgZSxvYmpfdmFsdWU6ZSxpbmRleDp0fSksYUdUTS5kLmYucHVzaCh7ZXZlbnQ6ImV4Y2VwdGlvbiIsZXJybXNnOiJEYXRhTGF5ZXIgRW50cnkgaXMgbm8gb2JqZWN0IixlcnJ0eXBlOiJETCBFcnJvciIsb2JqX3R5cGU6dHlwZW9mIGUsb2JqX3ZhbHVlOmV9KX0pLGFHVE0uZC5jb25zZW50Lmd0bUNvbnNlbnQmJihhR1RNLmYuaW5pdEdUTSghMSksYUdUTS5kLmluaXQ9ITApLGFHVE0uZC5pbml0JiZhR1RNLmYuY2hrRFByZWFkeSgpKTtyZXR1cm4iZnVuY3Rpb24iPT10eXBlb2YgYUdUTS5mLmluamVjdF9jYWxsYmFjayYmYUdUTS5mLmluamVjdF9jYWxsYmFjaygpLGFHVE0uZi5sb2coIm02IixudWxsKSwhMH0sYUdUTS5mLmlGcmFtZUZpcmU9ZnVuY3Rpb24oZSl7Im9iamVjdCI9PXR5cGVvZiBlJiZlJiYoYUdUTS5kLmlzX2lmcmFtZSYmInN0cmluZyI9PXR5cGVvZiBlLmV2ZW50JiYvXihhR1RNfGd0bVwufFthdl1ET01yZWFkeXxbYXZdUEFHRXJlYWR5KS8udGVzdChlLmV2ZW50KT9hR1RNLmYuc2VuZG5hdXMoZSk6KGUuYUdUTV9zb3VyY2U9ImlGcmFtZSAiK2RvY3VtZW50LmxvY2F0aW9uLmhvc3RuYW1lLGFHVE0uZC5pZnJhbWUuY291bnRlci5ldmVudHMrKyxlLmlmRXZDdHI9YUdUTS5kLmlmcmFtZS5jb3VudGVyLmV2ZW50cywic3RyaW5nIj09dHlwZW9mIGUuZXZlbnQmJmUuZXZlbnQmJihhR1RNLmQuaWZyYW1lLmNvdW50ZXJbZS5ldmVudF09YUdUTS5kLmlmcmFtZS5jb3VudGVyW2UuZXZlbnRdfHwwLGFHVE0uZC5pZnJhbWUuY291bnRlcltlLmV2ZW50XSsrLGVbImlmRXZDdHJfIitlLmV2ZW50XT1hR1RNLmQuaWZyYW1lLmNvdW50ZXJbZS5ldmVudF0pLGUuYUdUTXRzJiZkZWxldGUgZS5hR1RNdHMsZS5hR1RNcGFyYW1zJiZkZWxldGUgZS5hR1RNcGFyYW1zLGFHVE0uZC5pZnJhbWUub3JpZ2luP3dpbmRvdy50b3AucG9zdE1lc3NhZ2UoZSxhR1RNLmQuaWZyYW1lLm9yaWdpbik6YUdUTS5kLmYucHVzaChlKSkpfSxhR1RNLmYuaWZIYW5kc2hha2U9ZnVuY3Rpb24oKXtpZighYUdUTS5kLmlzX2lmcmFtZSYmIWFHVE0uZC5pZnJhbWUuaGFuZHNoYWtlKXt2YXIgZT1kb2N1bWVudC5nZXRFbGVtZW50c0J5VGFnTmFtZSgiaWZyYW1lIik7aWYoIWUubGVuZ3RoKXJldHVybjtmb3IodmFyIHQ9MDt0PGUubGVuZ3RoO3QrKyl7dmFyIG49ZVt0XTtuJiZuLmNvbnRlbnRXaW5kb3cmJm4uY29udGVudFdpbmRvdy5wb3N0TWVzc2FnZSYmbi5jb250ZW50V2luZG93LnBvc3RNZXNzYWdlKCJhR1RNX1RvcDJpRnJhbWUgSGFuZHNoYWtlIiwiKiIpfWFHVE0uZC5pZnJhbWUuaGFuZHNoYWtlPSEwfX0sYUdUTS5mLmlmSFNsaXN0ZW49ZnVuY3Rpb24oZSl7aWYoYUdUTS5kLmlzX2lmcmFtZSYmZS5zb3VyY2U9PT13aW5kb3cudG9wJiYic3RyaW5nIj09dHlwZW9mIGUuZGF0YSYmImFHVE1fVG9wMmlGcmFtZSBIYW5kc2hha2UiPT1lLmRhdGEpZm9yKGFHVE0uZC5pZnJhbWUub3JpZ2luPWUub3JpZ2luLGFHVE0uZC5pZnJhbWUuaWZMaXN0ZW49ITEsd2luZG93LnJlbW92ZUV2ZW50TGlzdGVuZXIoIm1lc3NhZ2UiLGFHVE0uZi5pZkhTbGlzdGVuLCExKTthR1RNLmQuZi5sZW5ndGg7KXt2YXIgdD1hR1RNLmQuZi5zaGlmdCgpO2FHVE0uZi5pRnJhbWVGaXJlKHQpfX0sYUdUTS5mLnZPYj1mdW5jdGlvbihlKXtpZigib2JqZWN0IiE9dHlwZW9mIGV8fCFlKXJldHVybiExO3RyeXtKU09OLnBhcnNlKEpTT04uc3RyaW5naWZ5KGUpKX1jYXRjaChlKXtyZXR1cm4hMX1yZXR1cm4hMH0sYUdUTS5mLnZTdD1mdW5jdGlvbihlKXt2YXIgdD1BcnJheS5pc0FycmF5KGUpP2U6InN0cmluZyI9PXR5cGVvZiBlP1tlXTpbXTtyZXR1cm4gMCE9PXQubGVuZ3RoJiZ0LmV2ZXJ5KGZ1bmN0aW9uKGUpe3JldHVybiJzdHJpbmciPT10eXBlb2YgZSYmIiIhPT1lfSl9LGFHVE0uZi5wYXNzaXZlU3VwcG9ydGVkPWZ1bmN0aW9uKCl7aWYoImJvb2xlYW4iPT10eXBlb2YgYUdUTS5kLnBhc3NpdmVfc3VwcG9ydGVkKXJldHVybiBhR1RNLmQucGFzc2l2ZV9zdXBwb3J0ZWQ7dmFyIGU9ITE7dHJ5e3ZhciB0PU9iamVjdC5kZWZpbmVQcm9wZXJ0eSh7fSwicGFzc2l2ZSIse2dldDpmdW5jdGlvbigpe3JldHVybiBlPSEwLCEwfX0pLG49ZnVuY3Rpb24oKXt9O3dpbmRvdy5hZGRFdmVudExpc3RlbmVyKCJhR1RNcGFzc2l2ZXRlc3QiLG4sdCksd2luZG93LnJlbW92ZUV2ZW50TGlzdGVuZXIoImFHVE1wYXNzaXZldGVzdCIsbix0KX1jYXRjaCh0KXtlPSExfXJldHVybiBhR1RNLmQucGFzc2l2ZV9zdXBwb3J0ZWQ9ZSxlfSxhR1RNLmYudGhyb3R0bGU9ZnVuY3Rpb24oZSx0KXtpZigiZnVuY3Rpb24iIT10eXBlb2YgZSlyZXR1cm4gZTtpZigibnVtYmVyIiE9dHlwZW9mIHR8fHQ8PTApcmV0dXJuIGU7dmFyIG49MCxhPW51bGwsbz1udWxsLHI9bnVsbDtyZXR1cm4gZnVuY3Rpb24oKXt2YXIgcz1EYXRlLm5vdygpO289dGhpcyxyPWFyZ3VtZW50czt2YXIgaT10LShzLW4pO2k8PTA/KGEmJihjbGVhclRpbWVvdXQoYSksYT1udWxsKSxuPXMsZS5hcHBseShvLHIpKTphfHwoYT1zZXRUaW1lb3V0KGZ1bmN0aW9uKCl7bj1EYXRlLm5vdygpLGE9bnVsbCxlLmFwcGx5KG8scil9LGkpKX19LGFHVE0uZi5ldkxzdG49ZnVuY3Rpb24oZSx0LG4sYSl7aWYoIndpbmRvdyI9PT1lJiYoZT13aW5kb3cpLCJkb2N1bWVudCI9PT1lJiYoZT1kb2N1bWVudCksIm9iamVjdCI9PXR5cGVvZiBlJiZlJiYic3RyaW5nIj09dHlwZW9mIHQmJiJmdW5jdGlvbiI9PXR5cGVvZiBuKXsib2JqZWN0Ij09dHlwZW9mIGEmJmF8fChhPXt9KTt0cnl7aWYoIm1lc3NhZ2UiPT10KWFHVE0uZC5pZnJhbWUudG9wTGlzdGVufHxhR1RNLmQuaXNfaWZyYW1lfHwoYUdUTS5kLmlmcmFtZS50b3BMaXN0ZW49ITAsZS5hZGRFdmVudExpc3RlbmVyKHQsZnVuY3Rpb24oZSl7bih2b2lkIDAhPT1lLmRhdGE/ZS5kYXRhOm51bGwsInN0cmluZyI9PXR5cGVvZiBlLm9yaWdpbj9lLm9yaWdpbjoiIil9KSk7ZWxzZXt2YXIgbz0ibnVtYmVyIj09dHlwZW9mIGEudGhyb3R0bGUmJmEudGhyb3R0bGU+MD9hR1RNLmYudGhyb3R0bGUobixhLnRocm90dGxlKTpuOyEwPT09YS5wYXNzaXZlJiZhR1RNLmYucGFzc2l2ZVN1cHBvcnRlZCgpP2UuYWRkRXZlbnRMaXN0ZW5lcih0LG8se3Bhc3NpdmU6ITB9KTplLmFkZEV2ZW50TGlzdGVuZXIodCxvKX19Y2F0Y2goYSl7YUdUTS5mLmxvZygiZTEyIix7ZXJyb3I6YSxlbDplLGV2OnQsZmN0Om59KX19ZWxzZSBhR1RNLmYubG9nKCJlMTEiLHtlbDplLGV2OnQsZmN0Om59KX0sYUdUTS5mLnJtTHN0bj1mdW5jdGlvbihlLHQsbil7IndpbmRvdyI9PT1lJiYoZT13aW5kb3cpLCJkb2N1bWVudCI9PT1lJiYoZT1kb2N1bWVudCk7dHJ5e2UucmVtb3ZlRXZlbnRMaXN0ZW5lcih0LG4pfWNhdGNoKGUpe319LGFHVE0uZi5nZXRWYWw9ZnVuY3Rpb24oZSx0KXtpZihhR1RNLmYudlN0KFtlLHRdKSYmdC5tYXRjaCgvW2Etel0rL2kpJiYoInAiIT1lfHwib2JqZWN0Ij09dHlwZW9mIHBlcmZvcm1hbmNlJiZwZXJmb3JtYW5jZSkpc3dpdGNoKGUpe2Nhc2UidyI6cmV0dXJuIGFHVE0uZi52T2Iod2luZG93W3RdKT9KU09OLnBhcnNlKGFHVE0uZi5zU3RyZih3aW5kb3dbdF0pKTp3aW5kb3dbdF07Y2FzZSJuIjpyZXR1cm4gYUdUTS5mLnZPYihuYXZpZ2F0b3JbdF0pP0pTT04ucGFyc2UoYUdUTS5mLnNTdHJmKG5hdmlnYXRvclt0XSkpOm5hdmlnYXRvclt0XTtjYXNlImQiOnJldHVybiBkb2N1bWVudFt0XTtjYXNlImwiOnJldHVybiBkb2N1bWVudC5sb2NhdGlvblt0XTtjYXNlImgiOnJldHVybiBkb2N1bWVudC5oZWFkW3RdO2Nhc2UiYiI6cmV0dXJuIGRvY3VtZW50LmJvZHlbdF07Y2FzZSJzIjpyZXR1cm4gZG9jdW1lbnQuZ2V0RWxlbWVudHNCeVRhZ05hbWUoImh0bWwiKVswXS5zY3JvbGxUb3B8fDA7Y2FzZSJtIjpyZXR1cm4gd2luZG93LnNjcmVlblt0XTtjYXNlImMiOnJldHVybiB3aW5kb3cuZ29vZ2xlX3RhZ19kYXRhJiZ3aW5kb3cuZ29vZ2xlX3RhZ19kYXRhLmljcz9KU09OLnBhcnNlKGFHVE0uZi5zU3RyZih3aW5kb3cuZ29vZ2xlX3RhZ19kYXRhLmljcykpOm51bGw7Y2FzZSJwIjpyZXR1cm4ibm93Ij09dD9wZXJmb3JtYW5jZS5ub3coKTpwZXJmb3JtYW5jZVt0XTtkZWZhdWx0OnJldHVybn19LGFHVE0uZi5nZXROb2RlQXR0cj1mdW5jdGlvbihlLHQpe3ZhciBuPWRvY3VtZW50LnF1ZXJ5U2VsZWN0b3IoZSk7cmV0dXJuIG4/bi5nZXRBdHRyaWJ1dGUodCk6bnVsbH0sYUdUTS5mLm5ld05vZGU9ZnVuY3Rpb24oZSx0LG4pe2lmKGFHVE0uZi52U3QoW2UsdF0pJiYib2JqZWN0Ij09dHlwZW9mIG4pe3ZhciBhPWRvY3VtZW50LmNyZWF0ZUVsZW1lbnQoZSksbz1kb2N1bWVudC5xdWVyeVNlbGVjdG9yKHQpO2lmKG8pe2Zvcih2YXIgciBpbiBuKWlmKG4uaGFzT3duUHJvcGVydHkocikpe3ZhciBzPXIuc3BsaXQoIi4iKTsxPT09cy5sZW5ndGg/YS5zZXRBdHRyaWJ1dGUocixuW3JdKTooYVtzWzBdXXx8KGFbc1swXV09e30pLGFbc1swXV1bc1sxXV09bltyXSl9by5hcHBlbmRDaGlsZChhKX19fSxhR1RNLmYuZGVsTm9kZT1mdW5jdGlvbihlKXtpZihhR1RNLmYudlN0KGUpKXt2YXIgdD1kb2N1bWVudC5xdWVyeVNlbGVjdG9yKGUpO3QmJnQucGFyZW50Tm9kZS5yZW1vdmVDaGlsZCh0KX19LGFHVE0uZi5wYWdlaW5mbz1mdW5jdGlvbihlKXt2YXIgdD0wLG49MDtpZigoZT1lfHx7fSkuY291bnRXb3JkcyYmZnVuY3Rpb24gZShuKXtpZigzPT09bi5ub2RlVHlwZSl7dmFyIGE9bi50ZXh0Q29udGVudC50cmltKCk7YSYmKHQrPWEuc3BsaXQoL1xzKy8pLmxlbmd0aCl9ZWxzZSBpZigxPT09bi5ub2RlVHlwZSYmIS9eKHNjcmlwdHxzdHlsZXxub3NjcmlwdCkkL2kudGVzdChuLnRhZ05hbWUpKWZvcih2YXIgbz0wO288bi5jaGlsZE5vZGVzLmxlbmd0aDtvKyspZShuLmNoaWxkTm9kZXNbb10pfShkb2N1bWVudC5ib2R5KSxlLmNvdW50SW1hZ2VzKWZvcih2YXIgYT1kb2N1bWVudC5nZXRFbGVtZW50c0J5VGFnTmFtZSgiaW1nIiksbz0wO288YS5sZW5ndGg7bysrKWFbb10ubmF0dXJhbFdpZHRoPjI1MCYmYVtvXS5uYXR1cmFsSGVpZ2h0PjI1MCYmbisrO3JldHVybnt3b3Jkczp0LGltYWdlczpufX0sYUdUTS5mLmNwTHN0PWZ1bmN0aW9uKGUsdCxuKXt0cnl7ZS5hZGRFdmVudExpc3RlbmVyKHQsZnVuY3Rpb24oZSl7dmFyIHQ7d2luZG93LmdldFNlbGVjdGlvbiYmKHQ9d2luZG93LmdldFNlbGVjdGlvbigpLnRvU3RyaW5nKCkpJiZuKHQpfSl9Y2F0Y2godCl7YUdUTS5mLmxvZygiZTEyIix7ZWxlbWVudDplLGVycm9yOnR9KX19LGFHVE0uZi5lbExzdD1mdW5jdGlvbihlLHQsbil7dHJ5e2UuYWRkRXZlbnRMaXN0ZW5lcih0LGZ1bmN0aW9uKGUpe2Zvcih2YXIgdD10aGlzLnRhZ05hbWUudG9Mb3dlckNhc2UoKSxhPSIiLG89IiIscj1udWxsLHM9bnVsbCxpPTAsYz10aGlzO2MmJmMucGFyZW50RWxlbWVudDspYz1jLnBhcmVudEVsZW1lbnQsIWEmJmMuaWQmJihhPSgic3RyaW5nIj09dHlwZW9mIGMubm9kZU5hbWU/Yy5ub2RlTmFtZS50b0xvd2VyQ2FzZSgpKyI6IjoiIikrYy5pZCksIW8mJmMuZ2V0QXR0cmlidXRlKCJjbGFzcyIpJiYobz0oInN0cmluZyI9PXR5cGVvZiBjLm5vZGVOYW1lP2Mubm9kZU5hbWUudG9Mb3dlckNhc2UoKSsiOiI6IiIpK2MuZ2V0QXR0cmlidXRlKCJjbGFzcyIpKTtpZigiaW5wdXQiPT09dHx8InNlbGVjdCI9PT10fHwidGV4dGFyZWEiPT09dCl7Zm9yKGM9dGhpcztjJiZjLnBhcmVudEVsZW1lbnQmJiJmb3JtIiE9PWMudGFnTmFtZS50b0xvd2VyQ2FzZSgpOyljPWMucGFyZW50RWxlbWVudDsiZm9ybSI9PT1jLnRhZ05hbWUudG9Mb3dlckNhc2UoKSYmKHI9e2lkOmMuaWQsY2xhc3M6Yy5nZXRBdHRyaWJ1dGUoImNsYXNzIiksbmFtZTpjLmdldEF0dHJpYnV0ZSgibmFtZSIpLGFjdGlvbjpjLmFjdGlvbixlbGVtZW50czpjLmVsZW1lbnRzLmxlbmd0aH0scz1BcnJheS5wcm90b3R5cGUuaW5kZXhPZi5jYWxsKGMuZWxlbWVudHMsdGhpcykrMSl9Im9iamVjdCI9PXR5cGVvZiB0aGlzLmVsZW1lbnRzJiYibnVtYmVyIj09dHlwZW9mIHRoaXMuZWxlbWVudHMubGVuZ3RoJiYoaT10aGlzLmVsZW1lbnRzLmxlbmd0aCk7dmFyIGY9e3RhZ05hbWU6dCx0YXJnZXQ6dGhpcy50YXJnZXR8fCIiLHBhcmVudElEOmEscGFyZW50Q2xhc3M6byxpZDp0aGlzLmlkfHwiIixuYW1lOnRoaXMuZ2V0QXR0cmlidXRlKCJuYW1lIil8fCIiLGNsYXNzOnRoaXMuZ2V0QXR0cmlidXRlKCJjbGFzcyIpfHwiIixocmVmOnRoaXMuaHJlZnx8IiIsc3JjOnRoaXMuc3JjfHwiIixhY3Rpb246dGhpcy5hY3Rpb258fCIiLHR5cGU6dGhpcy50eXBlfHwiIixlbGVtZW50czppLHBvc2l0aW9uOnMsZm9ybTpyLGh0bWw6dGhpcy5vdXRlckhUTUw/dGhpcy5vdXRlckhUTUwudG9TdHJpbmcoKToiIix0ZXh0OnRoaXMub3V0ZXJUZXh0P3RoaXMub3V0ZXJUZXh0LnRvU3RyaW5nKCk6IiJ9O2YuaHRtbC5sZW5ndGg+NTEyJiYoZi5odG1sPWYuaHRtbC5zbGljZSgwLDUwOSkrIi4uLiIpLGYudGV4dC5sZW5ndGg+NTEyJiYoZi50ZXh0PWYudGV4dC5zbGljZSgwLDUwOSkrIi4uLiIpLG4oZil9KX1jYXRjaCh0KXthR1RNLmYubG9nKCJlMTIiLHtlbGVtZW50OmUsZXJyb3I6dH0pfX0sYUdUTS5mLmFkZEVsTHN0PWZ1bmN0aW9uKGUsdCxuKXtpZihhR1RNLmYudlN0KFtlLHRdKSYmImZ1bmN0aW9uIj09dHlwZW9mIG4pe3ZhciBhPWRvY3VtZW50LnF1ZXJ5U2VsZWN0b3JBbGwoZSk7Im9iamVjdCI9PXR5cGVvZiBhJiYibnVtYmVyIj09dHlwZW9mIGEubGVuZ3RoJiYwIT1hLmxlbmd0aCYmYS5mb3JFYWNoKGZ1bmN0aW9uKGUpe2lmKCJjb3B5Ij09PXQpYUdUTS5mLmNwTHN0KGUsdCxuKTtlbHNlIGFHVE0uZi5lbExzdChlLHQsbil9KX19LGFHVE0uZi5vYnNlcnZlcj1mdW5jdGlvbihlLHQsbil7aWYoYUdUTS5mLnZTdChbZSx0XSkmJiJmdW5jdGlvbiI9PXR5cGVvZiBuKXtuZXcgTXV0YXRpb25PYnNlcnZlcihmdW5jdGlvbihhKXthLmZvckVhY2goZnVuY3Rpb24oYSl7ImNoaWxkTGlzdCI9PT1hLnR5cGUmJmEuYWRkZWROb2Rlcy5sZW5ndGgmJkFycmF5LnByb3RvdHlwZS5mb3JFYWNoLmNhbGwoYS5hZGRlZE5vZGVzLGZ1bmN0aW9uKGEpe2lmKDE9PT1hLm5vZGVUeXBlJiYic3RyaW5nIj09dHlwZW9mIGEudGFnTmFtZSYmYS50YWdOYW1lLnRvTG93ZXJDYXNlKCk9PT1lLnRvTG93ZXJDYXNlKCkmJmFHVE0uZi5lbExzdChhLHQsbiksMT09PWEubm9kZVR5cGUmJmEucXVlcnlTZWxlY3RvckFsbCl7dmFyIG89YS5xdWVyeVNlbGVjdG9yQWxsKGUudG9Mb3dlckNhc2UoKSk7QXJyYXkucHJvdG90eXBlLmZvckVhY2guY2FsbChvLGZ1bmN0aW9uKGUpe2FHVE0uZi5lbExzdChlLHQsbil9KX19KX0pfSkub2JzZXJ2ZShkb2N1bWVudC5ib2R5LHtjaGlsZExpc3Q6ITAsc3VidHJlZTohMCxhdHRyaWJ1dGVzOiExfSl9fSxhR1RNLmYuclRlc3Q9ZnVuY3Rpb24oZSx0KXtyZXR1cm4gYUdUTS5mLnZTdChbZSx0XSkmJm5ldyBSZWdFeHAodCwiaSIpLnRlc3QoZSl9LGFHVE0uZi5yTWF0Y2g9ZnVuY3Rpb24oZSx0KXtyZXR1cm4gZS5tYXRjaChuZXcgUmVnRXhwKHQpKX0sYUdUTS5mLnJSZXBsYWNlPWZ1bmN0aW9uKGUsdCxuKXtyZXR1cm4gYUdUTS5mLnZTdChbZSx0LG5dKT9lLnJlcGxhY2UobmV3IFJlZ0V4cCh0LCJnaSIpLG4pOmV9LGFHVE0uZi5pc0lGcmFtZT1mdW5jdGlvbigpe3JldHVybiB3aW5kb3cuc2VsZiE9PXdpbmRvdy50b3B9LGFHVE0uZi5qc2Vycm9ycz1mdW5jdGlvbigpe2FHVE0uZi5ldkxzdG4od2luZG93LCJlcnJvciIsZnVuY3Rpb24oZSl7aWYobnVsbCE9PWUpe3ZhciB0PSJzdHJpbmciPT10eXBlb2YgZS5tZXNzYWdlP2UubWVzc2FnZToiIixuPSJzdHJpbmciPT10eXBlb2YgZS5maWxlbmFtZT9lLmZpbGVuYW1lOiIiO2lmKCJzY3JpcHQgZXJyb3IuIj09dC50b0xvd2VyQ2FzZSgpKXtpZighbilyZXR1cm47dD10LnJlcGxhY2UoIi4iLCI6IikrIiBlcnJvciBmcm9tIG90aGVyIGRvbWFpbi4ifW4mJih0Kz0iIHwgZmlsZTogIituKTt2YXIgYT1hR1RNLmYuc3RyY2xlYW4oZS5saW5lbm8pOyIwIj09YSYmKGE9IiIpLGEmJih0Kz0iIHwgbGluZTogIithKTt2YXIgbz1hR1RNLmYuc3RyY2xlYW4oZS5jb2xubyk7IjAiPT1vJiYobz0iIiksbyYmKHQrPSIgfCBjb2w6ICIrbyksYUdUTS5kLmVycm9ycy5wdXNoKHQpO3ZhciByPSIiO3RyeXtyPW5hdmlnYXRvci5hcHBDb2RlTmFtZSsiIHwgIituYXZpZ2F0b3IuYXBwTmFtZSsiIHwgIituYXZpZ2F0b3IuYXBwVmVyc2lvbisiIHwgIituYXZpZ2F0b3IucGxhdGZvcm19Y2F0Y2goZSl7fWlmKGFHVE0uZC5lcnJvcl9jb3VudGVyKys+PTEwMClyZXR1cm47YUdUTS5kLmVycm9yX2NvdW50ZXI8PTUmJmFHVE0uZi5maXJlKHtldmVudDoiZXhjZXB0aW9uIixlcnJtc2c6dCxicm93c2VyOnIsZXJydHlwZToiSlMgRXJyb3IiLHRpbWVzdGFtcDpEYXRlLm5vdygpLGVycmN0OmFHVE0uZC5lcnJvcl9jb3VudGVyLGV2ZW50TW9kZWw6bnVsbH0pfX0pfSxhR1RNLmYudGltZXJma3Q9ZnVuY3Rpb24oZSl7dmFyIHQ9SlNPTi5wYXJzZShhR1RNLmYuc1N0cmYoZSkpO3QudGltZXJfbXM9MSp0LnRpbWVyX21zLHQudGltZXJfY3QrKyx0LnRpbWVyX3RtPXQudGltZXJfbXMqdC50aW1lcl9jdCx0LnRpbWVyX3NjPXBhcnNlRmxvYXQoKHQudGltZXJfdG0vMWUzKS50b0ZpeGVkKDMpKSx0LmV2ZW50PXQuZXZlbnR8fCJ0aW1lciIsLTEhPT10LmV2ZW50LmluZGV4T2YoIltzXSIpJiYodC5ldmVudD10LmV2ZW50LnJlcGxhY2UoIltzXSIsdC50aW1lcl9zYy50b1N0cmluZygpKSksdC5ldmVudE1vZGVsPW51bGwsYUdUTS5mLmZpcmUodCl9LGFHVE0uZi50aW1lcj1mdW5jdGlvbihlLHQsbixhLG8pe2lmKCFlJiYib2JqZWN0Ij09dHlwZW9mIG4mJm4mJiJzdHJpbmciPT10eXBlb2Ygbi5ldmVudCYmKGU9bi5ldmVudCksZT1lfHwidGltZXIiLGUrPSJfIitEYXRlLm5vdygpLnRvU3RyaW5nKCkrIl8iK01hdGguZmxvb3IoOTk5OTk5Kk1hdGgucmFuZG9tKCkrMSkudG9TdHJpbmcoKSxhR1RNLmYuc3RvcHRpbWVyKGUpLCJvYmplY3QiPT10eXBlb2YgbiYmbil2YXIgcj1KU09OLnBhcnNlKGFHVE0uZi5zU3RyZihuKSk7ZWxzZSByPXt9O3IudGltZXJfbm09ZSxyLnRpbWVyX21zPWEsci50aW1lcl9ycD1vLHIudGltZXJfY3Q9MCxyLmlkPTE9PT1yLnRpbWVyX3JwP3NldFRpbWVvdXQoZnVuY3Rpb24oKXt0P3Qocik6YUdUTS5mLnRpbWVyZmt0KHIpfSxhKTpzZXRJbnRlcnZhbChmdW5jdGlvbigpe3Q/dChyKTphR1RNLmYudGltZXJma3Qociksci50aW1lcl9jdCsrLHIudGltZXJfcnA+MCYmci50aW1lcl9jdD49ci50aW1lcl9ycCYmYUdUTS5mLnN0b3B0aW1lcihyLnRpbWVyX25tKX0sYSksYUdUTS5kLnRpbWVyW2VdPXJ9LGFHVE0uZi5zdG9wdGltZXI9ZnVuY3Rpb24oZSl7aWYoIm9iamVjdCIhPXR5cGVvZiBhR1RNLmQudGltZXImJihhR1RNLmQudGltZXI9e30pLCJvYmplY3QiPT10eXBlb2YgYUdUTS5kLnRpbWVyW2VdKXt2YXIgdD1hR1RNLmQudGltZXJbZV07MT09PXQudGltZXJfcnA/Y2xlYXJUaW1lb3V0KHQuaWQpOmNsZWFySW50ZXJ2YWwodC5pZCksZGVsZXRlIGFHVE0uZC50aW1lcltlXX19LGFHVE0uZi5kbHJlcGVhdD1mdW5jdGlvbihlKXtpZigib2JqZWN0Ij09dHlwZW9mIGUmJmUmJiFhR1RNLmQuZGxyZXBlYXREb25lKXt2YXIgdD1mdW5jdGlvbih0LG4pe2UuZGVidWcmJiJvYmplY3QiPT10eXBlb2Ygd2luZG93LmNvbnNvbGUmJndpbmRvdy5jb25zb2xlLmxvZyYmd2luZG93LmNvbnNvbGUubG9nKCJhR1RNIGRscmVwZWF0OiAiK3Qsbil9LG49ZnVuY3Rpb24oKXtyZXR1cm4ibGl2ZSI9PWUuc291cmNlP3dpbmRvd1thR1RNLmMuZ2RsXXx8W106ImRsIj09ZS5zb3VyY2U/YUdUTS5kLmRsfHxbXTphR1RNLmQuZnx8W119LGE9ZnVuY3Rpb24oZSx0KXtmb3IodmFyIG49ZS5zcGxpdCgiLCIpLGE9MDthPG4ubGVuZ3RoO2ErKyl7dmFyIG89blthXS5yZXBsYWNlKC9eXHMrfFxzKyQvZywiIik7aWYobyl7dmFyIHI9by5yZXBsYWNlKC9bLiorP14ke30oKXxbXF1cXF0vZywiXFwkJiIpLnJlcGxhY2UoL1xcXCovZywiLioiKTt0cnl7aWYobmV3IFJlZ0V4cCgiXiIrcisiJCIsImkiKS50ZXN0KHQpKXJldHVybiEwfWNhdGNoKGUpe319fXJldHVybiExfSxvPWZ1bmN0aW9uKGUpe2lmKCFlKXJldHVybiBudWxsO3ZhciB0PWUuaW5kZXhPZigiWyIpO2lmKHQ8MClyZXR1cm57ZXY6ZSxhdHRyOm51bGwsdmFsOm51bGx9O3ZhciBuPWUuaW5kZXhPZigiXSIpO2lmKG48dHx8IWUuc3Vic3RyaW5nKDAsdCkpcmV0dXJuIG51bGw7aWYobisxIT09ZS5sZW5ndGgpcmV0dXJuIG51bGw7dmFyIGE9ZS5zdWJzdHJpbmcodCsxLG4pLG89YS5pbmRleE9mKCI6Iikscj1vPj0wP2Euc3Vic3RyaW5nKDAsbyk6YTtyZXR1cm4gcj97ZXY6ZS5zdWJzdHJpbmcoMCx0KSxhdHRyOnIsdmFsOm8+PTA/YS5zdWJzdHJpbmcobysxKTpudWxsfTpudWxsfSxyPWZ1bmN0aW9uKGUpe3JldHVybiBlLnJlcGxhY2UoL15ccyt8XHMrJC9nLCIiKX0scz1bXTtpZihlLmdhdGVFdmVudHMpZm9yKHZhciBpPWUuZ2F0ZUV2ZW50cy5zcGxpdCgiLCIpLGM9MDtjPGkubGVuZ3RoO2MrKyl7dmFyIGY9cihpW2NdKTtpZihmKXt2YXIgZD1mLmluZGV4T2YoIj9pZj0iKTtpZihkPDApcy5wdXNoKHtuYW1lOmYsY29uZDpudWxsfSk7ZWxzZXt2YXIgTT1yKGYuc3Vic3RyaW5nKDAsZCkpO2lmKE0pe3ZhciBUPW8ocihmLnN1YnN0cmluZyhkKzQpKSk7VHx8dCgiaW52YWxpZCA/aWY9IHByZWRpY2F0ZSwgZ2F0ZSB0cmVhdGVkIGFzIHVuY29uZGl0aW9uYWw6ICIrZikscy5wdXNoKHtuYW1lOk0sY29uZDpUfSl9ZWxzZSB0KCJnYXRlIHRva2VuIHdpdGggZW1wdHkgbmFtZSBiZWZvcmUgP2lmPSwgc2tpcHBlZDogIitmKX19fXZhciBsPWZ1bmN0aW9uKGUsdCl7Zm9yKHZhciBuPTA7bjxlLmxlbmd0aDtuKyspaWYoZVtuXSYmZVtuXS5ldmVudD09PXQpcmV0dXJuITA7cmV0dXJuITF9LEc9ZnVuY3Rpb24oZSx0KXtmb3IodmFyIG49ITEsYT0wO2E8ZS5sZW5ndGg7YSsrKXt2YXIgbz1lW2FdO2lmKG8mJm8uZXZlbnQ9PT10LmV2KXtpZihuPSEwLG51bGw9PXQuYXR0cilyZXR1cm4gMTt2YXIgcj1vW3QuYXR0cl07aWYobnVsbD09dC52YWwpe2lmKG51bGwhPXImJiIiIT09cilyZXR1cm4gMX1lbHNlIGlmKFN0cmluZyhyKT09PXQudmFsKXJldHVybiAxfX1yZXR1cm4gbj8wOi0xfSx1PWZ1bmN0aW9uKGUpe2Zvcih2YXIgdD0wO3Q8cy5sZW5ndGg7dCsrKXt2YXIgbj1zW3RdO2lmKG4uY29uZCl7dmFyIGE9RyhlLG4uY29uZCk7aWYoMD09PWEpY29udGludWU7aWYoLTE9PT1hKXJldHVybiExfWlmKCFsKGUsbi5uYW1lKSlyZXR1cm4hMX1yZXR1cm4hMH0scD1mdW5jdGlvbih0KXtpZigib2JqZWN0IiE9dHlwZW9mIHR8fCF0KXJldHVybiExO2lmKCEwPT09dC5hR1RNcmVwZWF0ZWQpcmV0dXJuITE7aWYoITA9PT10LmFHVE1kbCl7aWYoIWUuZ3RtRmlyZWQpcmV0dXJuITF9ZWxzZSBpZighZS5hZ3RtRmlyZWQpcmV0dXJuITE7cmV0dXJuKCJzdHJpbmciIT10eXBlb2YgdC5ldmVudHx8MCE9PXQuZXZlbnQuaW5kZXhPZigiYUdUTSIpKSYmKCgic3RyaW5nIj09dHlwZW9mIHQuZXZlbnR8fCJzdHJpbmciIT10eXBlb2YgdC50eXBlfHwib2JqZWN0IiE9dHlwZW9mIHQuZmxhZ3N8fCF0LmZsYWdzfHwhdC5mbGFncy5lbmFibGVVbnRhZ2dlZFBhZ2VSZXBvcnRpbmcpJiYoISghZS5ndG1FdmVudHMmJiJzdHJpbmciPT10eXBlb2YgdC5ldmVudCYmL15ndG1cLihzdGFydHxpbml0X2NvbnNlbnR8aW5pdHxqc3xkb218bG9hZCkkL2kudGVzdCh0LmV2ZW50KSkmJighKGUud2hpdGVsaXN0JiYic3RyaW5nIj09dHlwZW9mIHQuZXZlbnQmJiFhKGUud2hpdGVsaXN0LHQuZXZlbnQpKSYmKCghZS5ibGFja2xpc3R8fCJzdHJpbmciIT10eXBlb2YgdC5ldmVudHx8IWEoZS5ibGFja2xpc3QsdC5ldmVudCkpJiYhKCFlLm1lc3NhZ2VzJiYic3RyaW5nIiE9dHlwZW9mIHQuZXZlbnQpKSkpKX0sZz1mdW5jdGlvbihhKXthR1RNLmQuZGxyZXBlYXREb25lPSEwO2Zvcih2YXIgbz1uKCkscj1vJiYibnVtYmVyIj09dHlwZW9mIG8ubGVuZ3RoP28ubGVuZ3RoOjAsaT0ib2JqZWN0Ij09dHlwZW9mIGFHVE0uZC5jb25zZW50JiZhR1RNLmQuY29uc2VudCYmYUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudCxjPTAsZj1lLm1heEV2ZW50c3x8MCxkPTAsTT0wO008cjtNKyspaWYocChvW01dKSl7aWYoZiYmYz49ZilicmVhaztjKys7dmFyIFQ9SlNPTi5wYXJzZShhR1RNLmYuc1N0cmYob1tNXSkpO2lmKGUuY2xlYXJFY29tJiZpJiZ2b2lkIDAhPT1ULmVjb21tZXJjZSYmYUdUTS5mLmZpcmUoe2Vjb21tZXJjZTpudWxsLGFHVE1yZXBlYXRlZDohMH0pLGRlbGV0ZSBULmFHVE10cyxkZWxldGUgVC5hR1RNcGFyYW1zLGRlbGV0ZSBULmV2ZW50TW9kZWwsZGVsZXRlIFRbImd0bS51bmlxdWVFdmVudElkIl0sVC5hR1RNcmVwZWF0ZWQ9ITAsZS5hZGRwYXJhbWV0ZXImJmUuYWRkcGFyYW1ldGVyLmxlbmd0aClmb3IodmFyIHU9MDt1PGUuYWRkcGFyYW1ldGVyLmxlbmd0aDt1KyspZS5hZGRwYXJhbWV0ZXJbdV0mJmUuYWRkcGFyYW1ldGVyW3VdLnBrZXkmJihUW2UuYWRkcGFyYW1ldGVyW3VdLnBrZXldPWUuYWRkcGFyYW1ldGVyW3VdLnB2YWx1ZSk7YUdUTS5mLmZpcmUoVCksZCsrfXZhciBnPWE/IiI6ZnVuY3Rpb24oZSl7Zm9yKHZhciB0PVtdLG49MDtuPHMubGVuZ3RoO24rKyl7dmFyIGE9c1tuXTtpZihhLmNvbmQpe3ZhciBvPUcoZSxhLmNvbmQpO2lmKDA9PT1vKWNvbnRpbnVlO2lmKC0xPT09byl7dC5wdXNoKGEuY29uZC5ldik7Y29udGludWV9fWwoZSxhLm5hbWUpfHx0LnB1c2goYS5uYW1lKX1yZXR1cm4gdH0obykuam9pbigiLCIpOyFhJiZlLmZhbGxiYWNrRXZlbnQmJmQ+MCYmYUdUTS5mLmZpcmUoe2V2ZW50OiJhR1RNX3JlcGVhdF9mYWxsYmFjayIsYUdUTXJlcGVhdENvdW50OmQsYUdUTXJlcGVhdFNvdXJjZTplLnNvdXJjZSxhR1RNcmVwZWF0TWlzc2luZzpnLGFHVE1yZXBlYXRXYWl0ZWQ6dn0pLHQoInJlcGxheWVkICIrZCsiIGV2ZW50KHMpLCBlbnJpY2hlZD0iKyhhPyJ5ZXMiOiJubyhmYWxsYmFjaykiKSsoYT8iIjoiLCBtaXNzaW5nPSIrZykpfTtpZih0KCJzdGFydCIsZSksIWFHVE0uZC5kbHJlcGVhdFBvbGxpbmcpaWYodShuKCkpKWcoITApO2Vsc2V7YUdUTS5kLmRscmVwZWF0UG9sbGluZz0hMCxhR1RNLmQuZGxyZXBlYXRHYXRlPWUuZ2F0ZUV2ZW50c3x8IiI7dmFyIG09Im51bWJlciI9PXR5cGVvZiBlLnBvbGxNcyYmZS5wb2xsTXM+PTUwP2UucG9sbE1zOjMwMCx2PSJudW1iZXIiPT10eXBlb2YgZS50aW1lb3V0TXMmJmUudGltZW91dE1zPjA/ZS50aW1lb3V0TXM6MCx5PXY+MD92OjNlNCxfPTAsaD1zZXRJbnRlcnZhbChmdW5jdGlvbigpe2lmKGFHVE0uZC5kbHJlcGVhdERvbmUpY2xlYXJJbnRlcnZhbChoKTtlbHNle2lmKHUobigpKSlyZXR1cm4gY2xlYXJJbnRlcnZhbChoKSx2b2lkIGcoITApOyhfKz1tKT49eSYmKGNsZWFySW50ZXJ2YWwoaCksdj4wP2coITEpOihhR1RNLmQuZGxyZXBlYXRQb2xsaW5nPSExLHQoImdhdGUgbmV2ZXIgc2F0aXNmaWVkIHdpdGhpbiBjYXAgYW5kIG5vIGZhbGxiYWNrIC0gbm90aGluZyByZXBlYXRlZDsgcG9sbGluZyByZWxlYXNlZCBmb3IgYSBsYXRlciBjYWxsIikpKX19LG0pfX19LGFHVE0uZi5pbml0PWZ1bmN0aW9uKCl7YUdUTS5kLmNvbmZpZ3x8YUdUTS5mLmNvbmZpZyhhR1RNLmMpLGFHVE0uZC5jb25maWcmJihhR1RNLmMuaWZyYW1lU3VwcG9ydCYmYUdUTS5kLmlzX2lmcmFtZT8oYUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudD0hMCxhR1RNLmQuY29uc2VudC5oYXNSZXNwb25zZT0hMCxhR1RNLmQuY29uc2VudC5mZWVkYmFjaz0iUGFnZSBpcyBpRnJhbWUiLGFHVE0uZC5pZnJhbWUuaWZMaXN0ZW58fChhR1RNLmQuaWZyYW1lLmlmTGlzdGVuPSEwLHdpbmRvdy5hZGRFdmVudExpc3RlbmVyKCJtZXNzYWdlIixhR1RNLmYuaWZIU2xpc3RlbikpLGFHVE0uZC5pbml0fHxhR1RNLmYuaW5qZWN0KCkpOiJzdHJpbmciPT10eXBlb2YgYUdUTS5jLmNtcCYmYUdUTS5jLmNtcD8ibm9uZSI9PWFHVE0uYy5jbXA/KGFHVE0uZC5jb25zZW50PXtndG1Db25zZW50OiEwLGhhc1Jlc3BvbnNlOiEwLGZlZWRiYWNrOiJObyBDb25zZW50IENoZWNrIGNvbmZpZ3VyZWQifSxhR1RNLmYuaW5qZWN0KCkpOihhR1RNLmYubG9hZF9jYyhhR1RNLmMuY21wLGFHVE0uZi5jb25zZW50X2xpc3RlbmVyKSxhR1RNLmYuaW5pdEdUTSghMCkpOihhR1RNLmYuY29uc2VudF9saXN0ZW5lcigpLGFHVE0uZi5pbml0R1RNKCEwKSksYUdUTS5jLmpzRXJyb3JzJiZhR1RNLmYuanNlcnJvcnMoKSl9LGFHVE0uZi5lbmM9ZnVuY3Rpb24oZSx0KXt2YXIgbj10JTYzKzEsYT1idG9hKHVuZXNjYXBlKGVuY29kZVVSSUNvbXBvbmVudChlKSkpLG89MDsiPSI9PT1hLmNoYXJBdChhLmxlbmd0aC0xKSYmbysrLCI9Ij09PWEuY2hhckF0KGEubGVuZ3RoLTIpJiZvKyssYT1hLnNsaWNlKDAsYS5sZW5ndGgtbyk7Zm9yKHZhciByPTE9PT1vPyJ+IjoyPT09bz8ifn4iOiIiLHM9IiIsaT0wO2k8YS5sZW5ndGg7aSsrKXt2YXIgYz0iQUJDREVGR0hJSktMTU5PUFFSU1RVVldYWVphYmNkZWZnaGlqa2xtbm9wcXJzdHV2d3h5ejAxMjM0NTY3ODkrLyIuaW5kZXhPZihhLmNoYXJBdChpKSk7cys9YzwwP2EuY2hhckF0KGkpOiJBQkNERUZHSElKS0xNTk9QUVJTVFVWV1hZWmFiY2RlZmdoaWprbG1ub3BxcnN0dXZ3eHl6MDEyMzQ1Njc4OS1fIi5jaGFyQXQoKGMrbiklNjQpfXJldHVybiBvP3Muc2xpY2UoMCwzKStyK3Muc2xpY2UoMyk6c30sYUdUTS5mLnhzZW5kPWZ1bmN0aW9uKGUsdCxuLGEsbyl7aWYoZSYmInN0cmluZyI9PXR5cGVvZiBlJiYhYUdUTS5kLm9wdG91dCl0cnl7dmFyIHIscz1uZXcgWE1MSHR0cFJlcXVlc3Q7cmV0dXJuIHMub3BlbigiUE9TVCIsZSwhMCksITA9PT1vPyhzLndpdGhDcmVkZW50aWFscz0hMCxzLnNldFJlcXVlc3RIZWFkZXIoIkNvbnRlbnQtVHlwZSIsInRleHQvcGxhaW47Y2hhcnNldD1VVEYtOCIpKTpzLnNldFJlcXVlc3RIZWFkZXIoIkNvbnRlbnQtVHlwZSIsImFwcGxpY2F0aW9uL2pzb24iKSxyPW4mJiJudW1iZXIiPT10eXBlb2YgYSYmYT49MT8neyJxIjoiJythR1RNLmYuZW5jKGFHVE0uZi5zU3RyZih0KSxhKSsnIn0nOid7ImUiOicrYUdUTS5mLnNTdHJmKHQpKyJ9IixzLnNlbmQociksc31jYXRjaCh0KXtyZXR1cm4gYUdUTS5mLmxvZygiZV94c2VuZCIse21zZzp0Lm1lc3NhZ2UsdXJsOmV9KSxudWxsfX0sYUdUTS5mLnN0YWNrU3JjPWZ1bmN0aW9uKGUpe3ZhciB0LG4sYT1TdHJpbmcoZXx8IiIpLm1hdGNoKC8oYmxvYjopP2h0dHBzPzpcL1wvW15ccygpJyJdKy9nKXx8W10sbz0iIixyPSIiO3RyeXtyPVN0cmluZyhsb2NhdGlvbi5ocmVmKS5zcGxpdCgvWz8jXS8pWzBdfWNhdGNoKGUpe31mb3IodD0wO3Q8YS5sZW5ndGg7dCsrKWlmKG49YVt0XS5yZXBsYWNlKC8oOlxkKyl7MSwyfSQvLCIiKS5zcGxpdCgvWz8jXS8pWzBdLHQpe2lmKG4hPT1vKXJldHVybiBuPT09cj8iaW5saW5lIjovXmJsb2I6Ly50ZXN0KG4pPyJibG9iIjpuLnJlcGxhY2UoL14oaHR0cHM/OlwvXC8pW15cL10qQC8sIiQxIil9ZWxzZSBvPW47cmV0dXJuIiJ9LGFHVE0uZi5kbEhvb2tUcmFwPWZ1bmN0aW9uKGUpe2lmKGUmJmFHVE0uZC5kbEhvb2tUcmFwIT09ZSl0cnl7dmFyIHQ9T2JqZWN0LmdldE93blByb3BlcnR5RGVzY3JpcHRvcihlLCJwdXNoIiksbj1lLnB1c2g7aWYodCYmKCF0LmNvbmZpZ3VyYWJsZXx8ISgidmFsdWUiaW4gdCkpKXJldHVybjtPYmplY3QuZGVmaW5lUHJvcGVydHkoZSwicHVzaCIse2NvbmZpZ3VyYWJsZTohMCxlbnVtZXJhYmxlOiEwLGdldDpmdW5jdGlvbigpe3JldHVybiBufSxzZXQ6ZnVuY3Rpb24odCl7dHJ5e2lmKCFhR1RNLmQub3JpZ2luYWxETHB1c2gmJi9zYW5kYm94L2kudGVzdChTdHJpbmcobikpJiYoYUdUTS5kLm9yaWdpbmFsRExwdXNoPW4pLCFhR1RNLmQub3JpZ2luYWxETHB1c2h8fC9zYW5kYm94L2kudGVzdChTdHJpbmcodCkpKXJldHVybiB2b2lkKG49dCk7YUdUTS5kLmRsSG9va1NyY3x8KGFHVE0uZC5kbEhvb2tTcmM9YUdUTS5mLnN0YWNrU3JjKChuZXcgRXJyb3IpLnN0YWNrKSksT2JqZWN0LmRlZmluZVByb3BlcnR5KGUsInB1c2giLHt2YWx1ZTp0LHdyaXRhYmxlOiEwLGNvbmZpZ3VyYWJsZTohMCxlbnVtZXJhYmxlOiEwfSl9Y2F0Y2goZSl7bj10fX19KSxhR1RNLmQuZGxIb29rVHJhcD1lfWNhdGNoKGUpe319LGFHVE0uZi5zZW5kbmF1cz1mdW5jdGlvbihlKXtpZihlJiYib2JqZWN0Ij09dHlwZW9mIGUpe2FHVE0uYy5kbE9yZ1B1c2gmJmFHVE0uZi5kbEhvb2tUcmFwKHdpbmRvd1thR1RNLmMuZ2RsXSk7dmFyIHQ9d2luZG93W2FHVE0uYy5nZGxdLnB1c2g7IWFHVE0uZC5vcmlnaW5hbERMcHVzaCYmL3NhbmRib3gvaS50ZXN0KHQudG9TdHJpbmcoKSkmJihhR1RNLmQub3JpZ2luYWxETHB1c2g9dCk7dmFyIG49ITE7aWYoYUdUTS5jLmRsT3JnUHVzaCYmYUdUTS5kLm9yaWdpbmFsRExwdXNoJiZhR1RNLmQub3JpZ2luYWxETHB1c2ghPT10KXt2YXIgYT10LnRvU3RyaW5nKCk7L3NhbmRib3gvaS50ZXN0KGEpP2FHVE0uZC5vcmlnaW5hbERMcHVzaD10OihuPSEwLGFHVE0uZC5kbEhvb2tMb2dnZWR8fChhR1RNLmQub3JpZ2luYWxETHB1c2goe2V2ZW50OiJleGNlcHRpb24iLGVycnR5cGU6IkRMIEVycm9yIixlcnJtc2c6IkZ1bmN0aW9uIGRhdGFMYXllci5wdXNoIGhvb2tlZCAtIG5vIGxvbmdlciBmcm9tIEdUTSIsZmN0X2hvb2s6YSxmY3RfaG9va19zcmM6YUdUTS5kLmRsSG9va1NyY3x8IiIsZmN0X29yaWc6YUdUTS5kLm9yaWdpbmFsRExwdXNoLnRvU3RyaW5nKCksdGltZXN0YW1wOkRhdGUubm93KCksZXZlbnRNb2RlbDpudWxsfSksYUdUTS5kLmRsSG9va0xvZ2dlZD0hMCksInJlc3RvcmUiPT09YUdUTS5jLmRsT3JnUHVzaCYmKHdpbmRvd1thR1RNLmMuZ2RsXS5wdXNoPWFHVE0uZC5vcmlnaW5hbERMcHVzaCxuPSExKSl9biYmInVzZSI9PT1hR1RNLmMuZGxPcmdQdXNoP2FHVE0uZC5vcmlnaW5hbERMcHVzaChlKTp3aW5kb3dbYUdUTS5jLmdkbF0ucHVzaChlKSwiZnVuY3Rpb24iPT10eXBlb2YgYUdUTS5mLnNlbmRuYXVzX2NhbGxiYWNrJiZhR1RNLmYuc2VuZG5hdXNfY2FsbGJhY2soZSksYUdUTS5mLmxvZygibTkiLGUpfX0sYUdUTS5mLmZpcmU9ZnVuY3Rpb24oZSl7aWYoIWFHVE0uZC5vcHRvdXQpaWYoIm9iamVjdCI9PXR5cGVvZiBlJiZlKXt0cnl7aWYoIShuPUpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKGUpKSkpcmV0dXJuIHZvaWQgYUdUTS5mLmxvZygiZTE1IixuKX1jYXRjaChhKXt2YXIgdD0iYUdUTSBGaXJlIEVycm9yIChKU09OLnBhcnNlKSI7InN0cmluZyI9PXR5cGVvZiBlLmV2ZW50JiYodD10KyIgKEV2ZW50OiAiK2UuZXZlbnQrIikiKTt2YXIgbj17ZXZlbnQ6ImV4Y2VwdGlvbiIsZXJybXNnOmEubWVzc2FnZSxlcnJ0eXBlOnQsdGltZXN0YW1wOkRhdGUubm93KCksZXJyY3Q6YUdUTS5kLmVycm9yX2NvdW50ZXJ8fDEsZXZlbnRNb2RlbDpudWxsfTthR1RNLmYubG9nKCJlMTUiLG4pfWlmKCEoIm51bWJlciI9PXR5cGVvZiBuLmFHVE10c3x8Im9iamVjdCI9PXR5cGVvZiBuLmV2ZW50TW9kZWwmJm4uZXZlbnRNb2RlbHx8InN0cmluZyIhPXR5cGVvZiBuLmV2ZW50JiYic3RyaW5nIj09dHlwZW9mIG4udHlwZSYmIm9iamVjdCI9PXR5cGVvZiBuLmZsYWdzJiYiYm9vbGVhbiI9PXR5cGVvZiBuLmZsYWdzLmVuYWJsZVVudGFnZ2VkUGFnZVJlcG9ydGluZyYmbi5mbGFncy5lbmFibGVVbnRhZ2dlZFBhZ2VSZXBvcnRpbmcpKXtpZihuLmFHVE10cz1EYXRlLm5vdygpLG4uZXZlbnRNb2RlbD1udWxsLGFHVE0uYy5jb25zZW50X2V2ZW50cyYmInN0cmluZyI9PXR5cGVvZiBuLmV2ZW50JiYoIiwiK2FHVE0uYy5jb25zZW50X2V2ZW50cysiLCIpLmluZGV4T2YoIiwiK24uZXZlbnQrIiwiKT49MClpZigib2JqZWN0Ij09dHlwZW9mIGFHVE0uYy5jb25zZW50X2V2ZW50X2F0dHJbbi5ldmVudF0pZm9yKHZhciBhIGluIGFHVE0uYy5jb25zZW50X2V2ZW50X2F0dHJbbi5ldmVudF0pdm9pZCAwIT09blthXSYmKGFHVE0uYy5jb25zZW50X2V2ZW50X2F0dHJbbi5ldmVudF1bYV0mJm5bYV0hPWFHVE0uYy5jb25zZW50X2V2ZW50X2F0dHJbbi5ldmVudF1bYV18fGFHVE0uZi5ydW5fY2MoInVwZGF0ZSIpKTtlbHNlIGFHVE0uZi5ydW5fY2MoInVwZGF0ZSIpO2lmKGFHVE0uYy5kbFNldCYmIm9iamVjdCI9PXR5cGVvZiBnb29nbGVfdGFnX21hbmFnZXImJiJvYmplY3QiPT10eXBlb2YgZ29vZ2xlX3RhZ19tYW5hZ2VyW2FHVE0uYy5ndG1JRF0mJk9iamVjdC5rZXlzKGFHVE0uYy5kbFNldCkuZm9yRWFjaChmdW5jdGlvbihlKXt2YXIgdD1hR1RNLmMuZGxTZXRbZV0sYT1nb29nbGVfdGFnX21hbmFnZXJbYUdUTS5jLmd0bUlEXVthR1RNLmMuZ2RsXS5nZXQodCk7dm9pZCAwIT09YSYmKG5bZV09YSl9KSwoIm9iamVjdCIhPXR5cGVvZiBhR1RNLmQuY29uc2VudHx8IWFHVE0uZC5jb25zZW50Lmhhc1Jlc3BvbnNlfHwhYUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudCkmJigic3RyaW5nIiE9dHlwZW9mIG4uZXZlbnR8fDAhPT1uLmV2ZW50LmluZGV4T2YoImFHVE0iKSkmJiFuLl9ub0NvbnNlbnR8fGFHVE0uYy5pZnJhbWVTdXBwb3J0JiZhR1RNLmQuaXNfaWZyYW1lJiYhYUdUTS5kLmlmcmFtZS5vcmlnaW4pcmV0dXJuIGRlbGV0ZSBuLmFHVE10cyxkZWxldGUgbi5ldmVudE1vZGVsLHZvaWQgYUdUTS5kLmYucHVzaChKU09OLnBhcnNlKGFHVE0uZi5zU3RyZihuKSkpO2lmKG4uX3Bvc3QmJiFuLl9wb3N0X3NlbnQpe3ZhciBvPSJvYmplY3QiPT10eXBlb2Ygbi5fcG9zdD9uLl9wb3N0Ont9LHI9InN0cmluZyI9PXR5cGVvZiBvLnVybCYmby51cmw/by51cmw6YUdUTS5jLnRyYW5zcG9ydF91cmw7aWYocil7dmFyIHM9ImJvb2xlYW4iPT10eXBlb2Ygby5lbmM/by5lbmM6ISFhR1RNLmMudHJhbnNwb3J0X2VuYyxpPSJudW1iZXIiPT10eXBlb2Ygby5zYWx0JiZvLnNhbHQ+PTE/by5zYWx0OiJudW1iZXIiPT10eXBlb2YgYUdUTS5jLnRyYW5zcG9ydF9zYWx0JiZhR1RNLmMudHJhbnNwb3J0X3NhbHQ+PTE/YUdUTS5jLnRyYW5zcG9ydF9zYWx0OmFHVE0uYy5zZXNzaW9uX3NhbHR8fDAsYz1KU09OLnBhcnNlKGFHVE0uZi5zU3RyZihuKSk7ZGVsZXRlIGMuX3Bvc3QsZGVsZXRlIGMuX3Bvc3Rfc2VudCxkZWxldGUgYy5ldmVudE1vZGVsLG8uY29uc2VudCYmIm9iamVjdCI9PXR5cGVvZiBhR1RNLmQuY29uc2VudCYmKGMuY29uc2VudD1KU09OLnBhcnNlKGFHVE0uZi5zU3RyZihhR1RNLmQuY29uc2VudCkpKSxhR1RNLmYueHNlbmQocixjLHMsaSksbi5fcG9zdF9zZW50PSEwfX0oYUdUTS5kLmNvbnNlbnQuZ3RtQ29uc2VudHx8InN0cmluZyI9PXR5cGVvZiBuLmV2ZW50JiYwPT09bi5ldmVudC5pbmRleE9mKCJhR1RNIil8fG4uX25vQ29uc2VudCkmJigic3RyaW5nIj09dHlwZW9mIG4uZXZlbnQmJjA9PT1uLmV2ZW50LmluZGV4T2YoImFHVE0iKXx8KGRlbGV0ZSBuWyJndG0udW5pcXVlRXZlbnRJZCJdLGRlbGV0ZSBuLmFHVE1wYXJhbXMsbi5hR1RNcGFyYW1zPUpTT04ucGFyc2UoYUdUTS5mLnNTdHJmKG4pKSksYUdUTS5kLmRsLnB1c2gobiksbi5fbm9ETFB1c2g/ImZ1bmN0aW9uIj09dHlwZW9mIGFHVE0uZi5zZW5kbmF1c19jYWxsYmFjayYmYUdUTS5mLnNlbmRuYXVzX2NhbGxiYWNrKG4pOmFHVE0uYy5pZnJhbWVTdXBwb3J0JiZhR1RNLmQuaXNfaWZyYW1lJiYic3RyaW5nIj09dHlwZW9mIG4uZXZlbnQ/YUdUTS5mLmlGcmFtZUZpcmUobik6YUdUTS5mLnNlbmRuYXVzKG4pKSwiZnVuY3Rpb24iPT10eXBlb2YgYUdUTS5mLmZpcmVfY2FsbGJhY2smJmFHVE0uZi5maXJlX2NhbGxiYWNrKG4pLGFHVE0uZi5sb2coIm03IixuKX19ZWxzZSBhR1RNLmYubG9nKCJlOSIse286dHlwZW9mIGV9KX07');
  // Pre-aGTM Init Script: prepended verbatim before the library. User code
  // is wrapped in an IIFE inside try/catch so a runtime error does not
  // abort the rest of the /aGTM.js response. Note: a SYNTAX error in user
  // code still aborts parsing — try/catch only catches runtime throws.
  // Leading "\n" inside the IIFE protects against trailing line comments
  // in user code; trailing ";\n" closes any open expression cleanly.
  const preInit = (CFG.preInitEnabled && CFG.preInitCode) ? 'try{(function(){\n' + CFG.preInitCode + '\n;})();}catch(e){if(typeof console!=="undefined"&&console.error)console.error("[aGTM preInit]",e);}\n' : '';
  // A withheld preset must be visible to whoever integrates the page - otherwise
  // "the sGTM runs on another domain and nobody filled out Additional CORS Origins"
  // looks exactly like a first-time visitor, forever. Says nothing about the
  // visitor, so it is safe to print on any page.
  // Wrapped: a page that replaced console.warn with something that throws must
  // not lose the library over a notice.
  const foreignNotice = foreignEmbed ? 'try{if(typeof console!=="undefined"&&console.warn)console.warn("[aGTM] Served WITHOUT session data (no user id, no stored consent): this page is on another site than the sGTM host, and it is either missing from the sGTM Client field Additional CORS Origins or sent no Referer (Referrer-Policy no-referrer or same-origin). If this is your own site, add its host there, and load aGTM.js with crossorigin=use-credentials if it sends no Referer.");}catch(e){}\n' : '';
  const jsCode = preInit + foreignNotice + agtm + cmp + config + 'aGTM.f.init();';

  setResponseStatus(200);
  setCorsHeaders();
  // charset explicitly: a classic <script src> inherits the DOCUMENT's encoding
  // when the response omits it, and this body carries JSON.stringify(c) — page URL,
  // inline CMP code — so a non-UTF-8 page would mojibake the config. v1.4.3pre sent
  // it; the v1.5 refactor dropped it.
  setResponseHeader('Content-Type', 'text/javascript; charset=utf-8');
  // Which Client version answered. The v1.4.3pre client sent this and v1.5 lost
  // it, which is exactly backwards: a tenant runs the Client for months without
  // touching it, so "which version is live on this container" is a question only
  // the response itself can answer. Set on every /aGTM.js path incl. the 403s —
  // a blocked visitor is the case where you most want to know what blocked them.
  setResponseHeader('x-agtm-version', aGTMversion);
  // Same notice for whoever reads the network panel rather than the console.
  if (foreignEmbed) setResponseHeader('x-agtm-preset', 'withheld-cross-site');
  // This body is per-visitor: it inlines cfg.session with uid, sid and — for a
  // returning visitor — their recorded consent, while the URL
  // (/aGTM.js?id=GTM-XXX&c=<page>) is identical for everyone. A shared cache
  // (CDN, corporate proxy) that stores it hands one visitor's session and
  // consent decision to every subsequent one. Until the fingerprint guard
  // landed, nearly every response carried a Set-Cookie, which most CDNs treat
  // as "do not cache" — so removing those writes made this response MORE
  // cacheable. The guarantee has to be stated rather than inherited.
  setResponseHeader('Cache-Control', 'private, no-store');
  setResponseBody(jsCode);
  returnResponse();
};


const afterBotCheck = function(isBot) {
  if (isBot) {
    logToConsole('warn', '\u2717 Bot detected', userAgent);
    setResponseStatus(403);
    setResponseHeader('x-agtm-version', aGTMversion);
    returnResponse();
    return;
  }

  if (foreignEmbed || optedOut) {
    // The objection covers an identity set before it, too (F-263, Andi
    // 2026-10-28): delete every user-id cookie the request carries,
    // independent of "Delete Cookie if Consent is denied" (cookie_delete) -
    // that switch is about a withdrawn consent, this is an objection to any
    // measurement. Also under cookie_mode 'never': a cookie of this name may
    // be left from an earlier mode, and deleting it is what the objection asks.
    // Only when one is there, so an opted-out visitor does not get a delete
    // header on every request. Same attributes as every write; a cookie stored
    // under another domain attribute is not reached (as on the cookie_delete
    // path) and then gets the header on every request until it expires.
    if (optedOut) {
      const uidOut = readUidCookie();
      if (uidOut.value || uidOut.stale.length > 0) {
        deleteUidCookies({domain: CFG.cookieDomain, path: '/', sameSite: 'none', httpOnly: true, secure: true, 'max-age': 0});
        if (CFG.debug) logToConsole('debug', '\u2713 User ID cookie deleted (opt-out)');
      }
    }
    buildAndSend(null);
    return;
  }

  // ── 2. User ID resolution ──────────────────────────────────────────────────
  // Phase 1 redesign collapses presession + session into a single Session API
  // call. The same uid is used throughout the lifecycle: existing cookie wins,
  // otherwise fingerprint. No more random uid generation — the session API
  // record key stays consistent across loads, so consent persisted under it on
  // one page is found on the next.
  const uidCookie = readUidCookie();
  const existingCookie = uidCookie.value;
  const legacyCookieName = uidCookie.legacy;
  const staleCookieNames = uidCookie.stale;
  const fpUid = CFG.fingerprintAllowed ? getFingerprint() + (CFG.debugSuffix ? '_' + CFG.debugSuffix : '') : '';
  const sessionUid = existingCookie || fpUid;
  if (CFG.debug) logToConsole('debug', 'User ID for session', sessionUid);

  // Two pieces of state the cookie cleanup below needs, held as const
  // containers with property mutation rather than as reassigned `let`. That is
  // the pattern proven inside this sandbox (see `sessionData.uid` in the
  // promote callback); rebinding a top-level `let` from inside a `.then()`
  // closure has no precedent here and was backed out once already.
  //
  // They must NOT live on `sessionData`: that object is handed to the browser
  // verbatim as `cfg.session`, so every field added to it becomes readable by
  // every script on the page.
  //
  // `sessionRead.ok` starts true because "no Session API configured" is not an
  // outage — there is simply no server memory, and a cleanup is safe. It is
  // cleared only when a configured Session API fails to answer authoritatively.
  const sessionRead = {ok: true};
  const promoteState = {retry: false};


  // ── 3. Single Session API call ────────────────────────────────────────────
  // Response may include a `consent` object (passed through to cfg.session.consent)
  // OR the Client constructs server-side auto-denial when the user is a returning
  // visitor with no recorded consent. Cookie management runs after this, based on
  // whether the resulting consent state grants the required services.
  const afterSession = function(sessionData) {
    // Lazy F→C promote: returning visitor whose cookie still carries an
    // F.* fingerprint while the Session API already has a real (non-auto-
    // denial) consent on file. Migrates them on this request so subsequent
    // api4sources/Session API writes land under C.* without waiting for
    // the cookie to expire (default 365 days). One-shot per visitor — once
    // the C.* cookie is set, existingCookie starts with C.* on the next
    // visit and this branch skips.
    //
    // Auto-denial guards (must all be defensive):
    //  - services sentinel `',aGTMconsent,'` — a real CMP never emits this.
    //  - `typeof blocked !== 'undefined'` — the auto-denial constructor
    //    sets `blocked` regardless of its value (CFG.autoDenyLoadGtm can
    //    be `false`, in which case `blocked: false` and a `blocked !== true`
    //    check would let promote fire on a denied visitor). Also: GTM's
    //    sandboxed-JS template parser does not accept the `in` membership
    //    operator (`'k' in obj`) outside of `for (k in obj)` loops, so the
    //    `typeof` form is required.
    //  - explicit signal: at least one of services/purposes/vendors must
    //    be non-empty, so we don't promote on an empty/corrupt session
    //    consent block when no consent_service is configured.
    const sessionConsent = sessionData.consent;
    const sessionIsAutoDenial = !!sessionConsent && (sessionConsent.services === ',aGTMconsent,' || typeof sessionConsent.blocked !== 'undefined');
    const sessionHasExplicitSignal = !!sessionConsent && !!((sessionConsent.services || '') || (sessionConsent.purposes || '') || (sessionConsent.vendors || ''));
    const sessionConsentGranted = !!sessionConsent && sessionConsent.hasResponse === true && !sessionIsAutoDenial && sessionHasExplicitSignal && hasRequiredConsent(sessionConsent.services || '', sessionConsent.purposes || '', sessionConsent.vendors || '');
    const shouldLazyPromote = sessionConsentGranted && isFingerprintUid(existingCookie) && CFG.sessionApiUrl && CFG.tenantID && CFG.cookieMode !== 'never';
    // A withdrawal the Session API has on record (F-154). Under
    // cookieMode='consent' the cookie's mere presence used to count as the
    // consent, so a recorded withdrawal never reached the cookie on this path;
    // it was even refreshed on every request. Only the /aGTMconsent POST writes
    // a decision into the record, and it deletes the cookie itself — so this
    // branch covers what that handler cannot: cookie_delete switched on after
    // the withdrawal, a changed consent requirement, a POST whose Set-Cookie
    // never reached the browser (plausibly a navigation that aborted the
    // request after the record was written — not observed), or another writer
    // to the Session API. (Before F-160 a cross-origin consent POST did not arrive at all.)
    // Stricter than the POST handler, which deletes on any !granted: only
    // POSITIVE evidence counts here — an authoritative answer, a real CMP
    // decision (hasResponse, not the auto-denial block, an explicit signal)
    // that does not grant the required consent. No record, an outage or an
    // auto-denial say nothing about this visitor and leave the cookie alone —
    // deleting on ignorance would drop the ids of real visitors whose consent
    // simply is not on file. With no consent requirement configured this never
    // fires: `!consentConditionMissing` below excludes it (F-165). Three of the terms
    // (sessionRead.ok, hasResponse, existingCookie) are already implied by the
    // pass-through filter further down and kept as defence in depth.
    // `!consentConditionMissing` for the same reason as in the POST handler: an
    // empty requirement is not evidence of a withdrawal (F-165).
    const sessionConsentRevoked = CFG.cookieMode === 'consent' && !consentConditionMissing && !!existingCookie && sessionRead.ok && !!sessionConsent && sessionConsent.hasResponse === true && !sessionIsAutoDenial && sessionHasExplicitSignal && !hasRequiredConsent(sessionConsent.services || '', sessionConsent.purposes || '', sessionConsent.vendors || '');

    const continueAfterSession = function() {
      // Under 'consent' the cookie is set or refreshed only on a consent ON
      // RECORD that grants the requirement (F-277). It used to be refreshed
      // whenever a cookie existed and no withdrawal was recorded, so a missing
      // signal (no Session API record, an outage, an expired session) counted as
      // consent - and every refresh is a storage in the sense of § 25 TDDDG.
      // Now ignorance neither refreshes nor deletes: the cookie keeps its id and
      // runs out unless consent is confirmed. Confirmation also arrives through
      // the /aGTMconsent POST, which the library sends whenever the CMP answer
      // differs from the preset - i.e. on the first page after the record
      // expired - and whose handler refreshes the cookie on a grant. Only while
      // the consent store is live: with it disabled, encrypted (501), withheld
      // for a cross-site embed or refused (403), no grant ever reaches the
      // record, and a cookie minted earlier now runs out.
      // Exception, unchanged: with NO requirement configured an existing cookie
      // is still refreshed as before. That setup grants nothing new (F-165) and
      // its existing ids were promised to stay; tightening it would silently
      // expire the cookies of every such tenant within one lifetime.
      const cookieAllowed = CFG.cookieMode === 'always' || (CFG.cookieMode === 'consent' && (sessionConsentGranted || (consentConditionMissing && !!existingCookie)));

      // Delete the cookie when the recorded consent was withdrawn (F-154).
      // The former condition here could never be true: under 'consent',
      // cookieAllowed WAS !!existingCookie, so "cookie present and not
      // allowed" was a contradiction. Name-spanning like the POST handler —
      // an id read from a legacy name would otherwise come straight back.
      // Logged at warn, not debug: in healthy operation the POST handler has
      // already deleted the cookie, so this firing is an anomaly — and a
      // mistyped consent requirement makes it fire for EVERY consenting
      // returning visitor, which would otherwise drop their ids silently. The
      // uid is left out on purpose; the requirement and the recorded strings
      // are what a tenant needs to spot a mismatch. Two limits, both accepted:
      // with cookie_delete off, the refresh stops for the same visitors WITHOUT
      // a log line (logging there would fire on every request); and a cookie
      // this delete cannot reach (another domain, or another path that still
      // covers the /aGTM.js request, e.g. after a cookie_domain change)
      // repeats this line on every request while the withdrawal stays on
      // record, until it expires — the refresh is stopped, so it does expire.
      if (sessionConsentRevoked && data.cookie_delete) {
        deleteUidCookies({domain: CFG.cookieDomain, path: '/', sameSite: 'none', httpOnly: true, secure: true, 'max-age': 0});
        logToConsole('warn', '✓ User ID cookie deleted: the recorded consent does not grant the required one', {required: {service: CFG.consentService, purpose: CFG.consentPurpose, vendor: CFG.consentVendor}, recorded: {services: sessionConsent.services || '', purposes: sessionConsent.purposes || '', vendors: sessionConsent.vendors || ''}});
      }
      // An F.* value must never sit in the user-ID cookie. The fingerprint is
      // derived from IP + UA + language + ASN/geo, so it is NOT
      // per-visitor: two people behind the same NAT running the same browser
      // share it. Without a cookie that collision stays transient (the
      // fingerprint carries a rolling YYYYMMDD); written into a cookie it
      // freezes for cookie_lifetime, and the second visitor inherits the
      // first one's identity AND their recorded consent. SESSION-REDESIGN §7b
      // named the format side of this when the F→C promote was introduced —
      // but the promote only healed the consent path while this branch kept
      // producing the problem (origin 9d302d7, same commit as F-127/F-130).
      //
      // The stable C.* is created the moment consent is granted (promote
      // path), which is the v1.3 semantics the redesign meant to preserve. A
      // visitor who has not answered the CMP therefore carries no cookie —
      // including under cookieMode='always'. Deliberate: 'always' means "set
      // the cookie regardless of consent", not "freeze a shared fingerprint".
      const willWriteFreshC = !!(cookieAllowed && isCookieUid(sessionData.uid));

      // Clean up a legacy F.* cookie from an earlier v1.5 deploy. Independent
      // of `cookie_delete`, because this is a data-integrity correction of the
      // Client's own past bug, not a consent decision — the field's help text
      // says so. Four guards, and every one of them was a review finding:
      //
      //  - `cookieMode !== 'never'`: in that mode the Client has never sent a
      //    Set-Cookie header of any kind, so there is nothing of ours to clean
      //    up and emitting one would break the mode's own promise.
      //  - `!willWriteFreshC`: this same request is about to overwrite it.
      //  - `sessionRead.ok`: a Session API that did not answer tells us
      //    NOTHING about this visitor. Without this the branch deleted every
      //    F.* cookie during an api4sgtm outage — the opposite of the promise
      //    made two lines down, and unrecoverable: after the outage the
      //    visitor re-derives today's fingerprint, so a consent stored under
      //    yesterday's is orphaned and they are asked again.
      //  - `!promoteRetry`: a promote that failed TRANSIENTLY (5xx/timeout)
      //    must keep the cookie so the next request can retry. A definitive
      //    refusal (404 "no active session", 409) is not retried — otherwise
      //    the fingerprint would stay in the browser forever, which is the
      //    state this cleanup exists to end.
      if (CFG.cookieMode !== 'never' && existingCookie && isFingerprintUid(existingCookie) && !willWriteFreshC && sessionRead.ok && !promoteState.retry) {
        writeCookie('', 0);
      }

      // Write/refresh cookie if allowed. For returning visitors with stored
      // granted consent this restores parity (otherwise the cookie max-age
      // expires until the user re-interacts with the CMP). When a lazy
      // promote happened above, sessionData.uid is now the new C.* — this
      // is what gets written, replacing the F.* in the browser.
      if (willWriteFreshC) {
        writeCookie(sessionData.uid);
      }

      // Retire the pre-rename cookie once its value has been carried over —
      // otherwise the browser keeps both and the old one, which no code writes
      // any more, would linger for its full lifetime. Two conditions, and the
      // second is the reason this is not just cosmetic:
      //  - willWriteFreshC: the value now lives under the current name, so the
      //    old one is redundant. Without this guard a cookieMode where nothing
      //    is written would delete the visitor's only id.
      //  - isFingerprintUid: an F.* under a legacy name is exactly what F-153
      //    set out to clear. That cleanup searches CFG.cookieName only, so
      //    after the rename it would never find these again.
      const legacyOpts = {domain: CFG.cookieDomain, path: '/', sameSite: 'none', httpOnly: true, secure: true, 'max-age': 0};
      const dropLegacy = !!legacyCookieName && CFG.cookieMode !== 'never' && (willWriteFreshC || isFingerprintUid(existingCookie));
      if (dropLegacy) {
        setCookie(legacyCookieName, '', legacyOpts, true);
        if (CFG.debug) logToConsole('debug', '✓ Retired legacy user-id cookie', legacyCookieName);
      }
      // Legacy cookies that were NOT the source of the uid: the current name
      // already carries the identity, so these are pure leftovers — and one of
      // them holding an F.* is the case the cleanup above cannot see, because
      // it only ever looks at the cookie the uid came from.
      if (CFG.cookieMode !== 'never') {
        for (const sn of staleCookieNames) {
          setCookie(sn, '', legacyOpts, true);
          if (CFG.debug) logToConsole('debug', '✓ Retired stale legacy user-id cookie', sn);
        }
      }

      if (CFG.debug) logToConsole('debug', '✓ Session', sessionData);
      // Sequential Sources API POST. Its response carries `source`, captured
      // into sessionData.source before buildAndSend so it flows into
      // cfg.session.source. No-op (then() runs on this tick) when sources_enabled
      // is false. Session is already committed in Redis — no race against
      // api4sources' session lookup.
      fireSources(sessionData, function() { buildAndSend(sessionData); });
    };

    if (shouldLazyPromote) {
      const newUid = generateCookieUid();
      if (CFG.debug) logToConsole('debug', '→ Lazy F→C promote (returning visitor with F.* cookie + stored consent)', {old: existingCookie, new: newUid});
      tryPromote(existingCookie, newUid, sessionConsent, function(promotedUid, transient) {
        if (promotedUid) {
          sessionData.uid = promotedUid;
        } else {
          promoteState.retry = !!transient;
        }
        continueAfterSession();
      });
    } else {
      continueAfterSession();
    }
  };

  if (CFG.sessionApiUrl && CFG.tenantID && sessionUid) {
    const sUrl = CFG.sessionApiUrl + '/' + CFG.tenantID + '/' + sessionUid;
    sendHttpGet(sUrl, {timeout: 5000}).then(function(res) {
      const sd = {uid: sessionUid, sid: '', ret: false, sst: true, vct: 0};
      // An authoritative answer — 200 with an empty body is a valid "no record
      // here", a 4xx/5xx is not an answer at all. Only the former licenses the
      // cookie cleanup to act on the absence of a consent.
      sessionRead.ok = res.statusCode >= 200 && res.statusCode < 300;
      if (res.statusCode === 200 && res.body) {
        const r = JSON.parse(res.body);
        if (r && r.sessionId) {
          sd.sid = r.sessionId;
          sd.vct = r.counter || 0;
          sd.ret = sd.vct > 0;
          if (r.ga4sid) sd.ga4sid = r.ga4sid;
          if (r.muidga4) sd.muidga4 = r.muidga4;
          // Session API counters, forwarded under their API names so a reader
          // can match them against the record 1:1. `counter` is NOT repeated —
          // it already ships as `vct` (its aGTM name since v1.0) and doubling
          // it would only grow every response. `customerId`/`user` are skipped
          // as redundant (tenant is configured, `user` === `uid`).
          // Note: `ret`/`vct` keep their existing meaning (requests within the
          // current session, NOT visits) — `sessionCount` is the visit count.
          // Not reconciled here on purpose: `ret` gates the server-side consent
          // auto-denial, so changing it would silently move a live consent gate.
          if (typeof r.created === 'number') sd.created = r.created;
          if (typeof r.lastInteraction === 'number') sd.lastInteraction = r.lastInteraction;
          if (typeof r.pvCount === 'number') sd.pvCount = r.pvCount;
          if (typeof r.eventCount === 'number') sd.eventCount = r.eventCount;
          if (typeof r.sessionCount === 'number') sd.sessionCount = r.sessionCount;
          // Pass through stored consent if present and valid — but ONLY for a
          // visitor this Client can actually tell apart from another one.
          // Without a cookie the session key is the server-side fingerprint,
          // which is derived from IP, user agent, language and ASN/geo and
          // is therefore NOT per-visitor: two people behind the same NAT on the
          // same browser build derive the SAME key. Passing the stored consent
          // through in that case hands visitor B the decision visitor A made —
          // aGTM sets preset_with_consent and injects GTM for someone who never
          // saw a CMP (F-156). A cookie-bound uid keeps this branch - but only a
          // C.* cookie. An F.* cookie used to count as well ("it sits in that
          // browser"), yet its value is a hash WITHOUT a secret: whoever can
          // compute a visitor's fingerprint sends it as cookie and received that
          // visitor's stored consent - and, if granted, the lazy F->C promote
          // moved the visitor's session onto a C.* id in the attacker's browser
          // (F-280, critic 2026-11-09). Honest F.* cookies only exist from early,
          // unreleased v1.5 deploys and are cleared below (F-153); the visitor
          // then reaches a C.* through the consent POST like anyone without a
          // cookie. Without the consent, shouldLazyPromote never fires either.
          // The auto-denial is for a returning visitor with NOTHING on file, with
          // or without a cookie (Andi, 2026-10-21; withheld for cookieless
          // visitors from 4ac262f to here). It cannot grant: services is the
          // sentinel ',aGTMconsent,', so no tag that requires a CMP consent fires
          // (GTM itself loads with autoDenyLoadGtm, and so do tags without any
          // consent condition). It must NOT replace a stored decision that is
          // withheld only because the uid is shared: for a visitor who clicked
          // "deny all" it would load GTM where their own denial does not, and
          // for one who agreed it would mask their grant (the library asks the
          // CMP first since F-249, but only for ~1.5 s). Then no preset; the CMP decides.
          // What stays open: the
          // consent is still PERSISTED under the shared fingerprint key when no
          // cookie exists, so the record can still be written by whoever gets
          // there first. Closing that is a separate step (F-156 option B).
          const uidIsBrowserBound = !!existingCookie && !isFingerprintUid(existingCookie);
          const storedDecision = !!(r.consent && typeof r.consent === 'object' && r.consent.hasResponse === true);
          // A preset is only acted on where the library can later replace it
          // with the CMP's own answer (F-251). storeLive: this Client actually
          // stores consent - with the store off, or with consent_store_enc (the
          // POST gets 501, nothing is written), a record on file is stale and no
          // consent poll runs to update it, so it would stand for the whole page.
          // presetLiftable additionally needs the poll: under useListener the
          // library runs no init poll, so it could not wait for the CMP's answer
          // before the auto-denial stands (library side: F-249, run_cc('init')).
          const storeLive = CFG.consentStoreEnabled && !data.consent_store_enc;
          const presetLiftable = storeLive && !data.useListener;
          if (storedDecision && uidIsBrowserBound && storeLive) {
            sd.consent = r.consent;
            if (CFG.debug) logToConsole('debug', '✓ Session API returned stored consent', sd.consent);
          } else if (storedDecision) {
            if (CFG.debug) logToConsole('debug', '↷ No consent preset: stored decision withheld (uid is a shared fingerprint, or the consent store is not live) — the CMP decides');
          } else if (sd.ret && presetLiftable) {
            // Returning visitor with no recorded consent -> server-side auto-denial.
            // Replaces the old client-side session_apply_denial() (Phase 2 removal).
            // `blocked` mirrors `gtmConsent` so the aGTM run_cc() chelp fallback
            // honors the server policy: when chelp checks fail (services don't
            // match the requirement), gtmConsent falls back to `blocked`.
            sd.consent = {
              hasResponse: true,
              feedback: 'Consent denied by aGTM',
              services: ',aGTMconsent,',
              purposes: '',
              vendors: '',
              gtmConsent: CFG.autoDenyLoadGtm,
              blocked: CFG.autoDenyLoadGtm
            };
            if (CFG.debug) logToConsole('debug', '✓ Server-side auto-denial applied', sd.consent);
          }
        }
      }
      afterSession(sd);
    }, function(e) {
      logToConsole('error', '✗ Session API error', e);
      sessionRead.ok = false;
      afterSession({uid: sessionUid, sid: '', ret: false, sst: true, vct: 0});
    });
  } else {
    afterSession({uid: sessionUid, sid: '', ret: false, sst: true, vct: 0});
  }
};

// `mark` never blocks — including here. This branch used to send 403 without
// consulting the mode, which made the field's own help text ("nothing is
// blocked") untrue for exactly the visitors whose IP header failed to resolve,
// i.e. an infrastructure problem turning into a hard outage during the very
// rollout step that is supposed to be safe.
const botNoIpBlocks = CFG.botCheckMode === 'block';

// A foreign embed is checked like any other request: skipping it would let a
// bot dodge block mode with one forged header (Sec-Fetch-Site: cross-site), and
// leave mark mode blind for every visitor of a misconfigured cross-domain tenant.
// What a foreign page never gets is the verdict itself (buildAndSend drops c.bot).
// ── 0. ASN block list (before the bot check) ─────────────────────────────────
// Only the /aGTM.js route reaches this point; the consent POST is handled
// (and returned) further up, as with the bot check.
// The ASN comes from the gateway: X-Geo-ASN. The measured Envoy gateway sets
// it and overwrites a value the visitor sends. Through the CDN path (the
// shop's own host) a forged X-Forwarded-For did not change it (measured
// 2026-11-24); on the sGTM host called directly the gateway takes the LEFT
// X-Forwarded-For entry, which the caller chooses - there a listed network
// can escape the block, and anyone can block only himself. x-geoip-asn is the
// fallback the fingerprint uses; the visitor can set it, so it can only ever
// block the sender. A missing header blocks nobody. Rotating cloud scraper
// pools (BytePlus AS150436 on a shop, 2026-11) run a real browser without a
// bot string and never set isBot at the filter service.
// No warn line: one per blocked request would be one per request of the pool.
// The marker header lets a gateway log count the blocks (and false blocks),
// which a 403 alone does not tell apart from the bot check's.
if (asnList.ignored.length > 0) {
  setResponseHeader('x-agtm-asn-ignored', makeString(asnList.ignored.length));
  if (CFG.debug) logToConsole('debug', '\u26a0 ASN block list: entries without an ASN were ignored', asnList.ignored);
}
const visitorAsn = CFG.asnBlock.length > 0 ? normAsn(getRequestHeader('x-geo-asn') || getRequestHeader('x-geoip-asn')) : '';
if (visitorAsn && CFG.asnBlock.indexOf(visitorAsn) >= 0) {
  if (CFG.debug) logToConsole('debug', '\u2717 ASN on the block list - 403, no library', visitorAsn);
  setResponseStatus(403);
  setResponseHeader('x-agtm-version', aGTMversion);
  setResponseHeader('x-agtm-block', 'asn');
  returnResponse();
} else if (botCheckEnabled && botCheckUrl) {
  if (!clientIP && botNoIpBlocks) {
    logToConsole('error', '\u2717 Bot check enabled but no client IP');
    setResponseStatus(403);
    setResponseHeader('x-agtm-version', aGTMversion);
    setResponseBody(fromBase64('Y29uc29sZS5lcnJvcignYUdUTSBFcnJvcjogSW52YWxpZCBvciBibG9ja2VkIElQIGFkZHJlc3MnKTs='));
    returnResponse();
  } else if (!clientIP) {
    logToConsole('warn', '\u2717 Bot check enabled but no client IP - passed through (mark mode)');
    // `reason` separates the three ways a verdict can be missing. Without it
    // "unknown" lumps together "the filter is down", "the filter answered
    // garbage" and "we never asked because the IP header did not resolve" —
    // and those call for completely different responses from an operator.
    botState.verdict = {isBot: false, band: 'unknown', reason: 'no_client_ip', mode: CFG.botCheckMode};
    afterBotCheck(false);
  } else {
    const plObj = {UserAgent: userAgent, ClientIP: clientIP};
    // URL-safe Base64 (base64url): the payload is placed in the URL PATH, so raw
    // Base64 '+' and '/' would corrupt it ('/' spawns extra path segments). Map
    // + -> - and / -> _ (single-line: the server sandbox can choke on multi-line
    // method chains). The bot-check service MUST decode base64url accordingly.
    const b64Payload = toBase64(JSON.stringify(plObj)).split('+').join('-').split('/').join('_');
    sendHttpGet(botCheckUrl + '/' + b64Payload, {timeout: 5000}).then(function(r) {
      // NO status-code gate. api4filter couples the HTTP status to the verdict
      // (403 when isBot, 200 otherwise), so a `2xx only` gate would skip the
      // body of exactly the responses that report a bot and let every bot
      // through (regression introduced with the v1.5 single-session refactor,
      // fixed as F-127). sendHttpGet resolves for any completed response, so
      // the verdict is read from the body regardless of status.
      botState.verdict = botFieldsFromResponse(r.body);
      // A response that arrived but carries no usable verdict (5xx with a JSON
      // error body, empty body, gateway HTML) is an OUTAGE, not a clean
      // visitor — and without this it would be indistinguishable from "check
      // disabled" in the browser. Only the transport-error path was covered
      // before, which is the rarer half of the failure modes.
      if (typeof botState.verdict.isBot !== 'boolean') botState.verdict = {isBot: false, band: 'unknown', reason: 'bad_answer'};
      // The mode travels with the verdict. Otherwise `mark` is invisible: a
      // page under `mark` looks exactly like one under `block` for as long as
      // no bot shows up, and nothing reminds anyone that the filter is off.
      botState.verdict.mode = CFG.botCheckMode;
      if (CFG.debug) logToConsole('debug', 'Bot check verdict', {status: r.statusCode, bot: botState.verdict});
      // `mark` reports the verdict but never blocks. It exists because a blocked
      // visitor is invisible: no library, no aGTM.d.bot, no way to count false
      // positives.
      //
      // NOT debug-gated, on purpose. The browser cannot be the measurement for
      // the mark phase: a webGTM variable is only read when a tag fires, tags
      // only fire once GTM is injected, and GTM is only injected after consent
      // — so every marked visitor who never answers the CMP (i.e. most
      // non-human traffic) contributes nothing. This line is the server-side
      // counterpart, and it is the only complete record of what `mark` saw.
      if (botState.verdict.isBot === true && CFG.botCheckMode === 'mark') {
        logToConsole('warn', '\u2717 Bot detected (mark mode - served anyway)', userAgent);
      }
      afterBotCheck(CFG.botCheckMode === 'block' && botState.verdict.isBot === true);
    }, function(e) {
      logToConsole('error', '\u2717 Bot check error', e);
      // An explicit "no verdict available" state. Without it a filter outage is
      // indistinguishable from a clean visitor in the browser, and a webGTM
      // traffic-type variable would silently report 'regular' for 100% of
      // traffic for as long as the outage lasts.
      botState.verdict = {isBot: false, band: 'unknown', reason: 'no_answer', mode: CFG.botCheckMode};
      afterBotCheck(false);
    });
  }
} else {
  // Fourth way to end up without a verdict: the check is switched on but no URL
  // was configured. Silent until now — and the only one with no browser-visible
  // trace either, because `absent` is the correct reading there.
  if (botCheckEnabled && !botCheckUrl) logToConsole('warn', '\u2717 Bot check enabled but no URL configured - no check was performed');
  afterBotCheck(false);
}

___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_response",
        "versionId": "1"
      },
      "param": [
        {
          "key": "writeResponseAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "writeHeaderAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_request",
        "versionId": "1"
      },
      "param": [
        {
          "key": "queryParametersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "remoteAddressAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "bodyAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "headersAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "pathAllowed",
          "value": {
            "type": 8,
            "boolean": true
          }
        },
        {
          "key": "queryParameterAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        },
        {
          "key": "requestAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "headerAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "return_response",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "all"
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "set_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedCookies",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "name"
                  },
                  {
                    "type": 1,
                    "string": "domain"
                  },
                  {
                    "type": 1,
                    "string": "path"
                  },
                  {
                    "type": 1,
                    "string": "secure"
                  },
                  {
                    "type": 1,
                    "string": "session"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "*"
                  },
                  {
                    "type": 1,
                    "string": "any"
                  },
                  {
                    "type": 1,
                    "string": "any"
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
# ─────────────────────────────────────────────────────────────────────────────
# These scenarios run ONLY inside GTM's server-template "Tests" tab (sandboxed
# server JS) — NOT via `bun test` (that harness only exercises the library,
# aGTM.js). See card #18 / finding F-41.
#
# Scope: the SYNCHRONOUSLY reachable request logic — the consent-store POST
# handler (uid resolution, encrypted-payload guard, cookie management, response
# shape) and GET routing (bot 403, unknown container id, non-matching route).
#
# Also covered: the fingerprint input string on a /aGTM.js GET (sha256Sync
# mocked, no response asserted; shared vector, F-378).
#
# Deliberately NOT covered here: the /aGTM.js config-building path
# (buildAndSend) and the response headers it sets.
#
# NOTE — the reason has changed, and the old one was wrong. This block used to
# say buildAndSend is unreachable synchronously because it is declared after
# its callers. That WAS the case, and it was a defect rather than a design: it
# made every synchronous serve path a temporal-dead-zone error and killed the
# entire response (finding F-130). buildAndSend now stands before its callers,
# and a configuration without a Session API reaches it synchronously —
# `test/sgtm/serve-paths.test.js` runs the real source against stubbed server
# APIs and asserts exactly that.
#
# What keeps it out of THIS block is the harness, not the code: `setup` mocks
# the whole response lifecycle as no-ops so scenarios stay isolated, and a
# mocked API bypasses GTM's permission enforcement — so asserting
# setResponseHeader here would prove the call and never the permission.
# Response behaviour is covered in `test/sgtm/cookie-uid.test.js`
# (Cache-Control) and end-to-end by the internal/api smoketest (F-44); whether
# a header is ALLOWED only ever shows up on import/preview in a real container.
# ─────────────────────────────────────────────────────────────────────────────

- name: POST consent route plain with payload uid - 200 ok and echoed uid
  code: |
    const mockData = baseData();
    body = '';
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C.1.cl_test.123456.789', consent: {hasResponse: true, services: ',Google,'}}));
    mock('setResponseBody', function(b) { body = b; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setResponseHeader').wasCalledWith('Content-Type', 'application/json');
    assertApi('returnResponse').wasCalled();
    assertThat(body).contains('"ok":true');
    assertThat(body).contains('"uid":"C.1.cl_test.123456.789"');

- name: POST consent route falls back to cookie uid when payload omits it - 200
  code: |
    const mockData = baseData();
    body = '';
    mockPost('/aGTMconsent', JSON.stringify({consent: {hasResponse: true, services: ',Google,'}}));
    // By name: a mock that answers every name also answers aGTMoptout, and the
    // POST route then sees an objection and answers 204 (since the opt-out guard).
    mock('getCookieValues', function(name) { return name === 'aGTMoptout' ? [] : ['C.1.cl_test.555000.111']; });
    mock('setResponseBody', function(b) { body = b; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertThat(body).contains('"uid":"C.1.cl_test.555000.111"');

- name: POST consent route with an opt-out cookie - 204 and nothing stored
  code: |
    const mockData = baseData();
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C.1.cl_test.555000.111', consent: {hasResponse: true, services: ',Google,'}}));
    mock('getCookieValues', function(name) { return name === 'aGTMoptout' ? ['1761523200000'] : ['C.1.cl_test.555000.111']; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(204);
    assertApi('sendHttpRequest').wasNotCalled();
    assertApi('setCookie').wasNotCalled();

- name: POST consent route encrypted payload - 501 server-side decrypt unsupported
  code: |
    const mockData = baseData();
    body = '';
    mockPost('/aGTMconsent', JSON.stringify({q: 'ENCRYPTED_BLOB'}));
    mock('setResponseBody', function(b) { body = b; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(501);
    assertThat(body).contains('not supported');

- name: POST consent route ignored when consent-store disabled - no response
  code: |
    const mockData = baseData();
    mockData.consent_store_enabled = false;
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C.1.cl_test.1.2', consent: {hasResponse: true, services: ',Google,'}}));
    runCode(mockData);
    assertApi('setResponseStatus').wasNotCalled();
    assertApi('returnResponse').wasNotCalled();

- name: POST consent route in cookie-consent mode writes the user-id cookie on grant
  code: |
    const mockData = baseData();
    mockData.cookie_mode = 'consent';
    // Since F-165 an EMPTY requirement grants nothing, so the grant needs a
    // requirement that the payload actually meets.
    mockData.consent_service = 'Google';
    let ckName = '', ckVal = '';
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C.1.cl_test.123.456', consent: {hasResponse: true, services: ',Google,'}}));
    // Capture name + value so a cookie written with the wrong/empty value fails.
    mock('setCookie', function(n, v) { ckName = n; ckVal = v; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setCookie').wasCalled();
    assertThat(ckName).isEqualTo('_tpf');
    assertThat(ckVal).isEqualTo('C.1.cl_test.123.456');

- name: POST consent route turns a legacy dollar cookie id into the dot form
  code: |
    // F-379: user_id v1.1 / aGTM <= 1.4 wrote C$1$t$..., aGTM 1.5 with the
    // default limiter C.1$t$... Both are read, echoed and re-written as C.1.t...
    const mockData = baseData();
    mockData.cookie_mode = 'consent';
    mockData.consent_service = 'Google';
    let ckVal = '';
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C$1$cl_test$123.456', consent: {hasResponse: true, services: ',Google,'}}));
    mock('setCookie', function(n, v) { ckVal = v; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertThat(ckVal).isEqualTo('C.1.cl_test.123.456');


- name: Fingerprint input string matches the shared vector
  code: |
    // F-378: COPY of vector 1 in test/sgtm/fixtures/fingerprint-vector.json
    // (bun test fails if this copy drifts). serverside_fingerprint v1.4 asserts
    // the same string. sec-ch-ua headers are present and must be ignored.
    const mockData = baseData();
    mockData.client_ip = '203.0.113.9';
    mockData.sgtm_host = 'tm.example.com';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    mock('getTimestampMillis', function() { return 1785230523000; });
    const hdr = {"user-agent":"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36","accept-language":"de-DE,de;q=0.9","sec-ch-ua":"\"Chromium\";v=\"158\", \"Not.A/Brand\";v=\"24\", \"Google Chrome\";v=\"158\"","sec-ch-ua-mobile":"?0","sec-ch-ua-platform":"\"Windows\"","x-geo-asn":"64500","x-geo-asn-org":"Example Net","x-geo-country":"DE","x-geoip-country":"Germany","x-scheme":"https"};
    mock('getRequestHeader', function(h) { return hdr[h.toLowerCase()] || ''; });
    let fpInput = '';
    mock('sha256Sync', function(s) { if (s.indexOf('user-agent:') > -1) fpInput = s; return 'x'; });
    runCode(mockData);
    assertThat(fpInput).isEqualTo("fp-day:20260728accept-language:de-DE,de;q=0.9client-ip:203.0.113.9sgtm-host:tm.example.comuser-agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36x-geoip-asn:64500x-geoip-country:Germanyx-geoip-country-code:DEx-geoip-org:Example Netx-scheme:https");
- name: POST consent route in cookie-consent mode without granted consent writes no cookie
  code: |
    const mockData = baseData();
    mockData.cookie_mode = 'consent';
    // A required consent service the payload does not grant → hasRequiredConsent
    // returns false, so the cookie must NOT be written (it hangs on the gate).
    mockData.consent_service = 'Analytics';
    mockPost('/aGTMconsent', JSON.stringify({uid: 'C.1.cl_test.123.456', consent: {hasResponse: true, services: ',Google,'}}));
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setCookie').wasNotCalled();

- name: POST consent route with an empty cookie requirement writes no cookie and says so in a header
  code: |
    const mockData = baseData();
    mockData.cookie_mode = 'always';
    // F-165: no Consent Service/Purpose/Vendor and no deliberate opt-out. The
    // essential-only answer of a CMP after deny all must not mint a user id.
    mockPost('/aGTMconsent', JSON.stringify({uid: 'F$1$cl_test$abc.20261020', consent: {hasResponse: true, services: ',Google Tag Manager,Cookie Consent Manager,'}}));
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setCookie').wasNotCalled();
    assertApi('setResponseHeader').wasCalledWith('x-agtm-uid-cookie', 'no-consent-requirement');

- name: POST consent route with an empty requirement and the deliberate opt-out mints the user id
  code: |
    const mockData = baseData();
    mockData.cookie_mode = 'always';
    mockData.cookie_without_condition = true;
    mockPost('/aGTMconsent', JSON.stringify({uid: 'F$1$cl_test$abc.20261020', consent: {hasResponse: true, services: ',Google Tag Manager,'}}));
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setCookie').wasCalled();

- name: URL Parameters env - the three GTM environment parameters are appended
  code: |
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'env';
    mockGet({id: 'GTM-XYZ123', gtm_auth: 'ABC', gtm_preview: 'env-1', gtm_cookies_win: 'x'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"env":"&gtm_auth=ABC&gtm_preview=env-1&gtm_cookies_win=x"');

- name: URL Parameters all - the env parameters come first, whatever the URL order
  code: |
    // Order decides what survives the length budget: a landing page carrying
    // gclid/_gl ahead of gtm_auth would otherwise push out the very parameter
    // the column exists for, and GTM answers that with a stub.
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'all';
    mockGet({id: 'GTM-XYZ123', gclid: 'abc', gtm_auth: 'A'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"env":"&gtm_auth=A&gclid=abc"');

- name: URL Parameters all - id, c and l are never forwarded
  code: |
    // l names the dataLayer: a caller copy would send GTM to an object nobody
    // reads - a silent, error-free total outage of the measurement.
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'all';
    mockGet({id: 'GTM-XYZ123', c: 'eyJ1IjoiIn0=', l: 'evilLayer', keep: '1'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"env":"&keep=1"');

- name: URL Parameters - a variable value that looks like parameters is used verbatim
  code: |
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'gtm_auth=FIXED';
    mockGet({id: 'GTM-XYZ123', gtm_auth: 'FROM_URL'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"env":"&gtm_auth=FIXED"');
    assertThat(body).doesNotContain('FROM_URL');

- name: URL Parameters - a value that is no parameter string is refused
  code: |
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'yes';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"GTM-XYZ123":{}');

- name: URL Parameters - a percent-escaped own parameter is refused too
  code: |
    // %69d= reaches the receiving server as id=, so comparing raw names alone
    // was bypassable.
    const mockData = baseData();
    mockData.gtm[0].gtm_use = 'a=1&%69d=GTM-FOREIGN';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"GTM-XYZ123":{}');

- name: URL Parameters - an unset column appends nothing
  code: |
    const mockData = baseData();
    mockGet({id: 'GTM-XYZ123', gtm_auth: 'ABC'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"GTM-XYZ123":{}');

- name: URL Parameters - a stored boolean true is the former yes and still means env
  code: |
    const mockData = baseData();
    mockData.gtm[0].gtm_use = true;
    mockGet({id: 'GTM-XYZ123', gtm_auth: 'ABC'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertThat(body).contains('"env":"&gtm_auth=ABC"');

- name: Bot check enabled but no client IP - 403
  code: |
    const mockData = baseData();
    mockData.botCheckEnabled = true;
    mockData.botCheck = 'https://bots.example/api';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '');
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(403);
    assertApi('returnResponse').wasCalled();

- name: ASN on the block list - 403 before the bot check
  code: |
    const mockData = baseData();
    mockData.asn_block = '132203\nAS150436';
    mockData.botCheckEnabled = true;
    mockData.botCheck = 'https://bots.example/api';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    mock('getRequestHeader', function(h) { return h === 'x-geo-asn' ? '150436' : ''; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(403);
    assertApi('returnResponse').wasCalled();
    assertApi('sendHttpGet').wasNotCalled();
    assertThat(body).isEqualTo('');

- name: ASN not on the block list - library served
  code: |
    const mockData = baseData();
    mockData.asn_block = 'AS150436';
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    mock('getRequestHeader', function(h) { return h === 'x-geo-asn' ? '15169' : ''; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertThat(body).contains('aGTM.f.config(');

- name: Unknown GTM container id - no response emitted
  code: |
    const mockData = baseData();
    mockGet({id: 'GTM-DOES-NOT-MATCH'}, '/aGTM.js', '203.0.113.9');
    runCode(mockData);
    assertApi('setResponseStatus').wasNotCalled();
    assertApi('returnResponse').wasNotCalled();

- name: Non-matching route - no response emitted
  code: |
    const mockData = baseData();
    mockGet({}, '/some/other/path', '203.0.113.9');
    runCode(mockData);
    assertApi('setResponseStatus').wasNotCalled();
    assertApi('returnResponse').wasNotCalled();

- name: CORS - a sibling subdomain under cookie_domain auto gets the allowance (real eTLD+1 API)
  code: |
    const mockData = baseData();
    mockPost('/aGTMconsent', JSON.stringify({e: {uid: 'C.1.cl_test.123456.789', consent: {hasResponse: true, services: ',Google,'}}}));
    const hdr = {origin: 'https://www.example.com', host: 'rp.example.com', 'sec-fetch-site': 'same-site'};
    mock('getRequestHeader', function(h) { return hdr[h.toLowerCase()] || ''; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setResponseHeader').wasCalledWith('Vary', 'Origin');
    assertApi('setResponseHeader').wasCalledWith('Access-Control-Allow-Origin', 'https://www.example.com');
    assertApi('setResponseHeader').wasCalledWith('Access-Control-Allow-Credentials', 'true');

- name: CORS - a foreign origin gets no allowance on the library answer
  code: |
    const mockData = baseData();
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    const hdr = {origin: 'https://evil.example', host: 'rp.example.com', 'sec-fetch-site': 'cross-site', referer: 'https://evil.example/'};
    mock('getRequestHeader', function(h) { return hdr[h.toLowerCase()] || ''; });
    runCode(mockData);
    assertApi('setResponseHeader').wasCalledWith('Vary', 'Origin');
    assertApi('setResponseHeader').wasNotCalledWith('Access-Control-Allow-Origin', 'https://evil.example');
    assertApi('setResponseHeader').wasNotCalledWith('Access-Control-Allow-Origin', '*');
    assertApi('setResponseHeader').wasNotCalledWith('Access-Control-Allow-Credentials', 'true');

- name: Cross-site consent POST from a foreign origin - 403 before the body is read
  code: |
    const mockData = baseData();
    mockPost('/aGTMconsent', JSON.stringify({e: {consent: {hasResponse: true, services: ',Google,'}}}));
    const hdr = {origin: 'https://evil.example', host: 'rp.example.com', 'sec-fetch-site': 'cross-site'};
    mock('getRequestHeader', function(h) { return hdr[h.toLowerCase()] || ''; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(403);
    assertApi('setResponseHeader').wasCalledWith('Cache-Control', 'no-store');
    assertApi('getRequestBody').wasNotCalled();

- name: Foreign embed - library served without session data, with notice and header
  code: |
    const mockData = baseData();
    mockGet({id: 'GTM-XYZ123'}, '/aGTM.js', '203.0.113.9');
    const hdr = {host: 'rp.example.com', 'sec-fetch-site': 'cross-site', referer: 'https://evil.example/page'};
    mock('getRequestHeader', function(h) { return hdr[h.toLowerCase()] || ''; });
    runCode(mockData);
    assertApi('setResponseStatus').wasCalledWith(200);
    assertApi('setResponseHeader').wasCalledWith('x-agtm-preset', 'withheld-cross-site');
    assertThat(body).contains('Served WITHOUT session data');
    assertThat(body).doesNotContain('/aGTMconsent');
    assertApi('setCookie').wasNotCalled();
setup: |-
  // ── Test helpers (shared, re-run before every scenario) ────────────────────
  // Server sandbox: JSON is not a global — require it for the POST-body mocks.
  const JSON = require('JSON');

  // What the Client wrote as the response body, for the scenarios that look at
  // the injected aGTM.f.config(...) call. Reset by mockGet()/mockPost().
  let body = '';

  // Fresh template `mockData` (config object) per scenario. `data` is a bound
  // sandbox global, so the local MUST be named something else (e.g. mockData).
  // No session_api_url: every scenario stays fully synchronous (no sendHttpGet /
  // sendHttpRequest, hence no cross-scenario Promise-microtask leakage).
  const baseData = function() {
    return {
      gtm: [{gtm_id: 'GTM-XYZ123', gtm_consent: true, gtm_use: 'no', gtm_url: ''}],
      cmp: '',
      tenant_id: 'cl_test',
      consent_store_enabled: true,
      cookie_name: '_tpf',
      cookie_mode: 'always',
      cookie_lifetime: 365,
      fingerprint_allowed: true,
      sendConsentEvent: true,
      useListener: false,
      consent_events: 'cmpEvent,cmpUpdate',
      gdl: '',
      nonce: 'ABC123',
      debug: false
    };
  };

  // Mock a browser → Client POST on the consent-store route (no Session API
  // configured → the handler is fully synchronous).
  const mockPost = function(path, bodyStr) {
    mock('getRequestPath', function() { return path; });
    mock('getRequestMethod', function() { return 'POST'; });
    mock('getRequestBody', function() { return bodyStr; });
    mock('getRequestQueryParameters', function() { return {}; });
    mock('getRequestHeader', function() { return ''; });
    mock('getRemoteAddress', function() { return '203.0.113.9'; });
    mock('getCookieValues', function() { return []; });
    mock('getTimestampMillis', function() { return 1714900000000; });
    mock('setCookie', function() {});
    // Mock the response lifecycle as no-ops. The GTM server-template test
    // harness shares the "client has returned" state ACROSS scenarios in a run,
    // so a real returnResponse() in one scenario makes the next scenario's real
    // claimRequest() throw "claim a request after a Client had returned". No-op
    // mocks keep every scenario isolated; assertApi still tracks the calls.
    mock('claimRequest', function() {});
    mock('returnResponse', function() {});
    mock('setResponseStatus', function() {});
    mock('setResponseHeader', function() {});
    mock('setResponseBody', function() {});
  };

  // Mock a browser → Client GET (routing / bot scenarios). remoteAddr '' drives
  // the no-client-IP bot-403 branch.
  const mockGet = function(query, path, remoteAddr) {
    body = '';
    mock('getRequestPath', function() { return path; });
    mock('getRequestMethod', function() { return 'GET'; });
    mock('getRequestQueryParameters', function() { return query; });
    mock('getRequestHeader', function() { return ''; });
    mock('getRemoteAddress', function() { return remoteAddr; });
    mock('getCookieValues', function() { return []; });
    mock('getTimestampMillis', function() { return 1714900000000; });
    mock('setCookie', function() {});
    // Mock the response lifecycle as no-ops. The GTM server-template test
    // harness shares the "client has returned" state ACROSS scenarios in a run,
    // so a real returnResponse() in one scenario makes the next scenario's real
    // claimRequest() throw "claim a request after a Client had returned". No-op
    // mocks keep every scenario isolated; assertApi still tracks the calls.
    mock('claimRequest', function() {});
    mock('returnResponse', function() {});
    mock('setResponseStatus', function() {});
    mock('setResponseHeader', function() {});
    mock('setResponseBody', function(b) { body = b; });
  };


___NOTES___

TG managed sGTM template !!! DO NOT DELETE THIS LINE !!!
# aGTM serverside GTM Client Template

This is the aGTM Client Template to use it with the serverside Google Tag Manager.

**Upgrade note (v1.5.1): Client Hints (sec-ch-ua*) are no longer part of the fingerprint, and the cookie ID is always written with dots (C.1.tenant.random.ms; older C$1$ / C.1$ cookies are read and migrated).** If this container also runs the `serverside_fingerprint` variable, update it to **v1.4 in the same publish** - never one of the two alone - and publish shortly after 00:00 UTC. Import both as .tpl into the existing templates. Shared input vector: test/sgtm/fixtures/fingerprint-vector.json in the aGTM repository.

**Upgrade note (v1.5): the UTC day is now part of the fingerprint hash.** If this container
also runs the `serverside_fingerprint` variable (e.g. as the fallback of `user_id`), update it
to **v1.3 in the same publish** - never the variable alone - and publish shortly after
00:00 UTC. Otherwise the Client and the variable produce different IDs for the same visitor
and their sessions split. The same ID results only if both are configured alike: the same non-empty client_ip variable (the Client falls back to the remote address when its field is empty, the variable does not), fip_limiter = fipLimiter, tenant_id = fipIdentifier, fipStart = F, the same sgtm_host, and debug_suffix empty.

Read more about aGTM in the <a href="https://github.com/Andiministrator/aGTM?tab=readme-ov-file#agtm---a-galactic-tagging-modulator">aGTM Documentation</a>.

Website integration code (put it into the <head>; replace TM.YOUR-DOMAIN.COM and GTM-XXXXXXXX). The `c` parameter carries page URL and referrer - without it the Client skips the Sources API and cannot see a page-URL opt-out:
```html
<script>
(function(){
  var src='https://TM.YOUR-DOMAIN.COM/aGTM.js?id=GTM-XXXXXXXX';
  var d='doc',f='ref',l='loc',s=document.createElement('script');
  s.src=src+'&c='+btoa(JSON.stringify({u:window[l+'ation'].href,r:window[d+'ument'][f+'errer']}));
  document.head.appendChild(s);
})();
</script>
```


