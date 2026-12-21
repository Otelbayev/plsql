#!/usr/bin/env python3
"""Har bir bob uchun sql/topshiriqlar/<bob>.sql faylini yig'adi.

Fayl boshida bob mavzulari (assets/sections.js dan), keyin 10 ta topshiriq
izoh ko'rinishida (tools/topshiriqlar/*.txt dan) va har biri ostida yechim
yozish uchun bo'sh joy bo'ladi. Topshiriqlar o'zgarsa, qayta ishga tushiring:
    python3 tools/build_sql.py
DIQQAT: fayllar qayta yoziladi, ichiga yozilgan yechimlar o'chadi.
"""
import json, re, textwrap
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "sql" / "topshiriqlar"
LEVEL = {"1": "Oson", "2": "O'rta", "3": "Qiyin"}
W = 76
LINE = "-- " + "=" * (W - 3)

def tasks():
    res, cur = {}, None
    for f in sorted((ROOT / "tools" / "topshiriqlar").glob("*.txt")):
        for line in f.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if not line or line.startswith("#"):
                continue
            if line.startswith("==="):
                cur = line[3:].strip(); res[cur] = []; continue
            lvl, text, _hint = [x.strip() for x in line.split(" | ", 2)]
            res[cur].append((lvl, text.replace("`", "")))
    return res

def sections():
    s = (ROOT / "assets" / "sections.js").read_text(encoding="utf-8")
    return json.loads(s[s.index("{"):s.rindex("}") + 1])

def title(page):
    s = (ROOT / f"{page}.html").read_text(encoding="utf-8")
    return re.search(r"<title>(.*?)</title>", s, re.S).group(1).strip()

def wrap(prefix, text):
    lines = textwrap.wrap(text, W - 3 - len(prefix), break_long_words=False, break_on_hyphens=False)
    return "\n".join(["-- " + prefix + lines[0]] + ["-- " + " " * len(prefix) + l for l in lines[1:]])

def build():
    OUT.mkdir(parents=True, exist_ok=True)
    secs, pages = sections(), []
    for page, items in tasks().items():
        assert len(items) == 10, page
        mavzular = [t for lvl, _id, t in secs.get(page, []) if lvl == 3 and t != "Topshiriqlar"]
        out = [LINE, "--  " + title(page), "--  Topshiriqlar (" + page + ".html)", LINE,
               "--  Bob mavzulari:"]
        out += [wrap("  - ", m) for m in mavzular]
        out += ["--",
                "--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi",
                "--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har",
                "--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:",
                f"--     SQL> @sql/topshiriqlar/{page}.sql",
                "--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.",
                LINE, "",
                "SET SERVEROUTPUT ON SIZE UNLIMITED",
                "SET SQLBLANKLINES ON",
                "SET LINESIZE 200", ""]
        for i, (lvl, text) in enumerate(items, 1):
            out += ["", LINE, f"-- {i}-topshiriq [{LEVEL[lvl]}]", "--", wrap("", text), LINE,
                    "PROMPT", f"PROMPT === {i}-topshiriq ===", "",
                    "-- Yechimingiz:", "", "", ""]
        out += [LINE, f"PROMPT {page}.sql tugadi.", ""]
        (OUT / f"{page}.sql").write_text("\n".join(out), encoding="utf-8")
        pages.append(page)
    print(len(pages), "fayl:", OUT.relative_to(ROOT))

if __name__ == "__main__":
    build()
