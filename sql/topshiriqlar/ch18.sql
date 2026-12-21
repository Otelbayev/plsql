-- =========================================================================
--  18-bob. Paketlar
--  Topshiriqlar (ch18.html)
-- =========================================================================
--  Bob mavzulari:
--   - Nega paketlar?
--   - Paketlarni yaratish qoidalari
--   - Paket elementlarini chaqirish qoidalari
--   - Paket ma'lumotlari bilan ishlash
--   - Paketlarni qachon ishlatish kerak
--   - Paketlar va obyekt turlari
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch18.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitob_api paketini yarating: spetsifikatsiyada qosh va ol dasturlari,
-- tanada ularning amalga oshirilishi bo'lsin.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Paket spetsifikatsiyasida konstanta (c_max_sahifa) e'lon qilib, uni
-- boshqa blokdan ishlating.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Paket tanasida yopiq (private) funksiya yozing va uni tashqaridan
-- chaqirishga urinib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Paket o'zgaruvchisi sessiya davomida qiymatini saqlashini ko'rsating:
-- hisoblagichni oshiruvchi protsedurani bir necha marta chaqiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Paket initsializatsiya qismida ma'lumotlarni keshlang (masalan, tez-tez
-- kerak bo'ladigan sozlamalarni jadvaldan o'qing).
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ikki sessiyada paket o'zgaruvchisini o'zgartirib, ular bir-biriga ta'sir
-- qilmasligini ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Paket kursorini e'lon qilib, uni bir protsedurada ochib, boshqasida
-- o'qing. Yopishni unutsangiz nima bo'ladi?
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Paket tanasini qayta kompilyatsiya qilib, boshqa sessiyada ORA-04068
-- xatosini kuzating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- PRAGMA SERIALLY_REUSABLE bilan va usiz paket o'zgaruvchisining
-- xatti-harakatini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Kitoblar jadvali uchun to'liq API paketi yozing: qo'shish, yangilash,
-- o'chirish, id bo'yicha olish va xatolar uchun nomli istisnolar. Jadvalga
-- to'g'ridan-to'g'ri DML o'rniga faqat shu paketdan foydalaning.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch18.sql tugadi.
