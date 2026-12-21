-- =========================================================================
--  12-bob. To'plamlar (collections)
--  Topshiriqlar (ch12.html)
-- =========================================================================
--  Bob mavzulari:
--   - To'plamlar haqida umumiy ma'lumot
--   - To'plam metodlari (o'rnatilgan funksiyalar)
--   - To'plamlar bilan ishlash
--   - SQL ichida to'plamlar bilan ishlash
--   - Ichma-ich jadvallar uchun MULTISET amallari
--   - Sxema darajasidagi to'plamlarni boshqarish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch12.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- TYPE ismlar_t IS TABLE OF VARCHAR2(50) INDEX BY PLS_INTEGER; massiviga 5
-- ta ism yozib, FIRST/NEXT bilan chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Ichma-ich jadval (TABLE OF NUMBER) yarating, konstruktor bilan
-- initsializatsiya qiling va EXTEND bilan element qo'shing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- VARRAY(3)ga 4-elementni qo'shishga urinib ko'ring. Qanday xato chiqadi?
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- COUNT, FIRST, LAST, EXISTS metodlarini bo'sh va to'ldirilgan to'plamda
-- sinab ko'ring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Satr kalitli assotsiativ massivda viloyat → markaz juftlarini saqlang va
-- kalit bo'yicha alifbo tartibida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ichma-ich jadvaldan o'rtadagi elementni DELETE(i) bilan o'chiring va FOR
-- i IN 1..COUNT sikli nima uchun endi xato berishini ko'rsating. To'g'ri
-- siklni yozing.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- BULK COLLECT bilan barcha kitob nomlarini to'plamga o'qing va TABLE()
-- operatori bilan SQL'da qayta so'rov qiling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Ikki ichma-ich jadval uchun MULTISET UNION, INTERSECT, EXCEPT va SET
-- amallarini bajaring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Ko'p darajali to'plam yarating: har bir muallif uchun uning kitoblari
-- ro'yxati (TABLE OF ... INDEX BY VARCHAR2, elementi esa ichma-ich jadval).
-- Barchasini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- TRIM va DELETEni bir to'plamda aralashtirib ishlating va natijadagi
-- COUNT, LAST qiymatlarini tushuntiring. Nima uchun ularni aralashtirmaslik
-- tavsiya qilinadi?
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch12.sql tugadi.
