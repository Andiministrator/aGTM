# aGTM var - Consent Check

- **Version**: 1.1
- **Last Updated**: 13.07.2026
- **Author**: Andi Petzoldt <andi@petzoldt.net>

## What is it for?

This GTM Variable Template checks whether a specific value (e.g. a purpose, service, or vendor name) is present in aGTM's consent data. It allows you to use consent signals directly as GTM variables in triggers or tags.

---

## Configuration

### Field to check

The consent data field to search in:

| Option | Description |
|---|---|
| Purposes | Check in the consented purposes list |
| Services | Check in the consented services list |
| Vendors | Check in the consented vendors list |
| Purpose IDs | Check in the consented purpose IDs list |
| Service IDs | Check in the consented service IDs list |
| Vendor IDs | Check in the consented vendor ID list |

The ID lists are filled only by some CMP adapters: Purpose IDs by OneTrust/CookiePro, Consentmanager, Sourcepoint and JTL EU Cookie; Service IDs by CCM19, Usercentrics v2/v3, Acris Cookie and JTL EU Cookie; Vendor IDs by Consentmanager and Sourcepoint. With other CMPs they stay empty and the check is always "not granted".

### String value to check

The value to look for in the selected field. It is searched as a case-sensitive **substring** of the comma-wrapped list aGTM stores (`,a,b,`). Wrap it in commas (`,Google Analytics,`) for an exact match — `Google` alone would also match `Google Analytics`.

### Return Value

How the result should be returned:

| Option | Description |
|---|---|
| as Boolean (true/false) | Returns `true` if the value is found, `false` otherwise |
| as Integer (0/1) | Returns `1` if found, `0` otherwise |
| as Consent Mode (denied/granted) | Returns `"granted"` if found, `"denied"` otherwise |

> **Empty value:** if the *String value to check* is left empty, the variable
> returns "not granted" (`false`/`0`/`"denied"`). A check needs a concrete
> value to look for.

### Return as string?

Checkbox (`stringify`). When enabled, the result is returned as a string
(e.g. `"true"`, `"1"`, `"granted"`) instead of its native type. Useful when a
downstream tag expects a string value.

---

## Requirements

- aGTM must be loaded and initialized before this variable is evaluated.
- The consent data (`aGTM.d.consent`) must be populated by the configured CMP check function.

---

## License

This template is released under the Apache License 2.0. For more details, visit the [GitHub Repository](https://github.com/Andiministrator/aGTM/).
