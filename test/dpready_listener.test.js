// test/dpready_listener.test.js — F-319-QA: the DOMContentLoaded / load
// listeners of chkDPready() must not turn the browser's Event object into an
// aDOMready / aPAGEready push. The browser passes an Event; aGTM.f.vOb(Event)
// is true (JSON gives {"isTrusted":true}), so domready()/pageready() treated
// it as a caller-supplied event and fired it even with dlStateEvents off.
import { describe, test, expect, beforeEach, afterEach } from 'bun:test';
import { resetAGTM } from './helpers.js';

describe('chkDPready listeners (dlStateEvents gate)', () => {
  let handlers, fired, origEvLstn, origFire, origState;
  beforeEach(() => {
    resetAGTM();
    handlers = {};
    fired = [];
    origEvLstn = aGTM.f.evLstn;
    origFire = aGTM.f.fire;
    origState = document.readyState;
    aGTM.f.evLstn = function (el, ev, fn) { handlers[ev] = fn; };
    aGTM.f.fire = function (o) { fired.push(o); };
    document.readyState = 'loading';
  });
  afterEach(() => {
    aGTM.f.evLstn = origEvLstn;
    aGTM.f.fire = origFire;
    document.readyState = origState;
  });
  const browserEvent = (type) => ({ isTrusted: true, type: type });

  test('dlStateEvents off: browser events push nothing', () => {
    aGTM.c.dlStateEvents = false;
    aGTM.f.chkDPready();
    handlers.DOMContentLoaded(browserEvent('DOMContentLoaded'));
    handlers.load(browserEvent('load'));
    expect(fired.length).toBe(0);
    expect(aGTM.d.dom_ready).toBe(true);
    expect(aGTM.d.page_ready).toBe(true);
  });

  test('dlStateEvents on: one aDOMready and one aPAGEready, without the Event fields', () => {
    aGTM.c.dlStateEvents = true;
    aGTM.f.chkDPready();
    handlers.DOMContentLoaded(browserEvent('DOMContentLoaded'));
    handlers.DOMContentLoaded(browserEvent('DOMContentLoaded'));
    handlers.load(browserEvent('load'));
    expect(fired.map((e) => e.event)).toEqual(['aDOMready', 'aPAGEready']);
    expect(fired[0].isTrusted).toBeUndefined();
  });

  test('a caller-supplied object still fires (Pageview tag path)', () => {
    aGTM.c.dlStateEvents = false;
    aGTM.f.domready({ event: 'pv' });
    expect(fired.map((e) => e.event)).toEqual(['pv']);
  });
});
