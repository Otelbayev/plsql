-- =========================================================================
--  28-bob. Tashqi protseduralar
--  Topshiriqlar (ch28.html)
-- =========================================================================
--  Bob mavzulari:
--   - Tashqi protseduralarga kirish
--   - Oracle Net sozlamasi
--   - Ko'p oqimli rejimni sozlash
--   - Oracle kutubxonasini yaratish
--   - Chaqiruv spetsifikatsiyasini yozish
--   - Chaqirilgan C dasturidan istisno ko'tarish
--   - Standart bo'lmagan agentlar
--   - Tashqi protseduralarni boshqarish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch28.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Tashqi protsedura nima va qachon kerak bo'lishini bir abzasda
-- tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- extproc jarayoni qanday ishga tushishini (10g va 11g+ farqini) chizma
-- yoki ro'yxat bilan tasvirlang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Ikki butun sonni qo'shuvchi C funksiyasini yozing va uni ulashiladigan
-- kutubxona (.so) qilib kompilyatsiya qiling.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- CREATE LIBRARY bilan kutubxona obyektini yarating va USER_LIBRARIESda
-- tekshiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- C funksiyasi uchun call spec yozing va PL/SQL'dan chaqiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- INDICATOR bilan NULL argumentni C'da tekshiring va NULL natija qaytaring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- extproc.orada EXTPROC_DLLS=ONLY:... bilan faqat sizning kutubxonangizga
-- ruxsat bering va boshqa kutubxonani chaqirishga urinib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- MAXLEN va LENGTH bilan OUT VARCHAR2 parametrga C'dan satr qaytaring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- WITH CONTEXT va OCIExtProcRaiseExcpWithMsg bilan C'dan PL/SQL istisnosini
-- ko'taring va uni PL/SQL'da ushlang.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Tashqi protseduralar uchun xavfsizlik ro'yxatini tuzing: tinglovchi, OT
-- hisobi, EXTPROC_DLLS, huquqlar va kirish ma'lumotlarini tekshirish.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch28.sql tugadi.
