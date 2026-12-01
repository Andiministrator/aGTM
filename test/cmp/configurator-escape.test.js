// Guard for the configurator's share-link / import XSS (critic 2026-12-01).
// Values from a shared link or an imported JSON are foreign input. They were
// written raw into innerHTML templates (value="${data?.gtmURL}"), so a link
// carrying '"><img src=x onerror=…>' ran script on the github.io origin.
import { describe, test, expect } from "bun:test";
import { readFileSync } from "fs";

const html = readFileSync(new URL("../../configurator/index.html", import.meta.url), "utf8");

describe("configurator: foreign values are escaped before innerHTML", () => {
  test("every container field in the card template goes through escHtml", () => {
    // every value="${…data?.field…}" attribute of the container card
    const attrs = html.match(/value="\$\{[^"]*data\?\.[A-Za-z]+[^"]*\}"/g) || [];
    expect(attrs.length).toBe(5); // id, gtmURL, gtmJS, env, idParam
    const unescaped = attrs.filter((m) => !m.startsWith('value="${escHtml(data?.'));
    expect(unescaped).toEqual([]);
  });

  test("summary values go through escHtml", () => {
    expect(html).not.toContain('title="${item.value}"');
    expect(html).not.toContain(">${item.value}<");
    expect(html).toContain("${escHtml(item.value)}");
  });

  test("escHtml neutralises quotes and tags", () => {
    const def = html.match(/const escHtml = (\(val\) => [^\n]*?);\n/);
    expect(def).not.toBeNull();
    const escHtml = eval(def[1]);
    expect(escHtml('"><img src=x onerror=alert(1)>')).toBe("&quot;&gt;&lt;img src=x onerror=alert(1)&gt;");
  });

  test("schema rejects non-string container fields", () => {
    expect(html).toContain("['id', 'gtmURL', 'gtmJS', 'env', 'idParam'].forEach");
  });
});

describe("configurator: no known foreign value is interpolated raw", () => {
  // Static guard, not a DOM test (a behaviour test with a DOM is card F-352): any of these
  // names inside ${…} without escHtml(…) is a finding. Whitespace-tolerant.
  const raw = [/\$\{\s*cmpType\s*\}/, /\$\{\s*gtmId\s*\}/, /\$\{\s*item\.value\s*\}/,
    /\$\{\s*data\?\.(?!noConsent)[A-Za-z]+/, /\$\{\s*config\.(?!basis\.(modus|agtmVersion)\b)[A-Za-z]/];
  // Lines that interpolate these values outside HTML: logger, a fetch URL, comment lines of the
  // generated code (cmp.type is restricted to [A-Za-z0-9_-] by the schema) and a toast (escapes itself).
  const allowed = /^\s*(Logger\.debug\(|const url = `https:\/\/www\.googletagmanager\.com\/gtm\.js|lines\.push\(`   (ERROR|TODO):|ToastManager\.warning\()/;
  test.each(raw.map((r) => [String(r), r]))("no raw %s", (_, r) => {
    const hits = html.split("\n").filter((l) => r.test(l) && !allowed.test(l));
    expect(hits).toEqual([]);
  });
  test("schema restricts cmp.type and container id to plain identifiers", () => {
    expect(html).toContain("!/^[A-Za-z0-9_-]*$/.test(config.cmp.type)");
    expect(html).toContain("!/^[A-Za-z0-9_-]*$/.test(c.id)");
  });
});

describe("configurator: one version everywhere", () => {
  test("cnfgv, header comment, title and footer agree", () => {
    const cnfgv = html.match(/const cnfgv = '([^']+)'/)[1];
    expect(html).toContain(`  Version: ${cnfgv}\n`);
    expect(html).toContain(`<title>aGTM Konfigurator v${cnfgv}</title>`);
    expect(html).toContain(`v${cnfgv} · by InBiz`);
  });
});
