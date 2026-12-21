-- =========================================================================
--  10-bob. Sana va vaqt belgilari
--  Topshiriqlar (ch10.html)
-- =========================================================================
--  Bob mavzulari:
--   - Sana-vaqt turlari
--   - Joriy sana va vaqtni olish
--   - Interval turlari
--   - Sana-vaqt aylantirishlari
--   - Sana va vaqt belgisi literallari
--   - Interval aylantirishlari
--   - Interval literallari
--   - CAST va EXTRACT
--   - Sana-vaqt arifmetikasi
--   - Sana-vaqt funksiyalari bo'yicha qisqa ma'lumotnoma
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch10.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- SYSDATE, SYSTIMESTAMP, CURRENT_DATE va LOCALTIMESTAMP qiymatlarini
-- chiqaring va farqini tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Bugungi sanani 'DD.MM.YYYY' va 'DD-Month-YYYY, Day' formatlarida
-- chiqaring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- '25.12.2025' satrini TO_DATE bilan sanaga aylantiring va unga 30 kun
-- qo'shing.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- DATE '2025-01-31' literaliga ADD_MONTHS bilan 1 oy qo'shing. Natija
-- qanday?
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Tug'ilgan sana bo'yicha to'liq yoshni hisoblovchi funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ikki TIMESTAMP orasidagi farqni INTERVAL DAY TO SECOND sifatida oling va
-- EXTRACT bilan kun, soat va daqiqalarini ajrating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- DATE '2025-01-31' + INTERVAL '1' MONTH va ADD_MONTHS natijalarini
-- taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Toshkent vaqtidagi TIMESTAMP WITH TIME ZONE qiymatini AT TIME ZONE 'UTC'
-- bilan UTC'ga aylantiring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Berilgan oydagi ish kunlari sonini (shanba va yakshanbadan tashqari)
-- hisoblovchi funksiya yozing. NLS tiliga bog'liq bo'lmasin.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Kitob ijarasi uchun: berilish va qaytarilish vaqti (TIMESTAMP) bo'yicha
-- necha kun va soat kechikkanini (muddat 14 kun) "3 kun 5 soat"
-- ko'rinishida qaytaring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch10.sql tugadi.
