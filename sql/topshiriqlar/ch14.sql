-- =========================================================================
--  14-bob. DML va tranzaksiyalarni boshqarish
--  Topshiriqlar (ch14.html)
-- =========================================================================
--  Bob mavzulari:
--   - PL/SQL'dagi DML
--   - Tranzaksiyalarni boshqarish
--   - Avtonom tranzaksiyalar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch14.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitoblar jadvaliga yangi qator qo'shing va SQL%ROWCOUNT bilan qo'shilgan
-- qatorlar sonini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- UPDATE bajarib, hech qator o'zgarmasa (SQL%NOTFOUND) xabar chiqaring.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- INSERT ... RETURNING id INTO l_id bilan yangi qatorning identifikatorini
-- oling.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- SAVEPOINT bilan ikki bosqichli o'zgarishning faqat ikkinchi qismini bekor
-- qiling.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- pul_otkaz(p_kimdan, p_kimga, p_summa) protsedurasini yozing: ikkala
-- UPDATE bitta tranzaksiyada bo'lsin, xatoda hammasi bekor qilinsin.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- DUP_VAL_ON_INDEX istisnosini ushlab, mavjud id bilan INSERT urinishini
-- UPDATEga aylantiring. Keyin xuddi shuni MERGE bilan yozing.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Bulk DELETE ... RETURNING ... BULK COLLECT INTO bilan o'chirilgan
-- qatorlar nomlarini to'plamga oling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Avtonom tranzaksiyali jurnal protsedurasini yozing va asosiy tranzaksiya
-- ROLLBACK qilinsa ham jurnal yozuvi qolishini ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Ikki sessiyada bir xil qatorni yangilab, bloklashni kuzating. Keyin
-- SELECT ... FOR UPDATE NOWAIT bilan kutmasdan xato olishni ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Avtonom tranzaksiya ichidan asosiy tranzaksiya bloklagan qatorni
-- yangilashga urinib, o'z-o'zidan tiqilib qolishni (deadlock) ko'rsating.
-- Bundan qanday qochish kerak?
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch14.sql tugadi.
