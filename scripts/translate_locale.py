#!/usr/bin/env python3
"""Fill the missing Turkish (or any other) UI strings with YOUR OWN OpenAI-compatible model.

Usage (no key is stored or sent anywhere except to the URL you give):
    set TR_API_KEY=...            (or export; leave empty for local servers such as Ollama/9router)
    python scripts/translate_locale.py --lang tr --lang-name Turkish \
        --base-url http://localhost:20128/v1 --model <model-name> [--only sidebar,agent_chat]

It walks dodaios/ui/web/frontend/src/i18n/locales/**/en.json, finds the keys that are
not yet in <lang>.json next to it, translates them in batches and writes them back.
Placeholders such as {name} or {{count}} are checked; a batch whose placeholders differ is retried
and, if still wrong, skipped (English fallback stays in place). Safe to run again and again.
"""
import argparse, json, os, re, sys, time, urllib.request
from pathlib import Path

LOC = Path(__file__).resolve().parent.parent / "dodaios/ui/web/frontend/src/i18n/locales"
PH = re.compile(r"\{\{?\w+\}?\}")

def leaves(n, p=""):
    if isinstance(n, dict):
        for k, v in n.items():
            yield from leaves(v, f"{p}.{k}" if p else k)
    elif isinstance(n, str):
        yield p, n

def setp(d, path, v):
    ks = path.split(".")
    for k in ks[:-1]:
        d = d.setdefault(k, {})
    d[ks[-1]] = v

def ask(args, items):
    prompt = (f"Translate these UI strings from English to {args.lang_name}. Keep every placeholder like {{name}} or "
              "{{count}} exactly unchanged. Keep product names (Dodaios, MCP, API, CLI, Git) as they are. "
              "Answer ONLY with a JSON array of strings, same order and same length.\n" + json.dumps([v for _, v in items], ensure_ascii=False))
    body = json.dumps({"model": args.model, "temperature": 0.2, "messages": [{"role": "user", "content": prompt}]}).encode()
    req = urllib.request.Request(args.base_url.rstrip("/") + "/chat/completions", body,
                                 {"Content-Type": "application/json", "Authorization": "Bearer " + os.environ.get("TR_API_KEY", "none")})
    out = json.load(urllib.request.urlopen(req, timeout=300))["choices"][0]["message"]["content"]
    out = out[out.index("["): out.rindex("]") + 1]
    return json.loads(out)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--lang", default="tr"); ap.add_argument("--lang-name", default="Turkish")
    ap.add_argument("--base-url", required=True); ap.add_argument("--model", required=True)
    ap.add_argument("--only", default=""); ap.add_argument("--batch", type=int, default=40)
    args = ap.parse_args()
    only = {s for s in args.only.split(",") if s}
    for en_path in sorted(LOC.rglob("en.json")):
        tgt = en_path.with_name(f"{args.lang}.json")
        en = json.loads(en_path.read_text("utf8"))
        have = json.loads(tgt.read_text("utf8")) if tgt.exists() else {}
        have_keys = {k for k, _ in leaves(have)}
        todo = [(k, v) for k, v in leaves(en) if k not in have_keys and (not only or k.split(".")[0] in only)]
        if not todo:
            continue
        print(f"{en_path.relative_to(LOC)}: {len(todo)} strings")
        for i in range(0, len(todo), args.batch):
            chunk = todo[i:i + args.batch]
            for attempt in range(3):
                try:
                    res = ask(args, chunk)
                    if len(res) == len(chunk) and all(sorted(PH.findall(a[1])) == sorted(PH.findall(str(b))) for a, b in zip(chunk, res)):
                        for (k, _), t in zip(chunk, res):
                            setp(have, k, t)
                        break
                except Exception as e:
                    print("  retry:", e, file=sys.stderr); time.sleep(2)
            else:
                print("  skipped a batch (placeholders/format) — English stays", file=sys.stderr)
            tgt.write_text(json.dumps(have, ensure_ascii=False, indent=2), "utf8")
if __name__ == "__main__":
    main()
