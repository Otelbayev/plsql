-- =========================================================================
--  17-bob. Protseduralar, funksiyalar va parametrlar
--  Topshiriqlar (ch17.html)
-- =========================================================================
--  Bob mavzulari:
--   - Modulli kod
--   - Protseduralar
--   - Funksiyalar
--   - Parametrlar
--   - Lokal yoki ichma-ich modullar
--   - Ostdasturlarni ortiqcha yuklash (overloading)
--   - Oldindan e'lon qilish (forward declarations)
--   - Ilg'or mavzular
--   - Oldinga, modullashtiring!
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch17.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitob_qosh(p_nomi, p_muallif, p_sahifalar) protsedurasini yozing va uni
-- joyli hamda nomli bog'lash bilan chaqiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Berilgan muallifning kitoblari sonini qaytaradigan funksiya yozing va uni
-- SQL'da ishlating.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Standart qiymatli parametr qo'shing (p_sahifalar NUMBER DEFAULT 100) va
-- uni tushirib chaqiring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- OUT parametr orqali ikki qiymat qaytaradigan protsedura yozing: eng uzun
-- kitob nomi va sahifalari.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- IN OUT parametrli protsedura yozing: berilgan matnni katta harfga
-- o'tkazib, bo'shliqlarini kessin.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Bir xil nomli ikki protsedura yarating (ortiqcha yuklash): biri id bilan,
-- ikkinchisi nomi bilan kitobni topsin.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Protsedura ichida lokal funksiya e'lon qiling va undan bir necha marta
-- foydalaning.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Ikki lokal protsedura bir-birini chaqirsin. Oldindan e'lon qilish
-- (forward declaration) bilan buni ishlating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- PIPELINED jadval funksiyasi yozing: berilgan oraliqdagi sanalar
-- ro'yxatini qaytarsin va SELECT * FROM TABLE(...) bilan ishlating.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- NOCOPY bilan va usiz katta to'plamni IN OUT parametr sifatida 1000 marta
-- uzatib, vaqtni DBMS_UTILITY.GET_TIME bilan taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch17.sql tugadi.
