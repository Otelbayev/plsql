-- =========================================================================
--  C ilova. Sana formatlash modellari
--  Topshiriqlar (appc.html)
-- =========================================================================
--  Bob mavzulari:
--   - Sana formati elementlari
--   - ISO sanalari
--   - Format modellari misollari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/appc.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Bugungi sanani 'DD.MM.YYYY HH24:MI:SS' formatida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- DAY, DY, D elementlarini bugungi sanaga qo'llang va natijalarni yozing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Yil choragini (Q) va yildagi kun raqamini (DDD) chiqaring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Format ichida matn yozing: '"Bugun" DD-"kun"'.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- TO_DATE('31.02.2025', 'DD.MM.YYYY') va FX modifikatori bilan qat'iy
-- tekshirishni sinab ko'ring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- RR va YY farqini TO_DATE('15.06.75', 'DD.MM.RR') va 'DD.MM.YY' bilan
-- ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- IYYY va IW bilan 2024-12-30 sanasining ISO yili va haftasini toping.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- TO_DATE formatida oyni ikki marta berib ('MM MON YYYY'), qanday xato
-- chiqishini ko'ring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Berilgan yil uchun har oyning birinchi dushanbasini chiqaruvchi blok
-- yozing, natija NLS tiliga bog'liq bo'lmasin.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- TIMESTAMP WITH TIME ZONE qiymatini TZR, TZD, TZH:TZM elementlari bilan
-- chiqaring va FF3 bilan millisoniyalarni ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT appc.sql tugadi.
