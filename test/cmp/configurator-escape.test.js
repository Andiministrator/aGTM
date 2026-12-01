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

describe("configurator: one version everywhere", () => {
  test("cnfgv, header comment, title and footer agree", () => {
    const cnfgv = html.match(/const cnfgv = '([^']+)'/)[1];
    expect(html).toContain(`  Version: ${cnfgv}\n`);
    expect(html).toContain(`<title>aGTM Konfigurator v${cnfgv}</title>`);
    expect(html).toContain(`v${cnfgv} · by InBiz`);
  });
});
