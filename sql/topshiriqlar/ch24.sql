-- =========================================================================
--  24-bob. PL/SQL arxitekturasi
--  Topshiriqlar (ch24.html)
-- =========================================================================
--  Bob mavzulari:
--   - DIANA
--   - Oracle PL/SQL kodini qanday bajaradi
--   - PL/SQL'ning standart paketlari
--   - Bajarish huquqi modellari
--   - Shartli kompilyatsiya
--   - PL/SQL va ma'lumotlar bazasi instansi xotirasi
--   - Native kompilyatsiya
--   - Nimalarni bilishingiz kerak
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch24.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- AUTHID DEFINER va AUTHID CURRENT_USER protseduralarini yarating va ular
-- qaysi sxemadagi jadvalga murojaat qilishini boshqa foydalanuvchidan
-- tekshiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- DBMS_DB_VERSION konstantalari bilan baza versiyasini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- $$PLSQL_UNIT va $$PLSQL_LINE so'rov direktivalari bilan dastur nomi va
-- qatorini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- USER_PLSQL_OBJECT_SETTINGSdan dasturlaringizning PLSQL_CODE_TYPE
-- (INTERPRETED/NATIVE) qiymatini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Shartli kompilyatsiya bilan debug kodini yozing: $IF $$debug $THEN ...
-- $END va uni PLSQL_CCFLAGS bilan yoqib-o'chiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- DBMS_PREPROCESSOR.PRINT_POST_PROCESSED_SOURCE bilan shartli
-- kompilyatsiyadan keyingi kodni ko'ring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Versiyaga qarab turli kod kompilyatsiya qiling: 18c va undan yangi bazada
-- DBMS_SESSION.SLEEP, eskisida DBMS_LOCK.SLEEP.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- $ERROR direktivasi bilan qo'llab-quvvatlanmaydigan versiyada
-- kompilyatsiyani to'xtating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Hisob-kitobga og'ir protsedurani INTERPRETED va NATIVE rejimda
-- kompilyatsiya qilib, vaqtini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Katta to'plamni paket o'zgaruvchisida ushlab turib, V$MYSTAT bilan
-- sessiya PGA/UGA xotirasi oshishini kuzating, keyin
-- DBMS_SESSION.FREE_UNUSED_USER_MEMORY yoki to'plamni tozalashning
-- ta'sirini ko'ring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch24.sql tugadi.
