-- =========================================================================
--  26-bob. PL/SQL'ning obyektga yo'naltirilgan jihatlari
--  Topshiriqlar (ch26.html)
-- =========================================================================
--  Bob mavzulari:
--   - Oracle obyekt imkoniyatlariga kirish
--   - Misollar orqali obyekt turlari
--   - Obyekt ko'rinishlari
--   - Obyekt turlari va obyekt ko'rinishlarini qo'llab-quvvatlash
--   - (Asosan) relyatsion dasturchining yakuniy fikrlari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch26.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- shaxs_t obyekt turini (ism, familiya) va toliq_ism metodini yarating.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Obyekt o'zgaruvchisini e'lon qilib, uni initsializatsiyasiz ishlatishga
-- urinib ko'ring. Xato nima?
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- shaxs_t turidagi obyekt jadvalini yarating va qator qo'shing.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Obyekt jadvalidan VALUE() bilan obyektni o'qib, metodini chaqiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- NOT FINAL supertip va UNDER bilan subtip (talaba_t — kurs raqami bilan)
-- yarating, metodni OVERRIDING bilan qayta belgilang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- O'z konstruktoringizni yozing: ism va familiyani bo'shliqdan tozalab,
-- katta harf bilan boshlasin.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- MAP metodi bilan obyektlarni familiya bo'yicha saralash va taqqoslash
-- imkonini bering.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- TREAT va IS OF bilan obyekt jadvalidan faqat talaba_t qatorlarini olib,
-- subtip atributini o'qing.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Relyatsion kitoblar jadvali ustida obyekt ko'rinishi yarating (WITH
-- OBJECT IDENTIFIER (id)) va unga INSTEAD OF UPDATE trigger yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- REF bilan "kitob → muallif" bog'lanishini qiling, muallifni o'chirib,
-- osilib qolgan (dangling) ko'rsatkichni IS DANGLING bilan toping.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch26.sql tugadi.
