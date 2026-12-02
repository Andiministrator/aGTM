// Guards for two configurator UI bugs found on 2026-12-02 (v2.2.6).
// 1. The page only has a dark design, but the `dark` class depended on a stored
//    setting that defaulted to off: no `dark:` style applied, inputs showed white
//    with light text.
// 2. classList.add/remove with an empty class name throws; the export tab
//    "Minified" could not be selected.
import { describe, test, expect } from "bun:test";
import { readFileSync } from "fs";

const html = readFileSync(new URL("../../configurator/index.html", import.meta.url), "utf8");

describe("configurator UI", () => {
  test("<html> carries the dark class in the markup", () => {
    expect(html).toMatch(/<html lang="de" class="dark">/);
  });

  test("no light/dark toggle that could remove the dark class", () => {
    expect(html).not.toContain('id="darkModeToggle"');
    expect(html).not.toMatch(/classList\.(toggle|remove)\(\s*['"]dark['"]/);
  });

  test("no classList call passes an empty class name", () => {
    const calls = html.match(/classList\.(add|remove|toggle)\([^)]*\)/g) || [];
    expect(calls.length).toBeGreaterThan(0);
    expect(calls.filter((c) => /(^|[(,]\s*)(''|"")\s*(,|\))/.test(c.slice(c.indexOf("("))))).toEqual([]);
  });
});
