-- =========================================================================
--  B ilova. Son formatlash modellari
--  Topshiriqlar (appb.html)
-- =========================================================================
--  Bob mavzulari:
--   - Son formati elementlari
--   - Valyuta birliklarini belgilash
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/appb.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- 1234567.891 sonini '9G999G999D99' formatida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Formatga sig'maydigan sonni chiqaring (masalan, 12345 ni '999' bilan).
-- Natija qanday?
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- 0 va 9 elementlari farqini TO_CHAR(5, '000') va TO_CHAR(5, '999') bilan
-- ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- FM modifikatori bilan va usiz bir sonni formatlang.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Manfiy sonni MI, PR va S elementlari bilan uch xil ko'rinishda chiqaring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Summani L elementi va so‘m valyuta belgisi bilan chiqaring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- EEEE bilan katta sonni ilmiy ko'rinishda chiqaring.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- TO_NUMBER('1 234,50', ...) ni NLS_NUMERIC_CHARACTERS parametri bilan
-- to'g'ri aylantiring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Summani hisob-faktura uchun "1 234 567,89 so'm" ko'rinishida chiqaruvchi
-- funksiya yozing (bo'sh joy guruh ajratuvchisi, vergul kasr ajratuvchisi).
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- RN elementi bilan sonni rim raqamiga aylantiring va 4000 dan katta son
-- berilsa nima bo'lishini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT appb.sql tugadi.
