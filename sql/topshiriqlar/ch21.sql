-- =========================================================================
--  21-bob. PL/SQL unumdorligini optimallashtirish
--  Topshiriqlar (ch21.html)
-- =========================================================================
--  Bob mavzulari:
--   - Optimallashtirishga yordam beruvchi vositalar
--   - Optimallashtiruvchi kompilyator
--   - Ma'lumotlarni keshlash usullari
--   - Takroriy SQL uchun ommaviy ishlov berish
--   - Pipelined jadval funksiyalari bilan unumdorlikni oshirish
--   - Maxsus optimallashtirish usullari
--   - Unumdorlikka umumiy nazar
--
--  Tayyorgarlik: o'quv bazasi sql/baza.sql skripti bilan o'rnatiladi
--  (SYS sifatida, bir marta). Keyin PLSQL_UZ sifatida ulaning va har
--  topshiriq ostidagi bo'sh joyga yechimingizni yozing. Ishga tushirish:
--     SQL> @sql/topshiriqlar/ch21.sql
--  Daraja: Oson, O'rta, Qiyin. Maslahatlar qo'llanma sahifasida.
-- =========================================================================

SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON
SET LINESIZE 200


-- =========================================================================
-- 1-topshiriq [Oson]
--
-- DBMS_UTILITY.GET_TIME bilan biror blokning bajarilish vaqtini soniyaning
-- yuzdan bir qismigacha o'lchang.
-- =========================================================================
PROMPT
PROMPT === 1-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 2-topshiriq [Oson]
--
-- 10 000 qatorni siklda alohida INSERT bilan va FORALL bilan qo'shib,
-- vaqtni taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 2-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 3-topshiriq [Oson]
--
-- BULK COLLECT bilan barcha kitoblarni to'plamga oling va sikl bilan o'qish
-- bilan vaqtini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 3-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 4-topshiriq [Oson]
--
-- PLSQL_OPTIMIZE_LEVEL joriy qiymatini USER_PLSQL_OBJECT_SETTINGSdan
-- tekshiring.
-- =========================================================================
PROMPT
PROMPT === 4-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 5-topshiriq [O'rta]
--
-- Katta jadvalni BULK COLLECT ... LIMIT 500 bilan bo'laklab o'qing. EXIT
-- shartini to'g'ri joyga qo'ying.
-- =========================================================================
PROMPT
PROMPT === 5-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 6-topshiriq [O'rta]
--
-- FORALL ... SAVE EXCEPTIONS bilan ba'zi qatorlari xato beradigan yuklashni
-- bajaring va SQL%BULK_EXCEPTIONS orqali xatolarni chiqaring.
-- =========================================================================
PROMPT
PROMPT === 6-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 7-topshiriq [O'rta]
--
-- RESULT_CACHE funksiya yozing (masalan, sozlama qiymatini olish) va uni
-- ko'p marta chaqirib keshdan foydalanishni ko'rsating.
-- =========================================================================
PROMPT
PROMPT === 7-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 8-topshiriq [O'rta]
--
-- DETERMINISTIC funksiyani SQL so'rovda ishlatib, bir xil argument uchun
-- chaqiruvlar soni kamayishini kuzating.
-- =========================================================================
PROMPT
PROMPT === 8-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 9-topshiriq [Qiyin]
--
-- DBMS_HPROF (yoki DBMS_PROFILER) bilan biror protsedurani profillang va
-- eng ko'p vaqt olgan qismni toping.
-- =========================================================================
PROMPT
PROMPT === 9-topshiriq ===

-- Yechimingiz:




-- =========================================================================
-- 10-topshiriq [Qiyin]
--
-- Qatorma-qator INSERT ... SELECT yuklashni pipelined funksiya asosidagi
-- bitta INSERT INTO ... SELECT * FROM TABLE(f(CURSOR(...))) ga aylantiring
-- va vaqtini taqqoslang.
-- =========================================================================
PROMPT
PROMPT === 10-topshiriq ===

-- Yechimingiz:



-- =========================================================================
PROMPT ch21.sql tugadi.
