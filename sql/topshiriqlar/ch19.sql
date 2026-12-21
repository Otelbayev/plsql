-- =========================================================================
--  19-bob. Triggerlar
--  Topshiriqlar (ch19.html)
-- =========================================================================
--  Bob mavzulari:
--   - DML triggerlari
--   - DDL triggerlari
--   - Ma'lumotlar bazasi hodisalari triggerlari
--   - INSTEAD OF triggerlar
--   - AFTER SUSPEND triggerlar
--   - Triggerlarni qo'llab-quvvatlash
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch19.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitoblar jadvaliga BEFORE INSERT qator triggeri yozing: nom bo'sh bo'lsa
-- xato bersin.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- BEFORE INSERT OR UPDATE triggerida nomni avtomatik TRIM va INITCAP
-- qiling.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- INSERTING, UPDATING, DELETING predikatlari bilan bitta trigger uchta
-- amalni alohida jurnalga yozsin.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- WHEN bandi bilan trigger faqat balans 1 000 000 dan oshganda ishlasin.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- hisoblar uchun audit jadvali va AFTER UPDATE triggerini yarating: eski va
-- yangi balans, kim va qachon o'zgartirgani yozilsin.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Qator triggeri ichida o'sha jadvalni o'qib, mutatsiya xatosini
-- (ORA-04091) chiqaring. Keyin uni birikma (compound) trigger bilan
-- tuzating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Bir jadvalga ikki trigger yozing va FOLLOWS bilan ularning tartibini
-- belgilang.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- LOGON triggeri bilan foydalanuvchi kirishlarini jadvalga yozing.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Ikki jadvaldan tuzilgan ko'rinishga INSTEAD OF INSERT triggeri yozing:
-- ma'lumot ikkala jadvalga to'g'ri taqsimlansin.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- DDL triggeri bilan sxemada jadval o'chirilishini (DROP TABLE) taqiqlang,
-- lekin vaqtinchalik tmp_ bilan boshlanuvchi jadvallarga ruxsat bering.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch19.sql tugadi.
