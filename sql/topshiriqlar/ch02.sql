-- =========================================================================
--  2-bob. PL/SQL kodini yaratish va ishga tushirish
--  Topshiriqlar (ch02.html)
-- =========================================================================
--  Bob mavzulari:
--   - Ma'lumotlar bazasi bo'ylab harakatlanish
--   - Manba kodini yaratish va tahrirlash
--   - SQL*Plus
--   - PL/SQL'dagi asosiy vazifalarni bajarish
--   - PL/SQL uchun tahrirlash muhitlari
--   - PL/SQL'ni boshqa tillardan chaqirish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch02.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- SQL*Plus'ni ishga tushirib, o'z sxemangizga ulaning va SELECT USER,
-- SYSDATE FROM dual; so'rovini bajaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- SET SERVEROUTPUT ON bilan va usiz bir xil DBMS_OUTPUT.PUT_LINE blokini
-- bajaring va farqni tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- salom.sql faylini yarating, ichiga kichik anonim blok yozing va uni
-- @salom bilan ishga tushiring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- EXEC DBMS_OUTPUT.PUT_LINE('Salom') buyrug'i aslida qanday blokka
-- aylanishini yozing.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- kitoblar_soni nomli saqlanadigan funksiya yarating, uni SQL*Plus'dan
-- chaqiring va USER_SOURCEdan matnini o'qing.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ataylab xatoli protsedura yarating, SHOW ERRORS va USER_ERRORS orqali
-- xatoni toping va tuzating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- login.sql faylini yarating: SET SERVEROUTPUT ON SIZE UNLIMITED, SET
-- LINESIZE 200 va foydalanuvchi nomini ko'rsatuvchi taklif (SQLPROMPT)
-- qo'shing. SQL*Plus uni qayerdan topishini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- WHENEVER SQLERROR EXIT FAILURE ROLLBACK buyrug'ini skriptga qo'shib, xato
-- bo'lganda skript to'xtashini sinab ko'ring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Boshqa foydalanuvchiga funksiyangizni GRANT EXECUTE bilan bering, unga
-- sinonim yarating va u tomondan chaqiruvni sinang. Keyin huquqni qaytarib
-- oling.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Kichik paketni wrap yoki DBMS_DDL.CREATE_WRAPPED bilan yashiring va
-- USER_SOURCEda nima ko'rinishini tekshiring. Asl kodni qayerda saqlash
-- kerakligini yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch02.sql tugadi.
