-- =========================================================================
--  15-bob. Ma'lumotlarni olish
--  Topshiriqlar (ch15.html)
-- =========================================================================
--  Bob mavzulari:
--   - Kursor asoslari
--   - Yashirin kursorlar bilan ishlash
--   - Aniq kursorlar bilan ishlash
--   - SELECT ... FOR UPDATE
--   - Kursor o'zgaruvchilari va REF CURSOR'lar
--   - Kursor ifodalari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch15.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Aniq kursor e'lon qilib, OPEN, FETCH, CLOSE bilan barcha kitoblarni
-- o'qing.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Parametrli kursor yozing: CURSOR c(p_muallif VARCHAR2) IS ... va uni ikki
-- xil muallif bilan oching.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- %ISOPEN, %FOUND, %NOTFOUND, %ROWCOUNT atributlarini sikl davomida
-- chiqarib, qiymatlari qanday o'zgarishini kuzating.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Yashirin va aniq kursorni taqqoslang: bitta qatorni o'qish uchun qaysi
-- biri qulayroq?
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- SELECT ... FOR UPDATE va WHERE CURRENT OF bilan balansi manfiy hisoblarni
-- 0 ga tenglang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Siklda FOR UPDATE kursoridan o'qib, ichkarida COMMIT qiling. Keyingi
-- FETCHda nima bo'ladi?
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- SYS_REFCURSOR qaytaradigan funksiya yozing va natijani PL/SQL blokida
-- o'qing.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Kuchli turlangan REF CURSOR turini e'lon qiling va unga noto'g'ri
-- tuzilmali so'rovni ochishga urinib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Saralash ustunini parametr sifatida qabul qilib, mos OPEN FOR so'rovini
-- qaytaruvchi funksiya yozing. Ustun nomini xavfsiz tekshiring.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Kursor ifodasi (CURSOR(SELECT ...)) bilan har bir muallif va uning
-- kitoblarini bitta so'rovda oling va PL/SQL'da ichki kursorni o'qing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch15.sql tugadi.
