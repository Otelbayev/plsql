-- =========================================================================
--  6-bob. Istisnolarni qayta ishlash
--  Topshiriqlar (ch06.html)
-- =========================================================================
--  Bob mavzulari:
--   - Istisnolar bilan ishlash tushunchalari va atamalari
--   - Istisnolarni aniqlash
--   - Istisnolarni ko'tarish
--   - Istisnolarni ushlash
--   - Samarali xatolarni boshqarish arxitekturasini qurish
--   - PL/SQL xatolarni boshqarishdan to'liq foydalanish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch06.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Nolga bo'lishni ataylab chaqirib, ZERO_DIVIDE istisnosini ushlang va
-- tushunarli xabar chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- SELECT INTO uchun NO_DATA_FOUND va TOO_MANY_ROWS istisnolarini alohida
-- ushlang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- O'z istisnongizni (e_balans_yetarli_emas) e'lon qiling, uni RAISE bilan
-- ko'taring va ushlang.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- WHEN OTHERS ichida SQLCODE va SQLERRM qiymatlarini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- hisobdan_yechish(p_id, p_summa) protsedurasini yozing: balans yetmasa
-- RAISE_APPLICATION_ERROR(-20001, ...) bilan xato bersin.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Istisno tarqalishini ko'rsating: ichki blokda ko'tarilgan istisno ichki
-- blokda ushlanmasa, tashqi blokda ushlansin.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Uch darajali chaqiruvda xato bo'lsin va eng tashqi blokda
-- DBMS_UTILITY.FORMAT_ERROR_BACKTRACE bilan xato qaysi qatorda chiqqanini
-- ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Bitta ishlovchida bir nechta istisnoni birlashtiring: WHEN NO_DATA_FOUND
-- OR TOO_MANY_ROWS THEN. Qachon bunday qilish o'rinli?
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Xatolarni jurnalga yozuvchi xato_jurnali jadvalini va avtonom
-- tranzaksiyali jurnalga_yoz protsedurasini yarating. Uni WHEN OTHERS
-- ichida chaqirib, keyin RAISE qiling.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- FORALL ... SAVE EXCEPTIONS yoki LOG ERRORS dan foydalanmasdan, ko'p
-- qatorli ishlovda xato bo'lgan qatorni o'tkazib, qolganlarini davom
-- ettiruvchi sikl yozing. Har bir xatoni alohida yozib boring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch06.sql tugadi.
