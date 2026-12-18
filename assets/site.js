// Menyu bir marta quriladi va sahifalar orasida o'zgarmay qoladi: faqat <main> almashadi.
// Boblar ro'yxati shu yerda, bo'limlar ro'yxati assets/sections.js da (tools/build_index.py yaratadi).
(function () {
  "use strict";
  var PARTS = [
    { name: "I qism. PL/SQL'da dasturlash", items: [
      ["ch01", "1. PL/SQL'ga kirish"],
      ["ch02", "2. PL/SQL kodini yaratish va ishga tushirish"],
      ["ch03", "3. Til asoslari"]]},
    { name: "II qism. Dastur tuzilishi", items: [
      ["ch04", "4. Shartli va ketma-ket boshqaruv"],
      ["ch05", "5. Sikllar bilan takroriy ishlash"],
      ["ch06", "6. Istisnolarni qayta ishlash"]]},
    { name: "III qism. Dastur ma'lumotlari", items: [
      ["ch07", "7. Dastur ma'lumotlari bilan ishlash"],
      ["ch08", "8. Satrlar"],
      ["ch09", "9. Sonlar"],
      ["ch10", "10. Sana va vaqt belgilari"],
      ["ch11", "11. Yozuvlar (records)"],
      ["ch12", "12. To'plamlar (collections)"],
      ["ch13", "13. Boshqa ma'lumot turlari"]]},
    { name: "IV qism. PL/SQL ichida SQL", items: [
      ["ch14", "14. DML va tranzaksiyalarni boshqarish"],
      ["ch15", "15. Ma'lumotlarni olish"],
      ["ch16", "16. Dinamik SQL va dinamik PL/SQL"]]},
    { name: "V qism. Ilova qurish", items: [
      ["ch17", "17. Protseduralar, funksiyalar, parametrlar"],
      ["ch18", "18. Paketlar"],
      ["ch19", "19. Triggerlar"],
      ["ch20", "20. PL/SQL kodini boshqarish"],
      ["ch21", "21. Unumdorlikni optimallashtirish"],
      ["ch22", "22. Kiritish/chiqarish (I/O)"]]},
    { name: "VI qism. Ilg'or mavzular", items: [
      ["ch23", "23. Ilova xavfsizligi"],
      ["ch24", "24. PL/SQL arxitekturasi"],
      ["ch25", "25. Globallashtirish va lokalizatsiya"],
      ["ch26", "26. Obyektga yo'naltirilgan imkoniyatlar"],
      ["ch27", "27. PL/SQL'dan Java chaqirish"],
      ["ch28", "28. Tashqi protseduralar"]]},
    { name: "Ilovalar", items: [
      ["appa", "A. Muntazam ifoda belgilari"],
      ["appb", "B. Son formatlash modellari"],
      ["appc", "C. Sana formatlash modellari"]]}
  ];

  var body = document.body;
  var main = document.getElementById("main");
  var BASE = body.getAttribute("data-page") || "index";

  // Boshqa sahifa bizni yashirin iframe'da ochgan bo'lsa (file:// rejimi), faqat matnni qaytaramiz.
  if (window.name === "plsql-loader" && window.parent !== window) {
    window.parent.postMessage({ plsql: BASE, title: document.title, html: main.innerHTML }, "*");
    return;
  }

  var SECTIONS = window.PLSQL_SECTIONS || {};
  var IS_FILE = location.protocol === "file:";
  var CALM = window.matchMedia("(prefers-reduced-motion: reduce)");
  var toc = document.getElementById("toc");
  var flat = [];
  PARTS.forEach(function (p) { p.items.forEach(function (it) { flat.push(it); }); });

  function esc(s) { return s.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;"); }
  function norm(s) { return s.toLowerCase().replace(/['’ʻ`]/g, ""); }
  function href(page, id) { return page + ".html" + (id ? "#" + id : ""); }
  function known(page) { return page === "index" || flat.some(function (it) { return it[0] === page; }); }
  function split(title) { var m = /^(\S+)\.\s(.*)$/.exec(title); return m ? [m[1], m[2]] : ["", title]; }
  function store(box, key, val) {
    try { if (val === undefined) return box.getItem(key); box.setItem(key, val); } catch (e) {}
    return null;
  }
  var read = {};
  (store(localStorage, "plsql-read") || "").split(",").forEach(function (p) { if (p) read[p] = true; });

  /* ---------- Menyu ---------- */
  function buildMenu() {
    var h = '<div class="toc-head"><a class="brand" href="index.html" data-page="index"><b>Oracle PL/SQL</b><span>O\'zbekcha o\'quv qo\'llanma</span></a>' +
      '<button class="icon-btn" id="themeBtn" type="button"></button></div>' +
      '<div class="find"><input id="find" type="search" placeholder="Mavzu qidirish" aria-label="Mavzu qidirish" autocomplete="off" spellcheck="false"><kbd>/</kbd></div>' +
      '<div class="toc-body" id="tocBody"><div id="results" hidden></div><div id="tree">';
    PARTS.forEach(function (p) {
      h += '<div class="part">' + esc(p.name) + "</div>";
      p.items.forEach(function (it) {
        var t = split(it[1]);
        h += '<div class="ch" data-ch="' + it[0] + '"><a class="ch-link" href="' + it[0] + '.html" data-page="' + it[0] + '">' +
          '<span class="n">' + t[0] + '</span><span class="tt">' + esc(t[1]) + '</span></a><div class="subs"><div class="subs-in">';
        (SECTIONS[it[0]] || []).forEach(function (s) {
          if (s[0] === 3) h += '<a class="sub-link" tabindex="-1" href="' + href(it[0], s[1]) + '" data-page="' + it[0] + '" data-id="' + s[1] + '">' + esc(s[2]) + "</a>";
        });
        h += "</div></div></div>";
      });
    });
    toc.innerHTML = h + "</div></div>";
  }
  buildMenu();
  var tocBody = document.getElementById("tocBody"), tree = document.getElementById("tree"),
      results = document.getElementById("results"), find = document.getElementById("find");

  function paintRead() {
    toc.querySelectorAll(".ch").forEach(function (c) { c.classList.toggle("read", !!read[c.getAttribute("data-ch")]); });
  }
  paintRead();

  // Faol element ko'rinmay qolgan bo'lsagina menyuni suramiz, aks holda u joyidan qimirlamaydi.
  function keepVisible(el, smooth) {
    if (!el || !tree.offsetParent) return;
    var a = el.getBoundingClientRect(), b = tocBody.getBoundingClientRect(), d = 0;
    if (a.top < b.top + 12) d = a.top - b.top - 60;
    else if (a.bottom > b.bottom - 12) d = a.bottom - b.bottom + 60;
    if (d) tocBody.scrollBy({ top: d, behavior: smooth && !CALM.matches ? "smooth" : "instant" });
  }
  function markPage(page, smooth) {
    var cur = null;
    toc.querySelectorAll(".ch").forEach(function (c) {
      var on = c.getAttribute("data-ch") === page, link = c.firstChild;
      c.classList.toggle("cur", on);
      if (on) { link.setAttribute("aria-current", "page"); cur = link; } else link.removeAttribute("aria-current");
      c.querySelectorAll(".sub-link").forEach(function (a) { a.tabIndex = on ? 0 : -1; if (!on) a.classList.remove("on"); });
    });
    toc.querySelector(".brand").classList.toggle("cur", page === "index");
    if (smooth) setTimeout(function () { keepVisible(cur, true); }, 320); else keepVisible(cur, false);
  }
  tocBody.addEventListener("scroll", function () { store(sessionStorage, "plsql-menu", String(tocBody.scrollTop)); }, { passive: true });

  /* ---------- Qidiruv ---------- */
  find.addEventListener("input", function () {
    var q = norm(find.value.trim());
    results.hidden = !q; tree.hidden = !!q;
    if (!q) return;
    var hits = [], words = q.split(/\s+/);
    flat.forEach(function (it) {
      var ch = split(it[1]);
      function ok(s) { s = norm(s); return words.every(function (w) { return s.indexOf(w) >= 0; }); }
      if (ok(it[1])) hits.push([it[0], "", it[1], ""]);
      (SECTIONS[it[0]] || []).forEach(function (s) { if (ok(s[2])) hits.push([it[0], s[1], s[2], ch[0] + ". " + ch[1]]); });
    });
    results.innerHTML = hits.length
      ? hits.slice(0, 60).map(function (r) {
          return '<a class="hit" href="' + href(r[0], r[1]) + '" data-page="' + r[0] + '" data-id="' + r[1] + '">' + esc(r[2]) + (r[3] ? "<small>" + esc(r[3]) + "</small>" : "") + "</a>";
        }).join("")
      : '<p class="none">Bunday sarlavha topilmadi. Boshqa so\'z bilan urinib ko\'ring.</p>';
    tocBody.scrollTop = 0;
  });
  function clearFind() { if (find.value) { find.value = ""; results.hidden = true; tree.hidden = false; } }
  find.addEventListener("keydown", function (e) {
    if (e.key === "Escape") { clearFind(); find.blur(); }
    if (e.key === "Enter") { var f = results.querySelector("a"); if (f && !results.hidden) f.click(); }
  });

  /* ---------- Sahifa ichidagi bezak ---------- */
  var reveal = "IntersectionObserver" in window ? new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.remove("wait"); reveal.unobserve(e.target); } });
  }, { rootMargin: "0px 0px -6% 0px" }) : null;

  function dress() {
    var i = -1;
    flat.forEach(function (it, k) { if (it[0] === page) i = k; });
    var pager = document.getElementById("pager");
    if (pager) {
      var link = function (it, cls, label) {
        return '<a class="' + cls + '" href="' + it[0] + '.html" data-page="' + it[0] + '"><small>' + label + "</small>" + esc(it[1]) + "</a>";
      };
      pager.innerHTML = link(i > 0 ? flat[i - 1] : ["index", "Bosh sahifa"], "pv", "Oldingi") + (i < flat.length - 1 ? link(flat[i + 1], "nx", "Keyingi") : "");
    }
    var cards = document.getElementById("cards");
    if (cards) {
      cards.innerHTML = PARTS.map(function (p) {
        return '<h2 class="part-h">' + esc(p.name) + '</h2><div class="cards">' + p.items.map(function (it, k) {
          var t = split(it[1]);
          return '<a style="--i:' + k + '" href="' + it[0] + '.html" data-page="' + it[0] + '"' + (read[it[0]] ? ' class="read"' : "") + '><span class="n">' + t[0] + "</span>" + esc(t[1]) + "</a>";
        }).join("") + "</div>";
      }).join("");
    }
    main.querySelectorAll("pre").forEach(function (pre) {
      var w = document.createElement("div"), b = document.createElement("button");
      w.className = "code"; b.className = "copy"; b.type = "button"; b.textContent = "Nusxalash";
      pre.parentNode.insertBefore(w, pre); w.appendChild(pre); w.appendChild(b);
    });
    main.querySelectorAll("h3[id],h4[id]").forEach(function (h) {
      var a = document.createElement("a");
      a.className = "anchor"; a.href = "#" + h.id; a.setAttribute("aria-label", "Shu bo'limga havola"); a.textContent = "#";
      h.appendChild(a);
    });
    if (reveal) {
      reveal.disconnect();
      if (!CALM.matches) main.querySelectorAll(".code,.box,table,.summary").forEach(function (el) {
        if (el.parentNode.closest(".box,.summary") || el.getBoundingClientRect().top < innerHeight) return;
        el.classList.add("rv", "wait"); reveal.observe(el);
      });
    }
    heads = [].slice.call(main.querySelectorAll("h3[id]"));
  }

  /* ---------- O'qish holati ---------- */
  var heads = [], lastHead = null, ticking = false;
  var bar = document.createElement("div"); bar.className = "progress"; bar.setAttribute("aria-hidden", "true"); body.appendChild(bar);
  var up = document.createElement("button"); up.className = "up"; up.type = "button"; up.setAttribute("aria-label", "Sahifa boshiga"); up.textContent = "↑"; body.appendChild(up);
  up.onclick = function () { scrollTo({ top: 0, behavior: CALM.matches ? "instant" : "smooth" }); };

  function onScroll() {
    ticking = false;
    var max = document.documentElement.scrollHeight - innerHeight, y = scrollY;
    bar.style.transform = "scaleX(" + (max > 0 ? Math.min(1, y / max) : 0) + ")";
    up.classList.toggle("show", y > 900);
    var now = null;
    for (var i = 0; i < heads.length; i++) { if (heads[i].getBoundingClientRect().top < 140) now = heads[i]; else break; }
    if (max > 0 && y >= max - 4 && heads.length) now = heads[heads.length - 1];
    if (now !== lastHead) {
      lastHead = now;
      toc.querySelectorAll(".ch.cur .sub-link").forEach(function (a) {
        var on = !!now && a.getAttribute("data-id") === now.id;
        a.classList.toggle("on", on);
        if (on) keepVisible(a, true);
      });
    }
    if (page !== "index" && !read[page] && max > 0 && y > max - 200) {
      read[page] = true; store(localStorage, "plsql-read", Object.keys(read).join(",")); paintRead();
    }
  }
  addEventListener("scroll", function () { if (!ticking) { ticking = true; requestAnimationFrame(onScroll); } }, { passive: true });

  /* ---------- Sahifalarni yuklash ---------- */
  var cache = {}, page = BASE, turn = 0;
  cache[BASE] = Promise.resolve({ title: document.title, html: main.innerHTML });

  function viaFetch(p) {
    return fetch(p + ".html").then(function (r) { if (!r.ok) throw new Error(r.status); return r.text(); }).then(function (t) {
      var d = new DOMParser().parseFromString(t, "text/html");
      return { title: d.title, html: d.getElementById("main").innerHTML };
    });
  }
  // file:// da fetch ishlamaydi: sahifa yashirin iframe'da ochiladi va matnini xabar qilib yuboradi.
  function viaFrame(p) {
    return new Promise(function (done, fail) {
      var f = document.createElement("iframe"), timer = setTimeout(function () { end(); fail(new Error("timeout")); }, 4000);
      function end() { clearTimeout(timer); removeEventListener("message", got); f.remove(); }
      function got(e) {
        if (e.source !== f.contentWindow || !e.data || e.data.plsql !== p) return;
        var r = { title: e.data.title, html: e.data.html }; end(); done(r);
      }
      addEventListener("message", got);
      f.name = "plsql-loader"; f.hidden = true; f.src = p + ".html"; body.appendChild(f);
    });
  }
  function load(p) {
    if (!cache[p]) cache[p] = (IS_FILE ? viaFrame(p) : viaFetch(p)).catch(function (e) { delete cache[p]; throw e; });
    return cache[p];
  }

  function url(p, id) {
    if (!IS_FILE) return href(p, id);
    if (p === BASE) return location.pathname + (id ? "#" + id : "");
    return "#/" + p + (id ? "/" + id : "");
  }
  function where() {
    var hash = decodeURIComponent(location.hash.slice(1)), m;
    if (IS_FILE) return (m = /^\/(\w+)(?:\/(.+))?$/.exec(hash)) && known(m[1]) ? { page: m[1], id: m[2] || "" } : { page: BASE, id: hash };
    m = /([a-z0-9]+)\.html$/.exec(location.pathname);
    return { page: m && known(m[1]) ? m[1] : "index", id: hash };
  }
  function place(id, y, smooth) {
    var el = id && document.getElementById(id);
    if (el) el.scrollIntoView({ behavior: smooth && !CALM.matches ? "smooth" : "instant", block: "start" });
    else scrollTo({ top: y || 0, behavior: "instant" });
  }
  function saveY() { try { history.replaceState({ y: scrollY }, ""); } catch (e) {} }
  function pause(ms) { return new Promise(function (r) { setTimeout(r, ms); }); }

  function show(p, id, y, fwd) {
    var my = ++turn;
    if (p === page) { main.classList.remove("leave"); place(id, y, fwd); onScroll(); return; }
    markPage(p, true);
    main.classList.add("leave");
    Promise.all([load(p), pause(CALM.matches ? 0 : 130)]).then(function (r) {
      if (my !== turn) return;
      page = p; lastHead = null;
      body.setAttribute("data-page", p);
      document.title = r[0].title;
      main.innerHTML = r[0].html;
      scrollTo({ top: 0, behavior: "instant" });
      dress();
      main.classList.remove("leave", "enter"); void main.offsetWidth; main.classList.add("enter");
      place(id, y, false); onScroll();
      var h = main.querySelector("h2,h1");
      if (h) { h.tabIndex = -1; h.focus({ preventScroll: true }); }
      var i = flat.findIndex(function (it) { return it[0] === p; });
      if (flat[i + 1]) setTimeout(function () { load(flat[i + 1][0]).catch(function () {}); }, 600);
    }).catch(function () { if (my === turn) location.href = href(p, id); });
  }
  main.addEventListener("animationend", function (e) { if (e.target === main) main.classList.remove("enter"); });

  function target(a) {
    var raw = a.getAttribute("href") || "", m = /^(?:([a-z0-9]+)\.html)?(?:#(.*))?$/.exec(raw);
    if (!raw || !m || (m[1] && !known(m[1]))) return null;
    return { page: m[1] || page, id: m[2] || "" };
  }
  document.addEventListener("click", function (e) {
    var c = e.target.closest(".copy");
    if (c) return copy(c);
    var a = e.target.closest("a");
    if (!a || e.defaultPrevented || e.button || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || a.target) return;
    var t = target(a);
    if (!t) return;
    e.preventDefault();
    saveY();
    try { history.pushState({ y: 0 }, "", url(t.page, t.id)); } catch (x) { location.href = a.href; return; }
    closeMenu(); show(t.page, t.id, 0, true);
  });
  document.addEventListener("pointerover", function (e) {
    var a = e.pointerType === "mouse" && e.target.closest && e.target.closest("a"), t = a && target(a);
    if (t) load(t.page).catch(function () {});
  });
  if ("scrollRestoration" in history) history.scrollRestoration = "manual";
  addEventListener("popstate", function (e) { var w = where(); show(w.page, e.state && e.state.y != null && e.state.y > 0 ? "" : w.id, e.state ? e.state.y : 0, false); });
  addEventListener("pagehide", saveY);
  var yTimer; addEventListener("scroll", function () { clearTimeout(yTimer); yTimer = setTimeout(saveY, 400); }, { passive: true });

  /* ---------- Nusxalash ---------- */
  function copy(b) {
    var text = b.parentNode.querySelector("pre").textContent;
    function say(ok) {
      b.textContent = ok ? "Nusxalandi" : "Nusxalab bo'lmadi"; b.classList.add("done");
      setTimeout(function () { b.textContent = "Nusxalash"; b.classList.remove("done"); }, 1500);
    }
    function old() {
      var t = document.createElement("textarea"), ok = false; t.value = text; t.style.position = "fixed"; t.style.opacity = "0";
      body.appendChild(t); t.select(); try { ok = document.execCommand("copy"); } catch (e) {} t.remove(); say(ok);
    }
    if (navigator.clipboard) navigator.clipboard.writeText(text).then(function () { say(true); }, old); else old();
  }

  /* ---------- Mavzu ---------- */
  var root = document.documentElement, btn = document.getElementById("themeBtn"), sysDark = matchMedia("(prefers-color-scheme: dark)");
  function isDark() { var t = root.getAttribute("data-theme"); return t ? t === "dark" : sysDark.matches; }
  function paintBtn() {
    var d = isDark();
    btn.innerHTML = d
      ? '<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="4.2"/><path d="M12 2.5v2.4M12 19.1v2.4M2.5 12h2.4M19.1 12h2.4M5.3 5.3 7 7M17 17l1.7 1.7M5.3 18.7 7 17M17 7l1.7-1.7"/></svg>'
      : '<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M20 14.5A8.5 8.5 0 0 1 9.5 4 8.5 8.5 0 1 0 20 14.5Z"/></svg>';
    btn.setAttribute("aria-label", d ? "Yorug' mavzuga o'tish" : "Qorong'i mavzuga o'tish"); btn.title = btn.getAttribute("aria-label");
  }
  btn.onclick = function () {
    var t = isDark() ? "light" : "dark";
    root.classList.add("theming"); root.setAttribute("data-theme", t); store(localStorage, "plsql-theme", t); paintBtn();
    setTimeout(function () { root.classList.remove("theming"); }, 350);
  };
  sysDark.addEventListener("change", paintBtn); paintBtn();

  /* ---------- Telefon menyusi ---------- */
  var mb = document.getElementById("menuBtn"), shade = document.createElement("div");
  shade.className = "shade"; body.appendChild(shade);
  function setMenu(open) {
    toc.classList.toggle("open", open); shade.classList.toggle("show", open); mb.setAttribute("aria-expanded", String(open));
    mb.textContent = open ? "Yopish" : "Mundarija";
    if (open) keepVisible(toc.querySelector(".ch.cur .ch-link"), false);
  }
  function closeMenu() { if (toc.classList.contains("open")) setMenu(false); }
  mb.setAttribute("aria-controls", "toc"); mb.setAttribute("aria-expanded", "false");
  mb.onclick = function () { setMenu(!toc.classList.contains("open")); };
  shade.onclick = closeMenu;
  document.addEventListener("keydown", function (e) {
    if (e.key === "Escape") closeMenu();
    if (e.key === "/" && !/INPUT|TEXTAREA/.test(document.activeElement.tagName) && !e.metaKey && !e.ctrlKey) { e.preventDefault(); find.focus(); }
  });

  /* ---------- Boshlash ---------- */
  var w = where(), startY = history.state && history.state.y;
  tocBody.scrollTop = +store(sessionStorage, "plsql-menu") || 0;
  markPage(page, false);
  dress();
  requestAnimationFrame(function () { root.classList.add("ready"); });
  if (w.page !== page) show(w.page, w.id, startY, false);
  else { place(startY ? "" : w.id, startY, false); onScroll(); }
})();
