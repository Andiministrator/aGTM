# aGTM (v)Pageview and Page State Events

**Template Filename**: `aGTM tag - Pageview Events.tpl`
**Version**: 1.2
**Last Update**: 13.07.2026
**Author**: Andi Petzoldt
**Description**: This template allows you to send customizable Pageview events or use it as an event listener for `DOMready` and `PAGEready` states. It includes options to collect additional information, such as browser details, device data, bot detection, and more.

[Back to GTM Templates Overview](../../README-gtm-templates.md)

---

## Table of Contents
- [Introduction](#introduction)
- [Configuration Options](#configuration-options)
  - [Pageview Event Name](#pageview-event-name)
  - [When Should the Pageview Event Fire](#when-should-the-pageview-event-fire)
  - [Maximum Event Firings](#maximum-event-firings)
  - [Pageview Attributes](#pageview-attributes)
  - [Bot Detection](#bot-detection)
  - [Human Test](#human-test)
  - [AdBlocker Test](#adblocker-test)
  - [Cookie Settings](#cookie-settings)
- [Examples](#examples)

---

## Introduction

With this template, you can define when a Pageview event should be fired and specify what information it should include, such as browser or device data, page metadata like the Canonical or Robots tags, or even a bot detection. The event is sent when the tag fires; to send it at DOM ready or page load, use a *DOM Ready* or *Window Loaded* trigger (see [When Should the Pageview Event Fire](#when-should-the-pageview-event-fire)).

---

## Configuration Options

### Pageview Event Name
- **Parameter**: `eventname`
- **Default**: `aPageview`
- Defines the name of the Pageview event that will be pushed to the dataLayer.
- Note: the event was renamed from `vPageview` to `aPageview` in v1.4. Only the old use of
  `vPageview` as the load-time pageview is deprecated (removal in v2.0); `vPageview` stays the
  name of the *virtual* pageview event. The separate `vPageviewEvent`
  parameter (default `vPageview`) still names the *virtual* pageview event fired
  on SPA URL changes — see [Virtual Pageviews](#virtual-pageviews).

### When Should the Pageview Event Fire
- **Parameter**: `pv_fire`
- **Options**: `early` (As early as possible), `dom` (At DOMready), `page` (At PAGEready)
- **Default**: `early`
- **Current behaviour:** all three options send the event **immediately when the tag
  fires** — `dom` and `page` do not wait for DOM ready or page load, and the event
  keeps the Pageview Event Name. To send the event at DOM ready or page load, fire
  the tag with a *DOM Ready* or *Window Loaded* trigger.

### Maximum Event Firings
- **Parameter**: `max_fire`
- **Default**: `1`
- Sets the maximum number of times this event can fire for the same trigger and event name. Use `0` for unlimited firings.

### Pageview Attributes
You can define additional attributes to be included in the dataLayer with the Pageview event.

| Internal Field           | DataLayer Field Name | Description                                      |
|--------------------------|----------------------|--------------------------------------------------|
| `f_pagetitle`            | `pagetitle`          | Captures the page title.                         |
| `f_canonical`            | `canonical`          | Retrieves the value of the Canonical tag.        |
| `f_robots`               | `robots`             | Retrieves the value of the Robots tag.           |
| `f_browser`              | `browser`            | Captures the browser type.                       |
| `f_browser_version`      | `browser_version`    | Captures the browser version.                    |
| `f_device`               | `device`             | Device type: `Desktop`, `Mobile`, `Bot`, or `Bot (JS Time)` (JS timing check). |
| `f_os`                   | `os`                 | Captures the operating system.                   |
| `f_screen_width`         | `screen_width`       | Retrieves the screen width in pixels.            |
| `f_screen_height`        | `screen_height`      | Retrieves the screen height in pixels.           |
| `f_viewport_width`       | (your name)          | Viewport width in pixels.                        |
| `f_viewport_height`      | (your name)          | Viewport height in pixels.                       |
| `f_viewport_relation`    | (your name)          | Page height ÷ viewport height, rounded.          |
| `f_page_width`           | (your name)          | Document (page) width in pixels.                 |
| `f_page_height`          | (your name)          | Document (page) height in pixels.                |
| `f_locale`               | `locale`             | Captures the browser language and country code.  |
| `f_js_ex_time`           | (your name)          | Real execution time of a 100 ms delay; selecting it switches the JS timing check on and delays the event by 100 ms. |
| `f_dnt`                  | `dnt`                | DoNotTrack: `true` whenever the browser exposes any DNT value — also `"0"` (DNT explicitly off); `false` only if none is exposed. Not a reliable DNT signal. |
| `f_cm` / `f_cmstr`       | (your name)          | Google's internal consent state (`google_tag_data.ics`) as object / JSON string. |
| `f_count`                | `count`              | Event counter for this Pageview event.           |

Instead of a predefined field you can also select a GTM variable; its value is sent as is.

### Bot Detection
- **Parameter**: `use_js_check`
- Enables bot detection using JavaScript execution time checks.

### Virtual Pageviews
- **Parameter**: `vPageviews`
- Virtual Pageviews (if the URL changes but no page (re)load takes place)

### Human Test
- **Parameter**: `useHumanTest`
- Allows you to check if the user is a human based on interactions like mouse movement or scroll events.
- The event is sent once per firing of the tag, not once per page: if the tag fires on a second trigger (e.g. a virtual pageview), the test is armed again and the event can be sent again.
  - **Event Name**: `humanEvent`
  - **DataLayer Field Name**: `humanField`

### AdBlocker Test
- **Parameter**: `useAdBlockTest`
- Detects if an AdBlocker is active.
  - **Event Name**: `adblockEvent`
  - **DataLayer Field Name**: `adblockField`

### Cookie Settings
- **Parameter**: `useCookie`
- Sets a session cookie (value `1`) on the first page; on later pages of the session the JS timing check (unless switched on by the `f_js_ex_time` field), the human test and the ad blocker test are skipped.
  - **Cookie Name**: `cookieName`
  - **Default**: `_tr_Test_Result`

---

## Examples

### Example 1: Basic Pageview Event
To send a basic Pageview event with additional attributes:

```json
{
  "eventname": "aPageview",
  "pv_fire": "page",
  "max_fire": 1,
  "pv_attributes": [
    {"pv_attribute": "f_pagetitle", "pv_dl_name": "page_title"},
    {"pv_attribute": "f_browser", "pv_dl_name": "browser"}
  ]
}
```

### Example 2: Human and AdBlock Detection
To include a human test and AdBlock detection:

```json
{
  "useHumanTest": true,
  "humanEvent": "human_check",
  "humanField": "human_detected",
  "useAdBlockTest": true,
  "adblockEvent": "adblock_check",
  "adblockField": "adblock_detected"
}
```

---

For more details, refer to the [GTM Templates Overview](../../README-gtm-templates.md).
