-- =========================================================================
--  A ilova. Muntazam ifoda metabelgilari va funksiya parametrlari
--  Topshiriqlar (appa.html)
-- =========================================================================
--  Bob mavzulari:
--   - Metabelgilar
--   - Funksiyalar va parametrlar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/appa.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- REGEXP_LIKE bilan faqat raqamlardan iborat satrlarni toping.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- REGEXP_COUNT bilan matndagi "a" harflari sonini (katta-kichik farqsiz)
-- sanang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- REGEXP_SUBSTR bilan matndagi birinchi to'rt xonali sonni (yilni)
-- ajrating.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- ., *, +, ? metabelgilari farqini kichik misollarda ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- O'zbekiston telefon raqamini (+998 XX XXX-XX-XX) tekshiruvchi muntazam
-- ifoda yozing.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Elektron pochta manzilini oddiy tekshiruvchi REGEXP_LIKE sharti yozing.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- REGEXP_REPLACE va orqa havolalar (\1, \2) bilan "Familiya, Ism" ni "Ism
-- Familiya" ga aylantiring.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Ko'p qatorli matnda m parametri bilan har qator boshidagi so'zlarni
-- toping.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Vergul bilan ajratilgan satrni REGEXP_SUBSTR va CONNECT BY (yoki PL/SQL
-- sikli) bilan qatorlarga bo'ling, bo'sh elementlarni ham saqlang.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Matndagi takrorlangan qo'shni so'zlarni (masalan, "va va") topib,
-- bittasini qoldiruvchi funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT appa.sql tugadi.
