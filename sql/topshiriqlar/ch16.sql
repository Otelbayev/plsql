-- =========================================================================
--  16-bob. Dinamik SQL va dinamik PL/SQL
--  Topshiriqlar (ch16.html)
-- =========================================================================
--  Bob mavzulari:
--   - NDS operatorlari
--   - O'zgaruvchilarni bog'lash
--   - Obyektlar va to'plamlar bilan ishlash
--   - Dinamik PL/SQL
--   - NDS bo'yicha tavsiyalar
--   - DBMS_SQL qachon kerak
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch16.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- EXECUTE IMMEDIATE bilan vaqtinchalik jadval yarating va o'chiring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Jadval nomini parametr sifatida olib, undagi qatorlar sonini qaytaradigan
-- funksiya yozing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- USING bilan bog'lash o'zgaruvchisini ishlatib, berilgan muallif kitoblari
-- sonini hisoblang.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Dinamik UPDATEdan keyin SQL%ROWCOUNT ishlashini tekshiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- OPEN FOR bilan dinamik so'rovni kursor o'zgaruvchisiga oching va natijani
-- o'qing.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- USING ga NULL literalini to'g'ridan-to'g'ri berishga urinib, xatoni
-- ko'ring va ikki usulda tuzating.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- Dinamik PL/SQL blokini EXECUTE IMMEDIATE 'BEGIN ... END;' bilan bajaring
-- va OUT parametr orqali natija oling.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- Birlashtirish orqali qurilgan so'rovga SQL inyeksiyasini ko'rsating
-- (masalan, ' OR 1=1 --), so'ng uni bog'lash orqali tuzating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Har qanday so'rov ustunlari nomi va turini chiqaruvchi protsedura yozing
-- (DBMS_SQL.DESCRIBE_COLUMNS).
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Ustunlar soni oldindan noma'lum so'rovni bajaruvchi va natijani CSV
-- satrlariga aylantiruvchi protsedura yozing (4-usul).
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch16.sql tugadi.
