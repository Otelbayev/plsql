-- =========================================================================
--  1-bob. PL/SQL'ga kirish
--  Topshiriqlar (ch01.html)
-- =========================================================================
--  Bob mavzulari:
--   - PL/SQL nima?
--   - PL/SQL'ning kelib chiqishi
--   - Mana, PL/SQL shunday
--   - PL/SQL versiyalari haqida
--   - PL/SQL dasturchilari uchun manbalar
--   - Bir necha maslahat
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch01.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- PL/SQL'ni bir-ikki gap bilan ta'riflang: u qanday til va SQL'dan nimasi
-- bilan farq qiladi?
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- kitoblar jadvalidagi qatorlar sonini sanab, natijani DBMS_OUTPUT.PUT_LINE
-- bilan chiqaradigan anonim blok yozing.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- SELECT banner FROM v$version (yoki SELECT * FROM
-- product_component_version) bilan o'z bazangiz versiyasini aniqlang va bob
-- jadvalidagi qaysi PL/SQL versiyasiga to'g'ri kelishini yozing.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Bobda aytilgan PL/SQL'ning uchta asosiy afzalligini sanab, har biriga
-- kutubxona tizimidan bittadan misol keltiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Berilgan id bo'yicha kitob nomini chiqaradigan blok yozing. Kitob
-- topilmasa, "Kitob topilmadi" degan xabar chiqsin.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Kursorli FOR sikli bilan barcha kitoblarni nomi bo'yicha tartiblab, "nomi
-- — muallif" ko'rinishida chiqaring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- hisoblar jadvalidagi balansi 0 dan kichik hisoblar sonini topib, agar
-- ular bo'lsa ogohlantirish, bo'lmasa "Hammasi joyida" deb chiqaradigan
-- blok yozing.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- 12c'da qo'shilgan bitta PL/SQL imkoniyatini tanlang (masalan,
-- UTL_CALL_STACK yoki SQL ichida WITH FUNCTION) va uni ishlatadigan kichik
-- misol yozing.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Bitta blokda: yangi hisob qo'shing, unga 100 000 so'm o'tkazing, natijani
-- tekshiring va xato bo'lsa hamma o'zgarishni bekor qiling.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Bobdagi "Bir necha maslahat" qismidan kelib chiqib, o'z jamoangiz uchun 5
-- banddan iborat kod yozish qoidalari ro'yxatini tuzing.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch01.sql tugadi.
