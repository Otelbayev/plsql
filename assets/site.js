// Umumiy mundarija, oldingi/keyingi havolalar va mavzu almashtirgich.
// Yangi bob tayyor bo'lsa, quyidagi ro'yxatda uning "ready" qiymatini true qiling.
(function () {
  var PARTS = [
    { name: "I qism. PL/SQL'da dasturlash", items: [
      ["ch01", "1. PL/SQL'ga kirish", true],
      ["ch02", "2. PL/SQL kodini yaratish va ishga tushirish", true],
      ["ch03", "3. Til asoslari", true]]},
    { name: "II qism. Dastur tuzilishi", items: [
      ["ch04", "4. Shartli va ketma-ket boshqaruv", true],
      ["ch05", "5. Sikllar bilan takroriy ishlash", true],
      ["ch06", "6. Istisnolarni qayta ishlash", true]]},
    { name: "III qism. Dastur ma'lumotlari", items: [
      ["ch07", "7. Dastur ma'lumotlari bilan ishlash", false],
      ["ch08", "8. Satrlar", false],
      ["ch09", "9. Sonlar", false],
      ["ch10", "10. Sana va vaqt belgilari", false],
      ["ch11", "11. Yozuvlar (records)", false],
      ["ch12", "12. To'plamlar (collections)", false],
      ["ch13", "13. Boshqa ma'lumot turlari", false]]},
    { name: "IV qism. PL/SQL ichida SQL", items: [
      ["ch14", "14. DML va tranzaksiyalarni boshqarish", false],
      ["ch15", "15. Ma'lumotlarni olish", false],
      ["ch16", "16. Dinamik SQL va dinamik PL/SQL", false]]},
    { name: "V qism. Ilova qurish", items: [
      ["ch17", "17. Protseduralar, funksiyalar, parametrlar", false],
      ["ch18", "18. Paketlar", false],
      ["ch19", "19. Triggerlar", false],
      ["ch20", "20. PL/SQL kodini boshqarish", false],
      ["ch21", "21. Unumdorlikni optimallashtirish", false],
      ["ch22", "22. Kiritish/chiqarish (I/O)", false]]},
    { name: "VI qism. Ilg'or mavzular", items: [
      ["ch23", "23. Ilova xavfsizligi", false],
      ["ch24", "24. PL/SQL arxitekturasi", false],
      ["ch25", "25. Globallashtirish va lokalizatsiya", false],
      ["ch26", "26. Obyektga yo'naltirilgan imkoniyatlar", false],
      ["ch27", "27. PL/SQL'dan Java chaqirish", false],
      ["ch28", "28. Tashqi protseduralar", false]]},
    { name: "Ilovalar", items: [
      ["appa", "A. Muntazam ifoda belgilari", false],
      ["appb", "B. Son formatlash modellari", false],
      ["appc", "C. Sana formatlash modellari", false]]}
  ];
  window.PLSQL_PARTS = PARTS;

  var page = document.body.getAttribute("data-page") || "index";
  var flat = [];
  PARTS.forEach(function (p) { p.items.forEach(function (it) { if (it[2]) flat.push(it); }); });

  // Mundarija
  var toc = document.getElementById("toc");
  if (toc) {
    var h = '<h2>Oracle PL/SQL dasturlash</h2><div class="sub">O\'zbekcha o\'quv qo\'llanma</div>' +
            '<a href="index.html"' + (page === "index" ? ' class="cur"' : "") + '>Bosh sahifa</a>';
    PARTS.forEach(function (p) {
      h += '<div class="part">' + p.name + '</div>';
      p.items.forEach(function (it) {
        if (it[2]) h += '<a href="' + it[0] + '.html"' + (it[0] === page ? ' class="cur"' : "") + '>' + it[1] + '</a>';
        else h += '<a class="soon">' + it[1] + '</a>';
      });
    });
    toc.innerHTML = h;
  }

  // Oldingi / keyingi
  var pager = document.getElementById("pager");
  if (pager) {
    var i = -1;
    flat.forEach(function (it, k) { if (it[0] === page) i = k; });
    var out = "";
    if (i > 0) out += '<a href="' + flat[i - 1][0] + '.html">← ' + flat[i - 1][1] + '</a>';
    else out += '<a href="index.html">← Bosh sahifa</a>';
    if (i >= 0 && i < flat.length - 1) out += '<a class="nx" href="' + flat[i + 1][0] + '.html">' + flat[i + 1][1] + ' →</a>';
    pager.innerHTML = out;
  }

  // Bosh sahifadagi kartochkalar
  var cards = document.getElementById("cards");
  if (cards) {
    var c = "";
    PARTS.forEach(function (p) {
      c += '<h2 class="part-h">' + p.name + '</h2><div class="cards">';
      p.items.forEach(function (it) {
        c += it[2] ? '<a href="' + it[0] + '.html"><small>Tayyor</small>' + it[1] + '</a>'
                   : '<a class="soon"><small>Tez orada</small>' + it[1] + '</a>';
      });
      c += '</div>';
    });
    cards.innerHTML = c;
  }

  // Mavzu (yorug'/qorong'i)
  var root = document.documentElement, btn = document.getElementById("themeBtn");
  var modes = ["avto", "yorug'", "qorong'i"], vals = [null, "light", "dark"], t = 0;
  try { var s = localStorage.getItem("plsql-theme"); if (s) { t = vals.indexOf(s); if (t < 0) t = 0; } } catch (e) {}
  function apply() {
    if (vals[t]) root.setAttribute("data-theme", vals[t]); else root.removeAttribute("data-theme");
    if (btn) btn.textContent = "Mavzu: " + modes[t];
  }
  apply();
  if (btn) btn.onclick = function () {
    t = (t + 1) % 3; apply();
    try { if (vals[t]) localStorage.setItem("plsql-theme", vals[t]); else localStorage.removeItem("plsql-theme"); } catch (e) {}
  };

  // Telefon menyusi
  var mb = document.getElementById("menuBtn");
  if (mb && toc) {
    mb.onclick = function () { toc.classList.toggle("open"); };
    toc.addEventListener("click", function (e) { if (e.target.tagName === "A") toc.classList.remove("open"); });
  }
})();
