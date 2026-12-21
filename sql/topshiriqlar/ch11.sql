-- =========================================================================
--  11-bob. Yozuvlar (records)
--  Topshiriqlar (ch11.html)
-- =========================================================================
--  Bob mavzulari:
--   - PL/SQL'dagi yozuvlar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch11.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- kitoblar%ROWTYPE yozuvini e'lon qilib, maydonlarini qo'lda to'ldiring va
-- chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- O'zingiz aniqlagan TYPE manzil_rt IS RECORD (shahar VARCHAR2(50), kocha
-- VARCHAR2(100)); turini yarating va ishlating.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Bir yozuvni boshqasiga bitta o'zlashtirish bilan nusxalang. Qachon bu
-- mumkin emas?
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Yozuvni NULL holatiga keltiring: hamma maydonlarini tozalang.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Yozuv orqali yangi kitob qo'shing: INSERT INTO kitoblar VALUES r; va uni
-- UPDATE ... SET ROW = r bilan yangilang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Ikki yozuv tengligini tekshiruvchi funksiya yozing (r1 = r2 ishlamaydi).
-- NULL maydonlarni ham to'g'ri taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Ichma-ich yozuv yarating: kitob_rt ichida muallif maydoni shaxs_rt turida
-- bo'lsin.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Yozuv qaytaradigan funksiya yozing (kitob_ol(p_id) RETURN
-- kitoblar%ROWTYPE) va natijaning bitta maydonini to'g'ridan-to'g'ri oling.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- 18c qualified expression bilan yozuvni bitta ifodada to'ldiring: r :=
-- kitob_rt(id => 1, nomi => '...', ...). Eski versiyalar uchun muqobil
-- yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- BEFORE UPDATE triggerida :OLD va :NEW psevdoyozuvlarini taqqoslab, qaysi
-- ustunlar o'zgarganini jurnal jadvaliga yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch11.sql tugadi.
