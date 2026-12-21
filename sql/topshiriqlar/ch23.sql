-- =========================================================================
--  23-bob. Ilova xavfsizligi va PL/SQL
--  Topshiriqlar (ch23.html)
-- =========================================================================
--  Bob mavzulari:
--   - Xavfsizlikka umumiy nazar
--   - Shifrlash
--   - Qator darajasidagi xavfsizlik
--   - Ilova kontekstlari
--   - Nozik donali audit
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch23.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- DBMS_CRYPTO.HASH bilan matnning SHA-256 xeshini hisoblang.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- DBMS_CRYPTO.RANDOMBYTES bilan 32 baytlik tasodifiy kalit yarating.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- SYS_CONTEXT('USERENV', ...) bilan joriy foydalanuvchi, IP manzil va
-- dastur nomini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Nima uchun parollarni shifrlab emas, tuzli xesh qilib saqlash kerakligini
-- tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- AES-256 bilan matnni shifrlab, keyin qayta deshifrlang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Parolni tuz bilan xeshlab saqlovchi va tekshiruvchi ikki funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Ilova konteksti yarating va unga faqat ishonchli paket orqali qiymat
-- yozing. To'g'ridan-to'g'ri SET_CONTEXT chaqiruvi xato berishini
-- ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- hisoblar jadvaliga FGA siyosati qo'shing: 10 000 000 dan katta balansli
-- qatorlarni o'qish auditga yozilsin.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- RLS siyosati yozing: har foydalanuvchi faqat o'z filialidagi hisoblarni
-- ko'rsin (filial ilova kontekstidan olinsin).
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Ustunga sezgir RLS qiling: hamma qatorlar ko'rinsin, lekin boshqa filial
-- qatorlarida balans NULL bo'lib ko'rinsin.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch23.sql tugadi.
