-- =========================================================================
--  4-bob. Shartli va ketma-ket boshqaruv
--  Topshiriqlar (ch04.html)
-- =========================================================================
--  Bob mavzulari:
--   - IF operatorlari
--   - CASE operatorlari va ifodalari
--   - GOTO operatori
--   - NULL operatori
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch04.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Kitob sahifalari soniga qarab "kichik" (< 100), "o'rta" (100–400),
-- "katta" (> 400) deb chiqaruvchi IF-ELSIF yozing.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Xuddi shu vazifani qidiruvli CASE operatori bilan yozing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Hafta kuni raqamiga (1–7) qarab nomini qaytaradigan CASE ifodasini
-- yozing.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Hech bir WHEN mos kelmaydigan CASE operatori va CASE ifodasini bajaring.
-- Natijalar qanday farq qiladi?
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Hisob balansi va so'ralgan summaga qarab "ruxsat", "yetarli emas" yoki
-- "hisob bloklangan" deb qaror qiladigan ichma-ich IF yozing, so'ng uni
-- bitta tekis IF-ELSIFga aylantiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Qisqa tutashuvli hisoblashni isbotlang: IF FALSE AND sekin_funksiya()
-- THEN da funksiya chaqirilmasligini ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- IF l_a = l_b THEN ... ELSE ... END IF; da ikkala qiymat NULL bo'lsa qaysi
-- tarmoq bajariladi? NULL'ni hisobga oluvchi to'g'ri shartni yozing.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- NULL; operatoridan ikki joyda foydalaning: CASEdagi "hech narsa
-- qilmaslik" tarmog'ida va GOTO belgisidan keyin.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Kitob qarzdorlik kunlariga qarab jarima hisoblang: 7 kungacha 0, 8–30 kun
-- kuniga 1000 so'm, 30 dan ortiq bo'lsa 30 000 dan oshmasin. Ham IF, ham
-- CASE ifodasi bilan yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- GOTO ishlatilgan kodni yozing, so'ng uni GOTOsiz (sikl, EXIT yoki ichki
-- protsedura bilan) qayta yozing va qaysi biri o'qishga osonligini
-- tushuntiring.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch04.sql tugadi.
