-- =========================================================================
--  5-bob. Sikllar bilan takroriy ishlash
--  Topshiriqlar (ch05.html)
-- =========================================================================
--  Bob mavzulari:
--   - Sikl asoslari
--   - Oddiy sikl
--   - WHILE sikli
--   - Sonli FOR sikli
--   - Kursorli FOR sikli
--   - Sikl belgilari
--   - CONTINUE operatori
--   - Takroriy ishlov berish bo'yicha maslahatlar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch05.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- 1 dan 10 gacha sonlarni oddiy LOOP, WHILE va sonli FOR sikllari bilan
-- alohida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- 10 dan 1 gacha teskari tartibda chiqaring. REVERSE bilan chegaralar
-- qanday yoziladi?
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Kursorli FOR sikli bilan sahifalari 300 dan ko'p kitoblarni chiqaring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- 1 dan 20 gacha juft sonlarni ikki usulda chiqaring: MOD bilan va 1..10
-- sikli indeksini 2 ga ko'paytirib.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- CONTINUE WHEN bilan 1–30 oralig'idagi 3 ga bo'linadigan sonlarni o'tkazib
-- yuboring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ikki ichma-ich sikl bilan 1–9 ko'paytirish jadvalini chiqaring. Ichki
-- sikldan tashqi siklni belgi orqali to'xtating (masalan, ko'paytma 50 dan
-- oshsa).
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- REPEAT UNTIL siklini PL/SQL'da imitatsiya qiling: tana kamida bir marta
-- bajarilsin, shart oxirida tekshirilsin.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Siklda har bir kitobni alohida UPDATE qilish o'rniga bitta UPDATE bilan
-- bir xil natijaga erishing va farqni tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Ataylab cheksiz sikl yozing: u har 5 soniyada navbat jadvalini tekshirsin
-- va maxsus "to'xta" yozuvi paydo bo'lsa chiqsin. Kutish uchun
-- DBMS_SESSION.SLEEP ishlating.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Sonli FOR siklidan keyin uning qancha marta aylanganini bilish kerak.
-- Indeksni sikldan tashqarida ishlatib bo'lmasligini ko'rsating va to'g'ri
-- yechim yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch05.sql tugadi.
