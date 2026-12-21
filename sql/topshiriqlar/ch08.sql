-- =========================================================================
--  8-bob. Satrlar
--  Topshiriqlar (ch08.html)
-- =========================================================================
--  Bob mavzulari:
--   - Satr turlari
--   - Satrlar bilan ishlash
--   - Satr funksiyalari bo'yicha qisqa ma'lumotnoma
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch08.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Kitob nomi va muallifini " — " bilan birlashtirib chiqaring: || va CONCAT
-- bilan.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- UPPER, LOWER, INITCAP funksiyalarini "toshkent shahri" satriga qo'llang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- LENGTH, SUBSTR, INSTR bilan "Alisher Navoiy" satridan familiyani
-- ajrating.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- LPAD bilan kitob idsini 6 xonali ko'rinishga keltiring (masalan, 000042).
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- CHAR(10) va VARCHAR2(10) o'zgaruvchilariga 'abc' yozib, uzunliklari va
-- ularni taqqoslash natijasini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Telefon raqamlari ro'yxatidan (masalan, '+998 90 123-45-67') faqat
-- raqamlarni REGEXP_REPLACE bilan ajrating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- REGEXP_SUBSTR bilan vergul bilan ajratilgan satrning 3-elementini oling:
-- 'olma,nok,uzum,anor'.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Bo'sh satr '' va NULL'ni PL/SQL'da taqqoslang: IF '' IS NULL THEN nima
-- beradi?
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Matndagi so'zlar sonini sanaydigan funksiya yozing: bir nechta bo'shliq
-- va bosh/oxirgi bo'shliqlar to'g'ri hisoblansin.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Lotin yozuvidagi o'zbekcha matnda o' va g' harflaridan keyingi har xil
-- apostroflarni (oddiy apostrof, teskari urg'u belgisi, ’) to'g'ri ʻ
-- belgisiga almashtiradigan funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch08.sql tugadi.
