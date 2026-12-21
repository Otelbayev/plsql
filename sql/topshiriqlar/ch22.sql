-- =========================================================================
--  22-bob. Kiritish/chiqarish va PL/SQL
--  Topshiriqlar (ch22.html)
-- =========================================================================
--  Bob mavzulari:
--   - Ma'lumotni ko'rsatish
--   - Fayllarni o'qish va yozish
--   - Elektron pochta yuborish
--   - Veb ma'lumotlari bilan ishlash (HTTP)
--   - PL/SQL'dagi boshqa I/O turlari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch22.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- DBMS_OUTPUT.PUT va NEW_LINE bilan bir qatorni bo'laklab yozing.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- DBMS_OUTPUT.GET_LINES bilan bufer tarkibini o'qib, qatorlar sonini
-- chiqaring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Direktoriya obyektini yarating (CREATE DIRECTORY) va unga READ, WRITE
-- huquqini bering.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- UTL_FILE bilan faylga uch qator yozing va yoping.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Faylni qatorma-qator o'qib, qatorlar sonini sanang. Fayl oxirini to'g'ri
-- ushlang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- kitoblar jadvalini CSV faylga eksport qiling: sarlavha qatori va vergulli
-- matnlar qo'shtirnoqda bo'lsin.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- UTL_FILE.FGETATTR bilan fayl mavjudligi va hajmini tekshiring, keyin
-- FCOPY bilan nusxa oling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- UTL_HTTP bilan ochiq veb-sahifaning birinchi 2000 belgisini o'qing.
-- Tarmoq ACL'i kerak bo'lishini hisobga oling.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Katta faylni UTL_FILE.GET_RAW yoki DBMS_LOB.LOADCLOBFROMFILE bilan CLOBga
-- yuklovchi protsedura yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- UTL_SMTP (yoki UTL_MAIL) bilan hisobot faylini ilova qilib xat yuborish
-- protsedurasini yozing. Haqiqiy SMTP serverisiz qaysi qadamlarni sinash
-- mumkinligini yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch22.sql tugadi.
