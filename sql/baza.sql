-- =====================================================================
--  Oracle PL/SQL o'zbekcha qo'llanma — topshiriqlar uchun o'quv bazasi
-- =====================================================================
--  Nima qiladi:
--    1) PLSQL_UZ (asosiy) va PLSQL_UZ2 (ikkinchi foydalanuvchi) sxemalarini
--       yaratadi va topshiriqlarga kerakli huquqlarni beradi;
--    2) PLSQL_UZ sxemasiga ulanib, jadvallar va namunaviy ma'lumotlarni yuklaydi.
--
--  Talablar: Oracle 12.2 yoki yangiroq (19c, 21c, 23ai/26ai, Oracle Free).
--  Kim ishga tushiradi: SYS AS SYSDBA, PDB ichida (masalan, FREEPDB1, ORCLPDB1).
--    sqlplus sys@localhost:1521/FREEPDB1 as sysdba @baza.sql
--  Kirill matnlar to'g'ri yozilishi uchun SQL*Plus'dan oldin:
--    export NLS_LANG=AMERICAN_AMERICA.AL32UTF8
--  SQLcl'da ham ishlaydi: sql sys@localhost:1521/FREEPDB1 as sysdba @baza.sql
--
--  DIQQAT: skript PLSQL_UZ va PLSQL_UZ2 foydalanuvchilarini barcha
--  obyektlari bilan O'CHIRIB, qaytadan yaratadi. Shu nomli sxemangizda
--  kerakli ma'lumot bo'lsa, ishga tushirmang.
-- =====================================================================

SET DEFINE ON
SET VERIFY OFF
SET FEEDBACK OFF
SET SERVEROUTPUT ON

PROMPT
PROMPT === Oracle PL/SQL o'zbekcha qo'llanma: o'quv bazasini o'rnatish ===
PROMPT
ACCEPT ulanish CHAR DEFAULT 'localhost:1521/FREEPDB1' PROMPT 'Ulanish satri (Enter = localhost:1521/FREEPDB1): '
ACCEPT parol   CHAR PROMPT 'PLSQL_UZ va PLSQL_UZ2 uchun yangi parol: ' HIDE
ACCEPT katalog CHAR DEFAULT '/tmp' PROMPT 'Server katalogi (UTL_FILE uchun, Enter = /tmp): '

WHENEVER SQLERROR EXIT FAILURE

BEGIN
   IF '&parol' IS NULL THEN
      RAISE_APPLICATION_ERROR(-20000, 'Parol bo''sh bo''lmasligi kerak. Skriptni qayta ishga tushiring.');
   END IF;
END;
/

-- ---------------------------------------------------------------------
-- 1-qism. Foydalanuvchilar va huquqlar (SYS sifatida)
-- ---------------------------------------------------------------------
PROMPT 1/2. Foydalanuvchilar va huquqlar...

DECLARE
   PROCEDURE ochir(p_user VARCHAR2) IS
   BEGIN
      EXECUTE IMMEDIATE 'DROP USER ' || p_user || ' CASCADE';
   EXCEPTION
      WHEN OTHERS THEN
         IF SQLCODE != -1918 THEN RAISE; END IF;   -- foydalanuvchi yo'q
   END;
BEGIN
   ochir('PLSQL_UZ2');
   ochir('PLSQL_UZ');
END;
/

CREATE USER plsql_uz  IDENTIFIED BY "&parol" QUOTA UNLIMITED ON users;
CREATE USER plsql_uz2 IDENTIFIED BY "&parol" QUOTA 50M ON users;

-- Asosiy foydalanuvchi: 1–28-boblar topshiriqlari uchun
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE,
      CREATE PROCEDURE, CREATE TRIGGER, CREATE TYPE, CREATE SYNONYM,
      CREATE MATERIALIZED VIEW, CREATE JOB, CREATE LIBRARY
   TO plsql_uz;
-- 23-bob: ilova kontekstlari
GRANT CREATE ANY CONTEXT, DROP ANY CONTEXT TO plsql_uz;
-- 19-bob: LOGON ON DATABASE
GRANT ADMINISTER DATABASE TRIGGER TO plsql_uz;
-- 20-bob: debug
GRANT DEBUG CONNECT SESSION       TO plsql_uz;
-- 23-bob: shifrlash
GRANT EXECUTE ON sys.dbms_crypto  TO plsql_uz;
-- 23-bob: RLS
GRANT EXECUTE ON sys.dbms_rls     TO plsql_uz;
-- 23-bob: FGA
GRANT EXECUTE ON sys.dbms_fga     TO plsql_uz;
-- 5-bob: DBMS_LOCK.SLEEP (eski usul)
GRANT EXECUTE ON sys.dbms_lock    TO plsql_uz;
-- 21-bob: profillash
GRANT EXECUTE ON sys.dbms_hprof   TO plsql_uz;
-- 24-bob: sessiya xotirasi
GRANT SELECT  ON sys.v_$mystat    TO plsql_uz;
GRANT SELECT  ON sys.v_$statname  TO plsql_uz;
-- 1-bob: versiya
GRANT SELECT  ON sys.v_$version   TO plsql_uz;

-- Ikkinchi foydalanuvchi: 2-bob (GRANT/sinonim) va 24-bob (huquq modellari)
GRANT CREATE SESSION, CREATE TABLE, CREATE SYNONYM, CREATE PROCEDURE TO plsql_uz2;

-- 13- va 22-boblar: server fayllari uchun direktoriya
CREATE OR REPLACE DIRECTORY hisobotlar AS '&katalog';
GRANT READ, WRITE ON DIRECTORY hisobotlar TO plsql_uz;

-- 22-bob: UTL_HTTP uchun tarmoq ruxsati (faqat example.com, 80 va 443 port).
-- Boshqa saytni sinamoqchi bo'lsangiz, host nomini o'zgartirib qayta bajaring.
BEGIN
   DBMS_NETWORK_ACL_ADMIN.APPEND_HOST_ACE(
      host => 'example.com', lower_port => 80, upper_port => 443,
      ace  => xs$ace_type(privilege_list => xs$name_list('http'),
                          principal_name => 'PLSQL_UZ',
                          principal_type => xs_acl.ptype_db));
END;
/

-- ---------------------------------------------------------------------
-- 2-qism. Sxema va ma'lumotlar (PLSQL_UZ sifatida)
-- ---------------------------------------------------------------------
PROMPT 2/2. Jadvallar va ma'lumotlar...
CONNECT plsql_uz/"&parol"@&ulanish
SET FEEDBACK OFF
SET DEFINE OFF

-- Filiallar (23-bob: RLS, ilova konteksti)
CREATE TABLE filiallar (
   id      NUMBER        PRIMARY KEY,
   nomi    VARCHAR2(100) NOT NULL,
   shahar  VARCHAR2(50)  NOT NULL
);

-- Mualliflar (19-bob: INSTEAD OF trigger, 26-bob: REF). Sana faqat aniq ma'lum bo'lganlarda.
CREATE TABLE mualliflar (
   id              NUMBER        PRIMARY KEY,
   ism             VARCHAR2(200) NOT NULL UNIQUE,
   tugilgan_sana   DATE,
   mamlakat        VARCHAR2(50)
);

-- Kitoblar: deyarli hamma boblarning asosiy jadvali.
-- Ustunlar bosh sahifadagi bilan bir xil. nomi ataylab NULL bo'lishi mumkin
-- (19-bobda uni trigger bilan tekshirasiz), yil ustuni yo'q (20-bobda qo'shasiz).
CREATE TABLE kitoblar (
   id          NUMBER PRIMARY KEY,
   nomi        VARCHAR2(200),
   muallif     VARCHAR2(200),
   sahifalar   NUMBER
);
CREATE SEQUENCE kitoblar_seq START WITH 1000;

-- Hisoblar: 1, 4, 6, 14, 15, 19, 23-boblar
CREATE TABLE hisoblar (
   id          NUMBER PRIMARY KEY,
   egasi       VARCHAR2(100),
   balans      NUMBER(12,2),
   filial_id   NUMBER REFERENCES filiallar,
   holat       VARCHAR2(20) DEFAULT 'faol' NOT NULL
               CHECK (holat IN ('faol', 'bloklangan'))
);
CREATE SEQUENCE hisoblar_seq START WITH 1000;

-- O'quvchilar: 8-bob va A ilova (telefon, e-pochta, muntazam ifodalar).
-- Telefon va e-pochtalar ataylab har xil, ba'zilari noto'g'ri yozilgan.
CREATE TABLE oquvchilar (
   id          NUMBER PRIMARY KEY,
   ism         VARCHAR2(100) NOT NULL,
   telefon     VARCHAR2(30),
   email       VARCHAR2(100),
   hisob_id    NUMBER REFERENCES hisoblar
);

-- Ijaralar: 4-bob (jarima), 10-bob (kechikish), 21-bob (katta jadval)
CREATE TABLE ijaralar (
   id          NUMBER PRIMARY KEY,
   kitob_id    NUMBER NOT NULL REFERENCES kitoblar,
   oquvchi_id  NUMBER NOT NULL REFERENCES oquvchilar,
   berildi     TIMESTAMP NOT NULL,
   qaytdi      TIMESTAMP            -- NULL: hali qaytarilmagan
);

-- Navbat: 5-bob (to'xtash yozuvini kutuvchi sikl)
CREATE TABLE navbat (
   id          NUMBER GENERATED BY DEFAULT AS IDENTITY PRIMARY KEY,
   buyruq      VARCHAR2(50) NOT NULL,
   yaratildi   TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL
);

-- Parametrlar: 18-bob (paketda keshlash), 21-bob (RESULT_CACHE).
-- 13-bobdagi ANYDATA "sozlamalar" jadvalini o'zingiz yaratasiz, shuning uchun nom boshqa.
CREATE TABLE parametrlar (
   nomi        VARCHAR2(50) PRIMARY KEY,
   qiymat      VARCHAR2(200)
);

COMMENT ON TABLE kitoblar    IS 'Kutubxona kitoblari (qo''llanmaning asosiy jadvali)';
COMMENT ON TABLE hisoblar    IS 'O''quvchilar hisoblari va balanslari';
COMMENT ON TABLE ijaralar    IS 'Kitob ijaralari: berilgan va qaytarilgan vaqt';
COMMENT ON TABLE navbat      IS '5-bob: ''toxta'' yozuvi qo''shilsa, sikl to''xtaydi';
COMMENT ON TABLE parametrlar IS 'Tizim sozlamalari (kalit — qiymat)';

-- --- Ma'lumotlar ------------------------------------------------------
INSERT INTO filiallar VALUES (1, 'Markaziy kutubxona', 'Toshkent');
INSERT INTO filiallar VALUES (2, 'Registon filiali',   'Samarqand');
INSERT INTO filiallar VALUES (3, 'Ark filiali',        'Buxoro');

INSERT INTO mualliflar VALUES (1,  'Alisher Navoiy', DATE '1441-02-09', 'Temuriylar davlati');
INSERT INTO mualliflar VALUES (2,  'Zahiriddin Muhammad Bobur', DATE '1483-02-14', 'Boburiylar davlati');
INSERT INTO mualliflar VALUES (3,  'Abdulla Qodiriy', DATE '1894-04-10', 'O''zbekiston');
INSERT INTO mualliflar VALUES (4,  'Cho''lpon', NULL, 'O''zbekiston');
INSERT INTO mualliflar VALUES (5,  'Oybek', DATE '1905-01-10', 'O''zbekiston');
INSERT INTO mualliflar VALUES (6,  'G''afur G''ulom', DATE '1903-05-10', 'O''zbekiston');
INSERT INTO mualliflar VALUES (7,  'Abdulla Qahhor', DATE '1907-09-17', 'O''zbekiston');
INSERT INTO mualliflar VALUES (8,  'Said Ahmad', NULL, 'O''zbekiston');
INSERT INTO mualliflar VALUES (9,  'Pirimqul Qodirov', NULL, 'O''zbekiston');
INSERT INTO mualliflar VALUES (10, 'O''tkir Hoshimov', DATE '1941-08-05', 'O''zbekiston');
INSERT INTO mualliflar VALUES (11, 'Xudoyberdi To''xtaboyev', NULL, 'O''zbekiston');
INSERT INTO mualliflar VALUES (12, 'Tohir Malik', NULL, 'O''zbekiston');
INSERT INTO mualliflar VALUES (13, 'Erkin Vohidov', DATE '1936-12-28', 'O''zbekiston');
INSERT INTO mualliflar VALUES (14, 'Abdulla Oripov', DATE '1941-03-21', 'O''zbekiston');
INSERT INTO mualliflar VALUES (15, 'Steven Feuerstein', NULL, 'AQSh');

-- Nomlarda ataylab katta-kichik harf, ortiqcha bo'shliq va kirill yozuvi bor
-- (8-, 19-, 25-boblar topshiriqlari uchun).
INSERT INTO kitoblar VALUES (1,  'Xamsa',                         'Alisher Navoiy',            1280);
INSERT INTO kitoblar VALUES (2,  'Mahbub ul-qulub',               'Alisher Navoiy',             180);
INSERT INTO kitoblar VALUES (3,  'Lison ut-tayr',                 'Alisher Navoiy',             320);
INSERT INTO kitoblar VALUES (4,  'Boburnoma',                     'Zahiriddin Muhammad Bobur',  540);
INSERT INTO kitoblar VALUES (5,  'O''tkan kunlar',                'Abdulla Qodiriy',            416);
INSERT INTO kitoblar VALUES (6,  'Mehrobdan chayon',              'Abdulla Qodiriy',            288);
INSERT INTO kitoblar VALUES (7,  'Kecha va kunduz',               'Cho''lpon',                  352);
INSERT INTO kitoblar VALUES (8,  'Navoiy',                        'Oybek',                      480);
INSERT INTO kitoblar VALUES (9,  'Qutlug'' qon',                  'Oybek',                      400);
INSERT INTO kitoblar VALUES (10, 'Shum bola',                     'G''afur G''ulom',            176);
INSERT INTO kitoblar VALUES (11, 'Sarob',                         'Abdulla Qahhor',             368);
INSERT INTO kitoblar VALUES (12, 'O''g''ri',                      'Abdulla Qahhor',              24);
INSERT INTO kitoblar VALUES (13, 'Ufq',                           'Said Ahmad',                 720);
INSERT INTO kitoblar VALUES (14, 'Kelinlar qo''zg''oloni',        'Said Ahmad',                  96);
INSERT INTO kitoblar VALUES (15, 'Yulduzli tunlar',               'Pirimqul Qodirov',           560);
INSERT INTO kitoblar VALUES (16, 'Dunyoning ishlari',             'O''tkir Hoshimov',           256);
INSERT INTO kitoblar VALUES (17, 'Ikki eshik orasi',              'O''tkir Hoshimov',           544);
INSERT INTO kitoblar VALUES (18, 'Sariq devni minib',             'Xudoyberdi To''xtaboyev',    224);
INSERT INTO kitoblar VALUES (19, 'Shaytanat',                     'Tohir Malik',               1500);
INSERT INTO kitoblar VALUES (20, 'O''zbegim',                     'Erkin Vohidov',               64);
INSERT INTO kitoblar VALUES (21, 'Saylanma',                      'Abdulla Oripov',             312);
INSERT INTO kitoblar VALUES (22, 'Oracle PL/SQL Programming',     'Steven Feuerstein',         1340);
INSERT INTO kitoblar VALUES (23, 'Ўткан кунлар',                  'Абдулла Қодирий',            416);
INSERT INTO kitoblar VALUES (24, 'Кеча ва кундуз',                'Чўлпон',                     352);
INSERT INTO kitoblar VALUES (25, '  sariq devni minib  ',         'Xudoyberdi To''xtaboyev',    224);
INSERT INTO kitoblar VALUES (26, 'SHUM BOLA',                     'G''afur G''ulom',            176);
INSERT INTO kitoblar VALUES (27, 'Bolalik',                       'Oybek',                      208);
INSERT INTO kitoblar VALUES (28, 'Kalvak maxzumning xotira daftaridan', 'Abdulla Qodiriy',         48);
INSERT INTO kitoblar VALUES (29, 'Muqaddima (qoralama)',          NULL,                           6);
INSERT INTO kitoblar VALUES (30, 'Alpomish',                      NULL,                         450);

-- Balanslar: manfiy, nol, juda katta va bloklangan hisoblar ataylab bor
INSERT INTO hisoblar VALUES (1,  'Aziza Karimova',     250000.00,  1, 'faol');
INSERT INTO hisoblar VALUES (2,  'Bobur Tursunov',      15000.50,  1, 'faol');
INSERT INTO hisoblar VALUES (3,  'Dilshod Rahimov',    -12000.00,  1, 'faol');
INSERT INTO hisoblar VALUES (4,  'Gulnora Yusupova',        0.00,  1, 'faol');
INSERT INTO hisoblar VALUES (5,  'Jasur Aliyev',     15500000.00,  1, 'faol');
INSERT INTO hisoblar VALUES (6,  'Kamola Ergasheva',   780000.00,  2, 'faol');
INSERT INTO hisoblar VALUES (7,  'Laziz Nazarov',       -3500.75,  2, 'faol');
INSERT INTO hisoblar VALUES (8,  'Malika Saidova',    1200000.00,  2, 'faol');
INSERT INTO hisoblar VALUES (9,  'Nodir Xolmatov',      99000.00,  2, 'bloklangan');
INSERT INTO hisoblar VALUES (10, 'Ozoda Qosimova',   25000000.00,  2, 'faol');
INSERT INTO hisoblar VALUES (11, 'Rustam Mirzayev',      5000.00,  3, 'faol');
INSERT INTO hisoblar VALUES (12, 'Sevara Islomova',    430000.00,  3, 'faol');
INSERT INTO hisoblar VALUES (13, 'Temur Sobirov',      -50000.00,  3, 'bloklangan');
INSERT INTO hisoblar VALUES (14, 'Umida Rasulova',    9999999.99,  3, 'faol');
INSERT INTO hisoblar VALUES (15, 'Shahzod G''aniyev',       NULL,  3, 'faol');

INSERT INTO oquvchilar VALUES (1,  'Aziza Karimova',   '+998 90 123-45-67', 'aziza.karimova@example.uz', 1);
INSERT INTO oquvchilar VALUES (2,  'Bobur Tursunov',   '+998 91 234-56-78', 'bobur@example.uz',          2);
INSERT INTO oquvchilar VALUES (3,  'Dilshod Rahimov',  '998901112233',      'dilshod.rahimov@mail',      3);
INSERT INTO oquvchilar VALUES (4,  'Gulnora Yusupova', '(90) 555 44 33',    'gulnora@@example.uz',       4);
INSERT INTO oquvchilar VALUES (5,  'Jasur Aliyev',     '+998 93 777-88-99', 'jasur_aliyev@example.com',  5);
INSERT INTO oquvchilar VALUES (6,  'Kamola Ergasheva', '+998 94 321-65-87', 'KAMOLA@EXAMPLE.UZ',         6);
INSERT INTO oquvchilar VALUES (7,  'Laziz Nazarov',    '90-123-45-67',      NULL,                        7);
INSERT INTO oquvchilar VALUES (8,  'Malika Saidova',   '+998 97 000-11-22', 'malika saidova@example.uz', 8);
INSERT INTO oquvchilar VALUES (9,  'Nodir Xolmatov',   NULL,                'nodir.x@example.uz',        9);
INSERT INTO oquvchilar VALUES (10, 'Ozoda Qosimova',   '+998 99 876-54-32', 'ozoda@example.uz',         10);
INSERT INTO oquvchilar VALUES (11, 'Rustam Mirzayev',  '+998 33 444-55-66', 'rustam@example',           11);
INSERT INTO oquvchilar VALUES (12, 'Sevara Islomova',  '+998 88 222-33-44', 'sevara.i@example.uz',      12);

INSERT INTO parametrlar VALUES ('ijara_muddati_kun',  '14');
INSERT INTO parametrlar VALUES ('jarima_kuniga',      '1000');
INSERT INTO parametrlar VALUES ('jarima_max',         '30000');
INSERT INTO parametrlar VALUES ('kutubxona_nomi',     'Navoiy nomidagi kutubxona');
INSERT INTO parametrlar VALUES ('maks_sahifa',        '2000');
INSERT INTO parametrlar VALUES ('standart_til',       'uz');

-- Ijaralar: 20 000 qator, tasodifiy emas, har safar bir xil chiqadi.
-- Taxminan har 15-qator hali qaytarilmagan (qaytdi IS NULL),
-- bir qismi 14 kunlik muddatdan kechikkan.
INSERT INTO ijaralar (id, kitob_id, oquvchi_id, berildi, qaytdi)
SELECT LEVEL,
       MOD(LEVEL * 7, 30) + 1,
       MOD(LEVEL * 5, 12) + 1,
       TIMESTAMP '2025-01-01 09:00:00'
         + NUMTODSINTERVAL(MOD(LEVEL * 37, 365), 'DAY')
         + NUMTODSINTERVAL(MOD(LEVEL * 11, 9),   'HOUR'),
       CASE WHEN MOD(LEVEL, 15) = 0 THEN NULL
            ELSE TIMESTAMP '2025-01-01 09:00:00'
                   + NUMTODSINTERVAL(MOD(LEVEL * 37, 365), 'DAY')
                   + NUMTODSINTERVAL(MOD(LEVEL * 11, 9),   'HOUR')
                   + NUMTODSINTERVAL(MOD(LEVEL * 13, 31),  'DAY')
                   + NUMTODSINTERVAL(MOD(LEVEL * 3, 8),    'HOUR')
       END
FROM dual
CONNECT BY LEVEL <= 20000;
CREATE SEQUENCE ijaralar_seq START WITH 20001;

CREATE INDEX ijaralar_kitob_i   ON ijaralar (kitob_id);
CREATE INDEX ijaralar_oquvchi_i ON ijaralar (oquvchi_id);
CREATE INDEX hisoblar_filial_i  ON hisoblar (filial_id);

-- 21-bob: DBMS_HPROF natija jadvallari (18c va yangiroq), PLSQL_UZ sxemasida
BEGIN
   EXECUTE IMMEDIATE q'[BEGIN DBMS_HPROF.CREATE_TABLES(force_it => TRUE); END;]';
EXCEPTION
   WHEN OTHERS THEN NULL;   -- eski versiyada dbmshptab.sql skriptidan foydalaning
END;
/

COMMIT;

BEGIN
   DBMS_STATS.GATHER_SCHEMA_STATS(USER);
END;
/

-- ---------------------------------------------------------------------
-- Natija
-- ---------------------------------------------------------------------
SET FEEDBACK ON
PROMPT
PROMPT O'quv bazasi tayyor. Jadvallar va qatorlar soni:
SELECT 'filiallar'   AS jadval, COUNT(*) AS qatorlar FROM filiallar   UNION ALL
SELECT 'mualliflar',  COUNT(*) FROM mualliflar  UNION ALL
SELECT 'kitoblar',    COUNT(*) FROM kitoblar    UNION ALL
SELECT 'hisoblar',    COUNT(*) FROM hisoblar    UNION ALL
SELECT 'oquvchilar',  COUNT(*) FROM oquvchilar  UNION ALL
SELECT 'ijaralar',    COUNT(*) FROM ijaralar    UNION ALL
SELECT 'navbat',      COUNT(*) FROM navbat      UNION ALL
SELECT 'parametrlar', COUNT(*) FROM parametrlar;

PROMPT Endi ulaning:  sqlplus plsql_uz@<ulanish satri>
PROMPT (ikkinchi foydalanuvchi: plsql_uz2, parol bir xil)
WHENEVER SQLERROR CONTINUE
