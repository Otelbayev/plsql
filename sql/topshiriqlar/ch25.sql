-- =========================================================================
--  25-bob. PL/SQL'da globallashtirish va lokalizatsiya
--  Topshiriqlar (ch25.html)
-- =========================================================================
--  Bob mavzulari:
--   - Umumiy nazar va atamalar
--   - Unicode asoslari
--   - Belgilar semantikasi
--   - Satrlarni saralash tartibi
--   - Ko'p tilli axborot qidiruvi
--   - Sana va vaqt
--   - Valyutani aylantirish
--   - PL/SQL uchun Globallashtirish ishlab chiqish to'plami
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch25.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Bazangiz va milliy belgilar to'plamini NLS_DATABASE_PARAMETERSdan
-- aniqlang.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- LENGTH va LENGTHB bilan "O'zbekiston" va "Ўзбекистон" so'zlarining belgi
-- va bayt uzunligini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- VARCHAR2(10 BYTE) va VARCHAR2(10 CHAR) ustunlariga 10 ta kirill harfini
-- yozishga urinib ko'ring.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Sessiya tilini ALTER SESSION SET NLS_LANGUAGE = 'LATIN UZBEK' bilan
-- o'zgartirib, oy nomlarini chiqaring (versiyangizda mavjud bo'lsa).
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Kitob nomlarini NLSSORT(nomi, 'NLS_SORT=BINARY_CI') bilan katta-kichik
-- harfni farqlamay saralang.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Lotin va kirill yozuvidagi nomlar aralash ro'yxatni GENERIC_M va BINARY
-- bilan saralab, natijalarni taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- UTL_I18N.ESCAPE_REFERENCE yoki UNISTR bilan Unicode belgilarini kodlang
-- va qayta tiklang.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Bitta pul summasini NLS_CURRENCY va NLS_ISO_CURRENCYni o'zgartirib, turli
-- valyuta ko'rinishlarida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- O'zbek lotin alifbosi tartibida (a, b, d, e, f, g, h, i, j, k, l, m, n,
-- o, p, q, r, s, t, u, v, x, y, z, oʻ, gʻ, sh, ch, ng) saralash kalitini
-- qaytaruvchi funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Ko'p tilli tarjimalar jadvalini loyihalang (kalit, til, matn) va sessiya
-- tiliga qarab matnni qaytaruvchi, tarjima bo'lmasa standart tilga
-- qaytuvchi funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch25.sql tugadi.
