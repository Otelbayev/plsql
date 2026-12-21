-- =========================================================================
--  20-bob. PL/SQL kodini boshqarish
--  Topshiriqlar (ch20.html)
-- =========================================================================
--  Bob mavzulari:
--   - Bazadagi kodni boshqarish
--   - Bog'liqliklarni boshqarish va kodni qayta kompilyatsiya qilish
--   - Kompilyatsiya vaqtidagi ogohlantirishlar
--   - PL/SQL dasturlarini sinash
--   - PL/SQL bajarilishini kuzatish (tracing)
--   - PL/SQL dasturlarini debug qilish (debugging)
--   - Dastur birliklariga kirishni nazorat qilish uchun oq ro'yxatdan
--     foydalanish
--   - Saqlangan kodni himoyalash
--   - Versiyalarga asoslangan qayta aniqlash bilan tanishuv (Oracle
--     Database 11g R2)
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch20.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- USER_OBJECTSdan sxemangizdagi barcha PL/SQL obyektlari, ularning turi va
-- holatini (STATUS) chiqaring.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- USER_SOURCE bo'yicha qaysi dasturlarda kitoblar so'zi uchrashini toping.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- USER_DEPENDENCIESdan kitoblar jadvaliga bog'liq bo'lgan dasturlarni
-- toping.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- PLSQL_WARNINGS = 'ENABLE:ALL' bilan sessiyada ogohlantirishlarni yoqing
-- va ataylab o'lik kodli protsedurani kompilyatsiya qiling.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Jadvalga ustun qo'shib, unga bog'liq dasturlar yaroqsiz bo'lishini (yoki
-- 11g+ nozik bog'liqlik tufayli bo'lmasligini) tekshiring.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- Sxemadagi barcha yaroqsiz obyektlarni qayta kompilyatsiya qiling.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- USER_ARGUMENTSdan biror paketning har bir dasturi parametrlari, turlari
-- va rejimlarini chiqaring.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- ACCESSIBLE BY bandi bilan yordamchi paketni faqat kitob_api paketidan
-- chaqiriladigan qiling va boshqa joydan chaqirishni sinang.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- PL/Scope'ni yoqib (PLSQL_SCOPE_SETTINGS = 'IDENTIFIERS:ALL'), paketda
-- e'lon qilingan, lekin hech qayerda ishlatilmagan o'zgaruvchilarni
-- topuvchi so'rov yozing.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- utPLSQL (yoki o'z yordamchi protseduralaringiz) bilan pul_otkaz
-- protsedurasi uchun kamida 4 ta sinov yozing: oddiy holat, balans
-- yetmasligi, mavjud bo'lmagan hisob va 0 summa.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch20.sql tugadi.
