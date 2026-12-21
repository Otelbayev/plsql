#!/usr/bin/env python3
"""tools/topshiriqlar/*.txt dagi topshiriqlarni har bir bob oxiriga joylaydi.

Fayl formati:
    === ch01                      (bob)
    1 | topshiriq matni | maslahat  (daraja: 1 oson, 2 o'rta, 3 qiyin)
`kod` backtick ichida yoziladi. Qayta ishga tushirsangiz, eski blok almashtiriladi.
Keyin tools/build_index.py ni ishga tushiring (menyu uchun).
"""
import html, re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEVEL = {"1": ("oson", "Oson"), "2": ("orta", "O'rta"), "3": ("qiyin", "Qiyin")}
START, END = "<!-- topshiriqlar -->", "<!-- /topshiriqlar -->"

def fmt(text):
    parts = text.split("`")
    return "".join(html.escape(p, quote=False) if i % 2 == 0 else "<code>" + html.escape(p, quote=False) + "</code>"
                    for i, p in enumerate(parts))

tasks, cur = {}, None
for f in sorted((ROOT / "tools" / "topshiriqlar").glob("*.txt")):
    for line in f.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        if line.startswith("==="):
            cur = line[3:].strip(); tasks[cur] = []; continue
        lvl, text, hint = [x.strip() for x in line.split(" | ", 2)]
        assert lvl in LEVEL and text.count("`") % 2 == 0 and hint.count("`") % 2 == 0, line
        tasks[cur].append((lvl, text, hint))

for page, items in tasks.items():
    assert len(items) == 10, (page, len(items))
    path = ROOT / f"{page}.html"
    src = path.read_text(encoding="utf-8")
    src = re.sub(re.escape(START) + r".*?" + re.escape(END) + r"\n?", "", src, flags=re.S)
    li = []
    for n, (lvl, text, hint) in enumerate(items, 1):
        cls, name = LEVEL[lvl]
        li.append(f'<li class="task"><div class="task-head"><span class="task-n">{n}</span>'
                  f'<span class="lvl {cls}">{name}</span></div><p>{fmt(text)}</p>'
                  f'<details><summary>Maslahat</summary><p>{fmt(hint)}</p></details></li>')
    block = (f'{START}\n<div class="tasks-wrap"><h3>Topshiriqlar</h3>\n'
             '<p class="tasks-intro">Bob mavzularini mustahkamlash uchun 10 ta topshiriq: avval o\'zingiz yeching, '
             'keyin maslahatga qarang. Misollar <code>kitoblar</code> va <code>hisoblar</code> jadvallariga tayanadi '
             '(tayyor baza: <a href="sql/baza.sql" download><code>sql/baza.sql</code></a>, bosh sahifaga qarang). '
             f'Yechim yozish uchun SQL fayl: <a href="sql/topshiriqlar/{page}.sql" download><code>sql/topshiriqlar/{page}.sql</code></a>.</p>\n<ol class="tasks">\n' +"\n".join(li) + "\n</ol></div>\n" + END + "\n")
    assert src.count("</section>") == 1, page
    path.write_text(src.replace("</section>", block + "</section>"), encoding="utf-8")
print(len(tasks), "sahifa,", sum(map(len, tasks.values())), "topshiriq")
