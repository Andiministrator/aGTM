// F-378 / F-379 (aGTM 1.5.1) — two changes to what identifies a visitor.
//
// 1. The fingerprint no longer hashes sec-ch-ua / -mobile / -platform. The
//    Google tag sends part of its GA4 hits from a service worker that carries
//    no Client Hints; because empty fields are skipped, the same browser got
//    two F-IDs within one visit (page request vs. service-worker hit). The
//    shared vector in fixtures/fingerprint-vector.json pins the exact input
//    string, so serverside_fingerprint v1.4 can assert the same thing.
// 2. Cookie IDs have one spelling: C.1.<tenant>.<rand>.<ms>. Older spellings
//    (C$1$… from user_id v1.1 / aGTM <= 1.4, C.1$… from 1.5 with fip_limiter
//    `$`) are read, used and re-written in the dot form. Before, a C$1$ cookie
//    failed the isCookieUid whitelist: used as the session uid but never
//    refreshed, so it ran out and the visitor fell back to the fingerprint.
import { describe, test, expect } from 'bun:test';
import { readFileSync } from 'fs';
import { runClient, cookiesWritten } from './client-harness.js';

const VEC = JSON.parse(readFileSync(new URL('./fixtures/fingerprint-vector.json', import.meta.url), 'utf8'));
const GTM = [{ gtm_id: 'GTM-TEST', gtm_consent: true }];
const SESSION = { session_api_url: 'https://api.example/tp/session', tenant_id: 't' };
const CONSENT_OK = { hasResponse: true, services: ',analytics,', purposes: '', vendors: '' };

const fpString = (vec, headers) => {
  const r = runClient({
    data: { gtm: GTM, ...SESSION, ...vec.config },
    headers: headers || vec.headers,
    now: vec.now_ms,
    http: () => ({ statusCode: 200, body: '{}' })
  });
  expect(r.throws).toBeNull();
  return r.hashed.filter((s) => s.indexOf('user-agent:') > -1)[0];
};

describe('F-378 — Client Hints are not part of the fingerprint', () => {
  for (const vec of VEC.vectors) {
    test('shared vector: ' + vec.name, () => {
      expect(vec.expected.indexOf('fp-day:' + vec.day)).toBe(0);
      expect(fpString(vec)).toBe(vec.expected);
    });
  }

  test('page request (with Client Hints) and service-worker hit (without) give the same string', () => {
    const v = VEC.vectors[0];
    const sw = { ...v.headers };
    delete sw['sec-ch-ua'];
    delete sw['sec-ch-ua-mobile'];
    delete sw['sec-ch-ua-platform'];
    expect(fpString(v, sw)).toBe(fpString(v));
  });

  test('no sec-ch-ua key ever reaches the hash input', () => {
    expect(fpString(VEC.vectors[0])).not.toContain('sec-ch-ua');
  });

  test('the copy of vector 1 in the template ___TESTS___ has not drifted', () => {
    // GTM cannot read the fixture, so the template carries a copy. If the
    // fixture changes, this fails until the scenario is updated too.
    const tpl = readFileSync(new URL('../../sgtmClient/template.tpl', import.meta.url), 'utf8');
    const tests = tpl.slice(tpl.indexOf('___TESTS___'));
    expect(tests).toContain("- name: Fingerprint input string matches the shared vector");
    expect(tests).toContain(JSON.stringify(VEC.vectors[0].expected));
    expect(tests).toContain(String(VEC.vectors[0].now_ms));
  });
});

describe('F-379 — one spelling for the cookie ID', () => {
  const refresh = (cookie, extra) => runClient({
    data: { gtm: GTM, cookie_name: 'aGTMuid', cookie_mode: 'consent', ...SESSION, ...(extra || {}) },
    cookies: [cookie],
    http: (url) => ({ statusCode: 200, body: JSON.stringify({ sessionId: 's1', counter: 5, consent: CONSENT_OK }) })
  });

  test('legacy C$1$ cookie (user_id v1.1 / aGTM <= 1.4) is refreshed in the dot form', () => {
    const r = refresh('C$1$t$999999999999.1700000000000');
    expect(r.throws).toBeNull();
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.999999999999.1700000000000']);
  });

  test('C.1$ cookie (aGTM 1.5, fip_limiter $) is refreshed in the dot form', () => {
    const r = refresh('C.1$t$999999999999.1700000000000');
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.999999999999.1700000000000']);
  });

  test('a dot-form cookie is refreshed unchanged', () => {
    const r = refresh('C.1.t.999999999999.1700000000000');
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.999999999999.1700000000000']);
  });

  test('the session lookup uses the normalized id', () => {
    const urls = [];
    const r = runClient({
      data: { gtm: GTM, cookie_name: 'aGTMuid', cookie_mode: 'consent', ...SESSION },
      cookies: ['C$1$t$999999999999.1700000000000'],
      http: (url) => { urls.push(url); return { statusCode: 200, body: JSON.stringify({ sessionId: 's1', counter: 5, consent: CONSENT_OK }) }; }
    });
    expect(r.throws).toBeNull();
    const s = urls.join(' ');
    expect(s).not.toContain('C$1$');
    expect(s).toContain('C.1.t.999999999999.1700000000000');
  });

  test('a C$1$ cookie under the legacy name _TPU is read and normalized too', () => {
    const r = runClient({
      data: { gtm: GTM, cookie_name: '_tpf', cookie_mode: 'consent', ...SESSION },
      cookies: [{ name: '_TPU', value: 'C$1$t$999999999999.1700000000000' }],
      http: () => ({ statusCode: 200, body: JSON.stringify({ sessionId: 's1', counter: 5, consent: CONSENT_OK }) })
    });
    expect(r.throws).toBeNull();
    expect(cookiesWritten(r).filter((c) => c.name === '_tpf').map((c) => c.val)).toEqual(['C.1.t.999999999999.1700000000000']);
  });

  test('F-IDs are never touched by the normalization', () => {
    const r = runClient({
      data: { gtm: GTM, cookie_name: 'aGTMuid', cookie_mode: 'consent', consent_service: 'analytics', tenant_id: 't' },
      path: '/aGTMconsent', method: 'POST',
      reqBody: JSON.stringify({ uid: 'F$1$t$abc.20260728', sid: 's1', consent: { services: ',analytics,' } })
    });
    expect(r.throws).toBeNull();
    // A fingerprint is never written as a cookie (F-153) — a fresh C.* is minted instead.
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.123456789012.1785230523000']);
  });

  test('consent POST with a legacy body uid echoes and writes the dot form', () => {
    const r = runClient({
      data: { gtm: GTM, cookie_name: 'aGTMuid', cookie_mode: 'consent', consent_service: 'analytics', tenant_id: 't' },
      path: '/aGTMconsent', method: 'POST',
      reqBody: JSON.stringify({ uid: 'C$1$t$999999999999.1700000000000', sid: 's1', consent: { services: ',analytics,' } })
    });
    expect(r.throws).toBeNull();
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.999999999999.1700000000000']);
    expect(r.body).toContain('"uid":"C.1.t.999999999999.1700000000000"');
  });

  test('a new cookie ID is minted with dots even with fip_limiter $', () => {
    const r = runClient({
      data: { gtm: GTM, cookie_name: 'aGTMuid', cookie_mode: 'consent', consent_service: 'analytics', tenant_id: 't', fip_limiter: '$' },
      path: '/aGTMconsent', method: 'POST',
      reqBody: JSON.stringify({ uid: 'F$1$t$abc.20260728', sid: 's1', consent: { services: ',analytics,' } })
    });
    expect(cookiesWritten(r).map((c) => c.val)).toEqual(['C.1.t.123456789012.1785230523000']);
  });
});
