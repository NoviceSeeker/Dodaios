import { describe, expect, it } from "vitest";
import en from "./locales/en.json";
import tr from "./locales/tr.json";

function leaves(node: unknown, prefix = "", out: Map<string, unknown> = new Map()): Map<string, unknown> {
  if (node && typeof node === "object" && !Array.isArray(node)) {
    for (const [k, v] of Object.entries(node as Record<string, unknown>)) leaves(v, prefix ? `${prefix}.${k}` : k, out);
  } else out.set(prefix, node);
  return out;
}
const ph = (s: string) => [...new Set(Array.from(s.matchAll(/\{\{?\w+\}?\}/g), (m) => m[0]))].sort();

describe("Turkish (tr) partial catalog", () => {
  const enL = leaves(en);
  const trL = leaves(tr);
  it("only has keys that exist in English", () => {
    expect([...trL.keys()].filter((k) => !enL.has(k))).toEqual([]);
  });
  it("has non-empty strings and the same {placeholders} as English", () => {
    for (const [k, v] of trL) {
      expect(typeof v, k).toBe("string");
      expect((v as string).length, k).toBeGreaterThan(0);
      expect(ph(v as string), k).toEqual(ph(String(enL.get(k))));
    }
  });
});
