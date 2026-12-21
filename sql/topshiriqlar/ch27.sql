-- =========================================================================
--  27-bob. PL/SQL'dan Java chaqirish
--  Topshiriqlar (ch27.html)
-- =========================================================================
--  Bob mavzulari:
--   - Oracle va Java
--   - Oracle'da Java'dan foydalanishga tayyorgarlik
--   - Oddiy namoyish
--   - loadjava'dan foydalanish
--   - dropjava'dan foydalanish
--   - Bazadagi Java'ni boshqarish
--   - DBMS_JAVA'dan foydalanish
--   - Java'ni PL/SQL'da nashr qilish va ishlatish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch27.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Bazangizda Java o'rnatilganini va uning versiyasini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Bitta statik metodli Salom.java klassini yozing va loadjava bilan bazaga
-- yuklang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Statik metod uchun PL/SQL o'rami (call spec) yozing va SQL'da chaqiring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- USER_OBJECTSdan yuklangan Java obyektlarini (JAVA SOURCE, JAVA CLASS) va
-- holatini toping.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- DBMS_JAVA.SET_OUTPUT(10000) bilan System.out.println chiqishini
-- SQL*Plus'da ko'ring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ikki son yig'indisini qaytaradigan Java metodi uchun NUMBER → int
-- turlarini moslashtirib call spec yozing. NULL berilsa nima bo'ladi?
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Java'da fayl ro'yxatini o'qish uchun DBMS_JAVA.GRANT_PERMISSION bilan
-- kerakli java.io.FilePermissionni bering va keyin qaytarib oling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Java istisnosi PL/SQL'da ORA-29532 sifatida qanday ko'rinishini
-- ko'rsating va uni PL/SQL'da ushlang.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Java orqali katalogdagi fayllar ro'yxatini qaytaradigan va PL/SQL'da
-- to'plam sifatida oladigan funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Bu bobdagi biror Java vazifasini Java'siz (UTL_FILE, DBMS_SCHEDULER
-- tashqi vazifasi yoki UTL_COMPRESS) qanday bajarish mumkinligini yozing va
-- bittasini amalga oshiring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch27.sql tugadi.
