-- =========================================================================
--  7-bob. Dastur ma'lumotlari bilan ishlash
--  Topshiriqlar (ch07.html)
-- =========================================================================
--  Bob mavzulari:
--   - Dastur ma'lumotlariga nom berish
--   - PL/SQL ma'lumot turlari sharhi
--   - Dastur ma'lumotlarini e'lon qilish
--   - Dasturchi aniqlagan subtiplar
--   - Turlar orasida aylantirish
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch07.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitoblar.nomi%TYPE bilan o'zgaruvchi e'lon qilib, unga kitob nomini
-- o'qing. Bunday e'lonning afzalligi nimada?
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- kitoblar%ROWTYPE yozuvini e'lon qilib, bitta qatorni to'liq o'qing va
-- maydonlarini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- CONSTANT bilan QQS stavkasini (masalan, 0.12) e'lon qiling va uni
-- o'zgartirishga urinib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- NOT NULL o'zgaruvchini boshlang'ich qiymatsiz e'lon qilishga urinib
-- ko'ring. Xato nima deydi?
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- SUBTYPE bilan ism_t (VARCHAR2(100)) va musbat_son_t (POSITIVE)
-- subtiplarini yarating va ishlatib ko'ring. musbat_son_tga 0 berilsa nima
-- bo'ladi?
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Yashirin aylantirishga uchta misol yozing (satr → son, son → satr, satr →
-- sana) va har birini TO_NUMBER, TO_CHAR, TO_DATE bilan aniq aylantirishga
-- almashtiring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- TO_NUMBER('12a3' DEFAULT 0 ON CONVERSION ERROR) va
-- VALIDATE_CONVERSION('12a3' AS NUMBER) natijalarini tekshiring (12.2+).
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Kursorga langarlangan yozuv e'lon qiling: CURSOR c IS SELECT nomi,
-- sahifalar FROM kitoblar; va r c%ROWTYPE;.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Bitta paketda loyiha uchun umumiy turlarni (pul_t NUMBER(14,2), kod_t
-- VARCHAR2(20) va h.k.) e'lon qiling va boshqa protseduralarda ulardan
-- foydalaning. Afzalligini tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- NLS_NUMERIC_CHARACTERSni ', ' ga o'zgartirib, TO_NUMBER('1.5') va
-- yashirin aylantirish qanday o'zgarishini ko'rsating. Mustahkam kod yozish
-- qoidasini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch07.sql tugadi.
