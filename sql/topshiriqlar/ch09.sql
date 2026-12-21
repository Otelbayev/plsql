-- =========================================================================
--  9-bob. Sonlar
--  Topshiriqlar (ch09.html)
-- =========================================================================
--  Bob mavzulari:
--   - Sonli ma'lumot turlari
--   - Sonlarni aylantirish
--   - Sonli operatorlar
--   - Sonli funksiyalar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch09.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- NUMBER(5,2) o'zgaruvchiga 123.456 va 1234.5 qiymatlarini bering.
-- Natijalarni tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- ROUND, TRUNC, CEIL, FLOOR funksiyalarini 7.5 va -7.5 ga qo'llang va
-- natijalarni jadval qilib yozing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- MOD(18, 5) va REMAINDER(18, 5) natijalarini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Balansni TO_CHAR(balans, '999G999G990D00') bilan formatlang va
-- NLS_NUMERIC_CHARACTERSni o'zgartirib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- PLS_INTEGER o'zgaruvchiga 2147483647 berib, unga 1 qo'shing. Xato nima?
-- Uni qanday oldini olish mumkin?
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- 0.1 + 0.2 = 0.3 tengligini NUMBER va BINARY_DOUBLE bilan tekshiring. Nima
-- uchun natija farq qiladi?
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- SIMPLE_INTEGER o'zgaruvchiga NULL berishga urinib ko'ring va uning
-- PLS_INTEGERdan farqini yozing.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- TO_NUMBER('1 234,50', '9G999D99', 'NLS_NUMERIC_CHARACTERS='', ''')
-- misolini ishlating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Kredit bo'yicha oylik to'lovni (annuitet) hisoblovchi funksiya yozing:
-- summa, yillik foiz va oylar soni berilsin. Natija tiyingacha
-- yaxlitlansin.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Berilgan sonni so'z bilan yozuvchi funksiya yozing (1 dan 999 gacha,
-- masalan 215 → "ikki yuz o'n besh").
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch09.sql tugadi.
