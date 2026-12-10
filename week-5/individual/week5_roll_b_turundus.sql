-- =====================================================
-- Week 5: UrbanStyle turundusdashboard (Anna vaade)
-- Autor: Vaiko Vainola
-- Kuupäev: 2026-12-10
-- Roll: B - Marketing Dashboard (müügikanalite analüüs)
-- Eesmärk: Näidata Annale, millised müügikanalid toovad kõige
--          rohkem kliente ja müüki ning kuidas uute klientide
--          juurdevool ajas muutub.
-- Tabelid: sales
-- Tööriist: Power BI Desktop (Track A), ühendus Supabase'iga
--           (Session pooler, Import)
-- NB: sales on puhastatud (W3 Samm 0: duplikaadid eemaldatud,
--     10 118 rida). Dashboardil on välja jäetud 32 müüki, mille
--     kuupäev on pärast andmete lõppu (28.02.2025).
-- =====================================================


-- =====================================================
-- EELKONTROLL 1: müügikanalite unikaalsed väärtused
-- (kaardi vihje: kontrolli DISTINCT väärtused enne)
-- =====================================================
SELECT channel, COUNT(*) AS tehinguid
FROM sales
GROUP BY channel
ORDER BY tehinguid DESC;
-- Tulemus: 2 väärtust - pood 6 656, online 3 462
-- -> kirjapilt on ühtlane, standardiseerimist pole vaja


-- =====================================================
-- EELKONTROLL 2: tulevikukuupäevaga müügid
-- =====================================================
SELECT COUNT(*) AS tulevikukuupaevad,
       pg_typeof(MIN(sale_date)) AS tyyp
FROM sales
WHERE sale_date > '2025-02-28';
-- Tulemus: 32 rida, tüüp date
-- -> need müügid jäetakse kõigist päringutest ja dashboardilt välja


-- =====================================================
-- SAMM 1: Müük ja kliendid müügikanalite lõikes
-- (diagramm 1: tulpdiagramm)
-- =====================================================
SELECT s.channel,
       COUNT(DISTINCT s.customer_id) AS kliendid,
       SUM(s.total_price) AS tulu
FROM sales s
WHERE s.sale_date <= '2025-02-28'
GROUP BY s.channel
ORDER BY tulu DESC;
-- Tulemus:
--   pood     2 277 klienti   1 898 205,02 €  (65,4 %)
--   online   1 704 klienti   1 002 107,02 €  (34,6 %)
-- NB: 2 277 + 1 704 = 3 981, kuid ostjaid on kokku 2 551 -
--     paljud kliendid ostavad mõlemas kanalis.
-- NB: COUNT(DISTINCT) jätab külalisostud (customer_id NULL) välja.


-- =====================================================
-- SAMM 2: Uute klientide arv kuude lõikes
-- (diagramm 2: joondiagramm)
-- Uus klient = kliendi esimese ostu kuu
-- =====================================================
WITH esimene_ost AS (
    SELECT customer_id,
           MIN(sale_date) AS esimene_kuupaev
    FROM sales
    WHERE customer_id IS NOT NULL
      AND sale_date <= '2025-02-28'
    GROUP BY customer_id
)
SELECT DATE_TRUNC('month', esimene_kuupaev)::date AS kuu,
       COUNT(*) AS uued_kliendid
FROM esimene_ost
GROUP BY kuu
ORDER BY kuu;
-- Tulemus: 26 rida (01.2023-02.2025), kokku 2 551 klienti
--   2023-01 216 | 2023-02 200 | 2023-03 202 | 2023-04 176
--   2023-05 165 | 2023-06 162 | 2023-07 148 | 2023-08 145
--   2023-09  77 | 2023-10  90 | 2023-11  87 | 2023-12  87
--   2024-01  54 | 2024-02  55 | 2024-03  80 | 2024-04  71
--   2024-05  63 | 2024-06  81 | 2024-07  70 | 2024-08  56
--   2024-09  45 | 2024-10  48 | 2024-11  33 | 2024-12  55
--   2025-01  43 | 2025-02  42
-- NB: 2023. aasta numbrid on üle hinnatud - andmed algavad 01.2023,
--     seega ka varasemad püsikliendid paistavad alguses "uutena".
-- NB: Power BI-sse laaditi see päring otse (Get Data -> PostgreSQL ->
--     Advanced options -> SQL statement) ilma semikoolonita ja
--     kommentaarita, sest Power BI paneb päringu enda päringu sisse.


-- =====================================================
-- POWER BI MÕÕDIK (DAX): unikaalsed kliendid ilma tühjadeta
-- =====================================================
-- Kliendid = DISTINCTCOUNTNOBLANK('public sales'[customer_id])
-- Põhjus: Power BI "Count (Distinct)" loeb tühja väärtuse
-- (külalisostud) üheks lisakliendiks -> pood näitas 2 278, mitte
-- 2 277. DISTINCTCOUNTNOBLANK annab sama tulemuse kui SQL.


-- =====================================================
-- KOKKUVÕTE JA SOOVITUSED (Annale)
-- =====================================================
-- 1. Pood on peamine kanal: 65,4 % müügitulust (1,90 M €) ja
--    2 277 klienti; online toob 34,6 % (1,00 M €) ja 1 704 klienti.
-- 2. Kanalid täiendavad teineteist: kanalite klientide summa (3 981)
--    on suurem kui ostjate arv (2 551), seega paljud ostavad mõlemas.
--    Soovitus: käsitleda online'i ja poodi koos, mitte konkurentidena.
-- 3. Alates 2024. aastast lisandub keskmiselt ~57 uut klienti kuus
--    (796 / 14 kuud), kuid trend on langev: 2024 I poolaasta ~67,
--    II poolaasta ~51, 2025 algus ~42 kuus.
--    Soovitus: uurida, miks uute klientide juurdevool aeglustub.
-- 4. Puuduvad andmed: kampaania- ja reklaamikulusid andmetes pole,
--    seega turunduse ROI-d ega kliendihankimise kulu arvutada ei saa.
-- =====================================================
