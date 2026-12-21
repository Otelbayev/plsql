-- =========================================================================
--  3-bob. Til asoslari
--  Topshiriqlar (ch03.html)
-- =========================================================================
--  Bob mavzulari:
--   - PL/SQL blok tuzilishi
--   - PL/SQL belgilar to'plami
--   - Identifikatorlar
--   - Literallar
--   - Nuqtali vergul ajratuvchisi
--   - Izohlar
--   - PRAGMA kalit so'zi
--   - Belgilar (labels)
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch03.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

   SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- Uch qismli (DECLARE, BEGIN, EXCEPTION) blok yozing va har qismda nima
-- bo'lishini izohda tushuntiring.
-- =========================================================================
pro   
pro    === 1-topshiriq ===

-- Yechimingiz:


-- =========================================================================
-- 2-topshiriq [Oson]
--
-- Quyidagi identifikatorlardan qaysilari to'g'ri: l_soni, 2oy, jami$,
-- umumiy-summa, "Kitob nomi", hisob#? Sababini yozing.
-- =========================================================================
pro   
pro    === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- Ichida apostrof bor satrni ikki usulda yozing: qo'sh apostrof bilan va
-- q'[...]' literali bilan. Masalan, O'zbekiston.
-- =========================================================================
pro   
pro    === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- Bir qatorli va ko'p qatorli izohlarni ishlating. Ko'p qatorli izohni
-- ichma-ich yozib bo'lmasligini sinab ko'ring.
-- =========================================================================
pro   
pro    === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Tashqi va ichki blokda bir xil nomli o'zgaruvchi e'lon qiling. Ichki
-- blokdan tashqi o'zgaruvchiga blok belgisi orqali murojaat qiling.
-- =========================================================================
pro   
pro    === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- kitoblar jadvalida nomi ustuni bor. Lokal o'zgaruvchiga ham nomi deb nom
-- berib WHERE nomi = nomi yozsangiz nima bo'lishini sinang va xavfini
-- tushuntiring.
-- =========================================================================
pro   
pro    === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- NULLning turli joylardagi xatti-harakatini ko'rsatuvchi blok yozing: NULL
-- = NULL, NULL || 'a', 5 + NULL.
-- =========================================================================
pro   
pro    === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- PRAGMA EXCEPTION_INIT bilan -2292 xato kodiga nom bering va uni ushlab
-- ko'ring.
-- =========================================================================
pro   
pro    === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- Uch darajali ichma-ich blok yozing, har darajada belgili o'zgaruvchi
-- e'lon qiling va eng ichki blokdan uchalasini ham chiqaring. Ko'rinish
-- sohasi qoidalarini izohda yozing.
-- =========================================================================
pro   
pro    === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Bitta satr literalida yangi qator, tab va Unicode belgisini (masalan, №
-- belgisi, kodi U+2116) qanday hosil qilishni ko'rsating.
-- =========================================================================
pro   
pro    === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
pro    ch03.sql tugadi.