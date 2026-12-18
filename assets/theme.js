// Sahifa chizilishidan oldin saqlangan mavzuni qo'llaydi (miltillash bo'lmasligi uchun).
(function () {
  try {
    var t = localStorage.getItem("plsql-theme");
    if (t === "light" || t === "dark") document.documentElement.setAttribute("data-theme", t);
  } catch (e) {}
  document.documentElement.classList.add("js");
})();
