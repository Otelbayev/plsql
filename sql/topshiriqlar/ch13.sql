-- =========================================================================
--  13-bob. Boshqa ma'lumot turlari
--  Topshiriqlar (ch13.html)
-- =========================================================================
--  Bob mavzulari:
--   - BOOLEAN turi
--   - RAW turi
--   - UROWID va ROWID turlari
--   - LOB ma'lumot turlari
--   - LOB'lar bilan ishlash
--   - Oldindan aniqlangan obyekt turlari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch13.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- BOOLEAN qiymatni DBMS_OUTPUT.PUT_LINE bilan chiqaradigan yordamchi
-- protsedura yozing (TRUE, FALSE va NULL uchun).
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- kitoblar jadvalidan bitta qatorning ROWIDini oling va u orqali qatorni
-- qayta o'qing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- UTL_RAW.CAST_TO_RAW va UTL_RAW.CAST_TO_VARCHAR2 bilan matnni RAWga va
-- qaytib aylantiring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- CLOB ustunli jadval yarating va unga qisqa matn yozing. Bo'sh LOB va NULL
-- LOB farqini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- DBMS_LOB.WRITEAPPEND bilan CLOBga sikl ichida 50 000 belgidan ortiq matn
-- qo'shing va uzunligini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- DBMS_LOB.SUBSTR va DBMS_LOB.INSTR bilan katta CLOB ichidan so'zni topib,
-- uning atrofidagi 50 belgini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Direktoriya obyekti va BFILENAME bilan serverdagi matn faylini BFILE
-- sifatida oching va hajmini oling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- XMLType ustunli jadvalga kitob haqida XML yozing va XMLTABLE bilan nomi
-- va yilini ustunlarga ajratib oling.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Ikki katta CLOBni solishtiruvchi va farq boshlangan birinchi joyni
-- qaytaruvchi funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- ANYDATA ustunli "sozlamalar" jadvalini yarating: son, satr va sana
-- qiymatlarini saqlang va GETTYPENAME bo'yicha to'g'ri o'qing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch13.sql tugadi.
