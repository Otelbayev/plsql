#!/usr/bin/env python3
"""Sarlavhalarga doimiy id beradi va menyu/qidiruv uchun assets/sections.js ni qayta yaratadi.
Bob matnidagi h3/h4 sarlavhalarni o'zgartirsangiz, shu skriptni qayta ishga tushiring."""
import html, json, re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAGES = [f"ch{n:02d}" for n in range(1, 29)] + ["appa", "appb", "appc"]

def slug(text):
    text = re.sub(r"['’ʻ`]", "", text.lower())
    return re.sub(r"[^a-z0-9]+", "-", text).strip("-")[:60].strip("-") or "bolim"

index = {}
for page in PAGES:
    path = ROOT / f"{page}.html"
    src = path.read_text(encoding="utf-8")
    used, items = {}, []

    def mark(m):
        level, inner = m[1], m[3]
        title = html.unescape(re.sub(r"<[^>]+>", "", inner)).strip()
        key = slug(title)
        used[key] = used.get(key, 0) + 1
        ident = key if used[key] == 1 else f"{key}-{used[key]}"
        items.append([int(level), ident, title])
        return f'<h{level} id="{ident}">{inner}</h{level}>'

    out = re.sub(r"<h([34])([^>]*)>(.*?)</h\1>", mark, src, flags=re.S)
    if out != src:
        path.write_text(out, encoding="utf-8")
    index[page] = items

(ROOT / "assets" / "sections.js").write_text(
    "// tools/build_index.py yaratgan fayl, qo'lda tahrirlamang.\nwindow.PLSQL_SECTIONS="
    + json.dumps(index, ensure_ascii=False, separators=(",", ":")) + ";\n", encoding="utf-8")
print(sum(map(len, index.values())), "sarlavha")
