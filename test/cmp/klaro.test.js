// test/cmp/klaro.test.js — consent_check for Klaro! (klaro.getManager()).
//
// Written for a defect found in QA (2026-11-30): the purpose loop read the whole
// service array (s_p[p]) instead of one service (s_p[p][i]). kl.consents[["a","b"]]
// looks up the key "a,b", finds nothing, and the purpose counted as granted
// although every service behind it was declined (fail-open for gtmPurposes,
// consent_purpose and uidc). A purpose with a single service was not affected.
import { describe, test, expect, beforeEach } from 'bun:test';
import { resetAGTM } from '../helpers.js';
import { loadCMP, runConsentCheck } from './harness.js';

function klaro(consents, services, confirmed) {
  return {
    getManager: () => ({
      confirmed: confirmed !== false,
      config: { services: services },
      consents: consents,
    }),
  };
}

const SERVICES = [
  { name: 'ga', purposes: ['analytics'] },
  { name: 'hotjar', purposes: ['analytics'] },
  { name: 'Google Tag Manager', purposes: ['functional'] },
  { name: 'UserID', purposes: ['analytics'] },
];

describe('cc_klaro', () => {
  beforeEach(() => { resetAGTM(); loadCMP('klaro'); });

  test('a purpose with several services is NOT granted when they are declined', () => {
    const r = runConsentCheck('klaro', klaro({ ga: false, hotjar: false, 'Google Tag Manager': true, UserID: false }, SERVICES));
    expect(r.ok).toBe(true);
    expect(r.consent.purposes).not.toContain(',analytics,');
    expect(r.consent.purposes).toContain(',functional,');
  });

  test('a purpose is NOT granted when only one of its services is declined', () => {
    const r = runConsentCheck('klaro', klaro({ ga: true, hotjar: false, 'Google Tag Manager': true, UserID: true }, SERVICES));
    expect(r.consent.purposes).not.toContain(',analytics,');
  });

  test('a purpose is granted when all its services are accepted', () => {
    const r = runConsentCheck('klaro', klaro({ ga: true, hotjar: true, 'Google Tag Manager': true, UserID: true }, SERVICES));
    expect(r.consent.purposes).toContain(',analytics,');
    expect(r.consent.services).toBe(',ga,hotjar,Google Tag Manager,UserID,');
  });

  test('services are reported by their literal name', () => {
    const r = runConsentCheck('klaro', klaro({ ga: false, hotjar: false, 'Google Tag Manager': true, UserID: true }, SERVICES));
    expect(r.consent.services).toBe(',Google Tag Manager,UserID,');
  });

  test('no answer before the visitor confirmed', () => {
    const r = runConsentCheck('klaro', klaro({}, SERVICES, false));
    expect(r.ok).toBe(false);
  });
});
