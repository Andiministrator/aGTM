# aGTM – Quickstart auf Deutsch

![aGTM - a Galactic Tagging Modulator](assets/aGTM-100px.png)

> Die vollständige englische Dokumentation findest du in [README.md](README.md) und [README-for-Developers.md](README-for-Developers.md).

---

## Was ist aGTM?

aGTM (*a Galactic Tagging Modulator*) ist eine JavaScript-Library, die den Google Tag Manager (GTM) standardmäßig erst dann in die Seite lädt, wenn die Consent-Entscheidung des Nutzers vorliegt. Welche Bedingungen dabei erfüllt sein müssen, legt deine Consent-Konfiguration fest; einige dokumentierte Optionen lockern das bewusst – siehe [When aGTM loads GTM without a consent decision](README.md#when-agtm-loads-gtm-without-a-consent-decision). Events, die vor der Einwilligung gefeuert werden, parkt aGTM und übergibt sie nach dem GTM-Load einmal als `hastyEvents` im Event `aGTM_ready`. In den dataLayer nachgespielt werden sie erst durch den Tag **„aGTM - DL Repeat“** (oder eigenen Code) – ohne ihn bleiben sie geparkt.

**Kernfunktionen:**
- GTM-Einbindung erst nach Consent
- Unterstützt Google Consent Mode
- 26 CMP-Adapter (Cookiebot, OneTrust, Usercentrics, Borlabs, …) plus ein generischer Cookie-Regex-Check für eigene Banner
- Event-Queue: Events vor dem Consent werden geparkt (Nachspielen per DL-Repeat-Tag)
- POST-Transport direkt zu Server-Side GTM
- Session & User Data Feature

**Lizenz:** Apache 2.0 | **Repository:** [github.com/Andiministrator/aGTM](https://github.com/Andiministrator/aGTM)

---

## Schnellstart in 5 Minuten

### Schritt 1: Configurator nutzen (empfohlen)

Der einfachste Einstieg ist der [aGTM Configurator](https://andiministrator.github.io/aGTM/configurator/index.html) – er generiert den fertigen Einbindungscode für deine CMP.

### Schritt 2: Code einbinden

Den generierten Code so früh wie möglich im `<head>` einbinden, **vor** allen anderen Tracking-Skripten:

```html
<!-- aGTM Start -->
<script type="text/javascript">
// 1. aGTM Library (minifiziert)
window.aGTM=window.aGTM||{f:{}};/* ... aGTM.min.js Inhalt ... */

// 2. CMP-Funktion (je nach Anbieter, z.B. cc_cookiebot.min.js)
aGTM.f.consent_check=function(e){/* ... */};

// 3. Konfiguration
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  gtmPurposes: 'statistics'           // Consent-Bedingung: Cookiebot meldet Kategorien (purposes)
  // `cmp` NICHT setzen, wenn die CMP-Funktion wie hier im selben Code steht — sonst lädt
  // aGTM zusätzlich `cmp/cc_<name>.min.js` vom Server und wartet darauf.
});

// 4. Init
aGTM.f.init();
</script>
<!-- aGTM End -->
```

---

## Beispiele nach CMP-Anbieter

Diese Beispiele gelten für die Ordner-Variante: `aGTM.min.js` plus das hochgeladene `cmp/`-Verzeichnis; `path` nennt das Verzeichnis, in dem der Ordner `cmp/` liegt (z. B. `path: '/js/agtm/'`; leer = relativ zur Seite). Mit `cmp` lädt aGTM dann `cmp/cc_<name>.min.js` selbst nach. Im Ein-Datei-Snippet oben `cmp` weglassen.

### Cookiebot

```javascript
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  gtmPurposes: 'statistics',
  cmp: 'cookiebot'
});
aGTM.f.init();
```

### OneTrust / CookiePro

```javascript
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  gtmPurposes: 'Performance Cookies',   // Name der OneTrust-Kategorie, wie im Banner
  cmp: 'onetrust_cookiepro'
});
aGTM.f.init();
```

### Usercentrics v2

```javascript
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  gtmServices: 'Google Tag Manager',
  cmp: 'usercentrics'   // Usercentrics v3: 'usercentrics3'
});
aGTM.f.init();
```

### Borlabs Cookie 3

```javascript
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  gtmPurposes: 'statistics',   // Borlabs meldet IDs: Dienstgruppen-IDs als purposes, Service-IDs als services – keine Anzeigenamen
  cmp: 'borlabs3'
});
aGTM.f.init();
```

### Ohne Consent-Prüfung

```javascript
aGTM.f.config({
  gtm: { 'GTM-XXXXXXXX': {} },
  cmp: 'none'   // GTM wird sofort geladen, kein Consent erforderlich
});
aGTM.f.init();
```

**Alle unterstützten CMPs** (26 Adapter plus generischer Cookie-Regex-Check): Borlabs 2/3, CCM19, Clickskeks, Complianz, Consentmanager, Cookiebot, Cookiefirst, JTL Consent, JTL EU Cookie, Klaro, Magento CC Cookie, Matomo, OneTrust/CookiePro, Orestbida CookieConsent, Perspective Funnel, Secure Privacy, Shopify Consent, Shopware 5/6, Shopware Acris, Sourcepoint, Tramino, Usercentrics v2/v3, PP Consent Manager (PixelPoint). Vollständige Liste: [cmp/README-cmp.md](cmp/README-cmp.md)

---

## Wichtigste Konfigurationsoptionen

| Option | Typ | Standard | Beschreibung |
|---|---|---|---|
| `gtm` | object | – | GTM Container-ID(s), z.B. `{ 'GTM-XYZ': {} }` |
| `cmp` | string | `""` | CMP-Anbieter (Kleinschreibung), z.B. `'cookiebot'`. `'none'` = kein Consent. |
| `gtmPurposes` | string | `""` | Consent-Zwecke, die für GTM-Load nötig sind (kommagetrennt) |
| `gtmServices` | string | `""` | Consent-Services, die für GTM-Load nötig sind (kommagetrennt) |
| `gtmVendors` | string | `""` | Consent-Anbieter, die für GTM-Load nötig sind (kommagetrennt) |
| `allowEmptyConsentConditions` | boolean | `false` | GTM laden, obwohl `gtmPurposes`/`gtmServices`/`gtmVendors` **alle** leer sind. Seit v1.5 gilt sonst fail-closed: Ohne Bedingung lädt GTM **nicht** (bis v1.4 lud es für alle, auch nach „Alle ablehnen“). Mindestens eine Bedingung eintragen oder das hier bewusst auf `true` setzen |
| `uidc` | object | `null` | Einwilligungs-Anforderung für ein serverseitiges User-ID-Cookie, z. B. `{ service: 'UserID' }`. Gesetzt hängt aGTM an jeden `gtm.js`-Aufruf, für den eine `gtmURL` gesetzt ist, `&uidc=1` (erteilt) bzw. `&uidc=0` an — auch wenn das Googles Adresse ist (so im Client-Default der Spalte *GTM Container URL*). Ohne `gtmURL` (Standalone-Default) kein Parameter. Momentaufnahme beim Laden. Der aGTM sGTM Client setzt die Option selbst. Details: README.md §uidc |
| `sendConsentEvent` | boolean | `false` | Separates Consent-Event in den dataLayer pushen |
| `jsErrors` | boolean | `true` | JavaScript-Fehler als `exception`-Event erfassen (Meldung, Skript-URL, Zeile/Spalte, `navigator`-Angaben); Events warten auf Consent — Ausnahme: `aGTM_ready` trägt Warteschlange und alle Fehlermeldungen und erreicht einen `noConsent`-Container meist schon vor der Entscheidung. `false` = kein Fehler-Listener |
| `dlStateEvents` | boolean | `false` | Events für DOMready und PAGEready feuern |
| `aPageview` | boolean | `false` | `aPageview`-Event nach GTM-Load feuern |
| `transport_url` | string | `""` | Endpunkt für direkten HTTP-POST (z.B. sGTM Collect) |
| `transport_enc` | boolean | `false` | POST-Payload verschleiern (Base64 + Caesar-Verschiebung; Verschleierung, keine Verschlüsselung) |
| `transport_salt` | number | `0` | Salt für die Verschleierung (ganzzahlig, >= 1) |
| `user_id` | string | `""` | Optionale eingeloggte CRM-ID; aGTM legt sie nur unter `aGTM.c.user_id` ab und nutzt sie nicht selbst |
| `session_salt` | number | `0` | Salt für die Verschleierung des Consent-Store-POSTs; auch Fallback für `transport_salt` |
| `consent_store_url` | string | `""` | POST-Endpunkt für Consent-Diffs (sGTM Client persistiert in Session API). Im sGTM-Client-Betrieb baut aGTM sie im Browser aus der Skript-Adresse: die Adresse ohne `/aGTM.js` und ohne Query, dann `/aGTMconsent` angehängt (z. B. `…/rp/aGTM.js?id=…` → `…/rp/aGTMconsent`) — funktioniert mit Reverse Proxy transparent. Bei einer fremden Cross-Site-Einbindung, die nicht freigegeben ist, wird keine gesetzt |
| `consent_store_enc` | boolean | `false` | Consent-Store POST-Payload mit `session_salt` verschleiern (keine Verschlüsselung). **Auf `false` lassen:** der sGTM Client antwortet darauf mit 501 und speichert nichts |
| `consent_poll_ms` | number | `2000` | Intervall (ms) für CMP-State-Change-Polling nach erfolgreichem Init. `0` = aus. Nur aktiv wenn `consent_store_url` gesetzt und `useListener` nicht gesetzt ist. Fängt CMPs ab, die ihre Updates direkt per `dataLayer.push()` feuern (CCM19, Cookiebot, Usercentrics, …) und damit `aGTM.f.fire()` umgehen |
| `session` | object | `null` | Vom sGTM Client vorbelegtes Session-Objekt (`{sid, uid, consent?, ...}`) — wenn `consent` gültig, GTM injiziert ohne CMP-Wait |

---

## Events feuern mit `aGTM.f.fire()`

Alle Events gehen über `aGTM.f.fire()` statt direkt in `dataLayer.push()`. aGTM übernimmt Consent-Gating und Queuing; das Nachspielen geparkter Events übernimmt der Tag „aGTM - DL Repeat“:

```javascript
// Normales Event (wartet auf Consent)
aGTM.f.fire({ event: 'purchase', revenue: 99.90, currency: 'EUR' });

// Event direkt per POST zu sGTM senden (zusätzlich zum dataLayer)
aGTM.f.fire({ event: 'purchase', revenue: 99.90, _post: true });

// Event ohne Consent-Prüfung (für funktionale/rechtliche Events)
aGTM.f.fire({ event: 'cookie_consent_given', _noConsent: true });
```

**`_post: true`** nutzt die globalen `transport_*`-Einstellungen aus der Config. Du kannst auch per-Event überschreiben:

```javascript
aGTM.f.fire({
  event: 'purchase',
  revenue: 99.90,
  _post: { url: 'https://collect.example.com', enc: true, salt: 42 }
});
```

---

## Häufige Probleme

### GTM lädt nicht / Consent wird nicht erkannt

1. Stimmt der `cmp`-Wert mit dem Anbieter überein? → [Liste der CMPs](cmp/README-cmp.md)
2. Stimmen `gtmPurposes` / `gtmServices` mit den Bezeichnungen im CMP überein? (Groß-/Kleinschreibung beachten!)
3. CMP-Funktion korrekt eingebunden? Ein-Datei-Variante: die CMP-Funktion steht vor `aGTM.f.init()`, `cmp` ist **nicht** gesetzt. Ordner-Variante: `cmp` gesetzt und `path` zeigt auf das Verzeichnis mit dem hochgeladenen `cmp/`-Ordner (Netzwerk-Tab: `cc_<name>.min.js` darf keinen 404 liefern — sonst läuft nie ein Consent-Check).
4. Debug-Modus aktivieren: `aGTM.f.config({ debug: true })` — dann wird der Opt-Out-Cookie ignoriert.
5. `aGTM_debug.js` im Browser-Konsolenfenster ausführen — decodiert den `aGTM.l`-Log.

### Events kommen doppelt an

Prüfe, ob `aGTM.f.fire()` mehrfach aufgerufen wird. aGTM entdoppelt nicht: jeder `aGTM.f.fire()`-Aufruf erzeugt ein Event. Übersprungen wird nur ein Objekt, das bereits `aGTMts` oder ein `eventModel` trägt (also schon einmal durch aGTM lief) — deshalb diese Felder nie selbst setzen. Häufige Ursachen: Tag feuert auf zwei Triggern; Tag reagiert auf das Original und auf die DL-Repeat-Wiederholung (`aGTMrepeated: true`).

### Events gehen verloren (kommen nicht im GTM an)

Events vor Consent landen in `aGTM.d.f` (Queue). Nach GTM-Load werden sie als `hastyEvents` im `aGTM_ready`-Event übergeben. Prüfe, ob der Tag **„aGTM - DL Repeat“** (aus `gtm/tags/dl-repeat/`) im Container eingerichtet ist und feuert (Quelle `aGTM.d.f`).

### Search Console: Bestätigung über Google Tag Manager geht verloren

Wer die Inhaberschaft in der Google Search Console über das GTM-Snippet bestätigt hat, verliert diese Bestätigung mit aGTM: Das Standard-Snippet steht nicht mehr im HTML, und GTM wird erst nach der Consent-Entscheidung per Script nachgeladen. Search Console prüft die Bestätigung regelmäßig erneut. Vor der Umstellung eine andere Methode hinzufügen: DNS-TXT-Eintrag (empfohlen), HTML-Datei oder Meta-Tag.

### POST kommt nicht an

- `transport_url` konfiguriert? → `aGTM.c.transport_url` im Browser-Konsolenfenster prüfen
- CORS: der Endpunkt muss POST-Anfragen von der Website-Domain erlauben, inkl. Preflight (`OPTIONS`) — aGTM sendet `Content-Type: application/json`
- Ohne `_post` am Event wird nichts gesendet; `transport_url` allein schickt nichts ab
- Verschleierung: `transport_enc: true` erfordert den gleichen Salt auf Server- und Client-Seite. Ohne Salt (`transport_salt`, ersatzweise `session_salt`) geht der Payload unverschleiert raus, ohne Warnung

---

## Weiterführende Dokumentation

| Dokument | Inhalt |
|---|---|
| [README.md](README.md) | Vollständige englische Dokumentation (alle Config-Optionen, Consent-Handling, FAQ) |
| [README-for-Developers.md](README-for-Developers.md) | Technische Doku: Architektur, Callbacks, Build-Prozess (Call-Graphs: [ARCHITECTURE.md](ARCHITECTURE.md)) |
| [CHANGELOG.md](CHANGELOG.md) | Versionshistorie |
| [cmp/README-cmp.md](cmp/README-cmp.md) | Alle unterstützten CMPs mit Konfigurations-Details |
| [ROADMAP.md](ROADMAP.md) | Geplante Features |
