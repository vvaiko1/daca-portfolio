-- =====================================================================
-- DACA Nädal 4 – SQL Agregatsioon (grupitöö)
-- Autor:    Vaiko Vainola (GitHub: vvaiko1)
-- Kuupäev:  01.12.2026
-- Roll:     A – Müügi koondandmed (Sales Aggregation)
-- Tabelid:  sales (puhastatud, 10 118 rida), products
-- Eesmärk:  Kristile müügistatistika juhatuse koosolekuks –
--           kuu- ja kategooriapõhised koondnumbrid ning kuised trendid.
-- =====================================================================


-- ---------------------------------------------------------------------
-- SAMM 1: Müük kuude kaupa (2024)
-- Märkus: kaardi päring (ainult >= '2024-01-01') annab 21 rida, sh
-- 2025-01…2025-02 ja 7 vigast tulevikukuud (2025-12…2026-06).
-- Ülesanne küsib 2024. aasta kuid → lisasin ülempiiri, tulemus 12 rida.
-- ---------------------------------------------------------------------
SELECT
  DATE_TRUNC('month', sale_date) AS kuu,
  COUNT(sale_id) AS tellimuste_arv,
  SUM(total_price) AS kogukäive,
  ROUND(AVG(total_price), 2) AS keskmine_tellimus
FROM sales
WHERE sale_date >= '2024-01-01'
  AND sale_date <  '2025-01-01'
GROUP BY DATE_TRUNC('month', sale_date)
ORDER BY kuu;

-- Tulemus: 12 rida (2024-01…2024-12), kokku 5 137 tellimust ja 1 470 358,02 €.
-- Parim kuu 2024-12: 550 tellimust, 170 623,28 €, keskmine 310,22 €.
-- Nõrgim kuu 2024-01: 312 tellimust, 85 618,65 €, keskmine 274,42 €.


-- ---------------------------------------------------------------------
-- SAMM 2: Müük kategooriate kaupa (GROUP BY + HAVING)
-- HAVING piir 350 000 € – näitab ainult suurima käibega kategooriaid.
-- ---------------------------------------------------------------------
SELECT
  p.category AS kategooria,
  COUNT(DISTINCT s.product_id) AS toodete_arv,
  SUM(s.total_price) AS kogumüük,
  ROUND(AVG(p.retail_price), 2) AS keskmine_hind
FROM sales s
JOIN products p ON s.product_id = p.product_id
GROUP BY p.category
HAVING SUM(s.total_price) > 350000
ORDER BY kogumüük DESC;

-- Tulemus: 4 rida.
--   jalanõusid     71 toodet   774 034,75 €   keskm. hind 213,26 €
--   meeste_riided  81 toodet   749 798,72 €   keskm. hind 188,61 €
--   naiste_riided  68 toodet   686 464,24 €   keskm. hind 195,55 €
--   aksessuaarid   62 toodet   393 035,82 €   keskm. hind 122,88 €
-- HAVING jättis välja laste_riided (305 844,45 €).
-- Kontroll: kõik 5 kategooriat kokku = 2 909 177,98 € = kogu puhastatud käive.


-- ---------------------------------------------------------------------
-- SAMM 3: Kuised trendid (CTE + LAG window function)
-- Edasijõudnute tase: kuust-kuusse muutus ja kasvuprotsent.
-- ---------------------------------------------------------------------
WITH kuu_myyk AS (
  SELECT
    DATE_TRUNC('month', sale_date) AS kuu,
    SUM(total_price) AS käive
  FROM sales
  WHERE sale_date >= '2024-01-01'
    AND sale_date <  '2025-01-01'
  GROUP BY DATE_TRUNC('month', sale_date)
)
SELECT
  kuu,
  käive,
  LAG(käive) OVER (ORDER BY kuu) AS eelmine_kuu,
  käive - LAG(käive) OVER (ORDER BY kuu) AS muutus,
  ROUND((käive - LAG(käive) OVER (ORDER BY kuu))
        / LAG(käive) OVER (ORDER BY kuu) * 100, 1) AS kasvu_protsent
FROM kuu_myyk
ORDER BY kuu;

-- Tulemus: 12 rida (jaanuaril muutus = NULL, eelmist kuud pole).
-- Suurim kasv: 2024-12 +60 049,34 € (+54,3%).
-- Suurim langus: 2024-09 −35 602,70 € (−24,6%).
-- Teised suured tõusud: 2024-06 +23,7%, 2024-03 +21,5%, 2024-10 +16,8%.


-- =====================================================================
-- KOKKUVÕTE
-- =====================================================================
-- 1. 2024. aasta käive oli 1 470 358 € (5 137 tellimust, keskmine 286 €).
--    Trend on tõusev: II poolaasta käive oli 22,6% suurem kui I poolaastal
--    ning detsembri käive oli jaanuari omast ligi kaks korda suurem.
-- 2. Parim kuu oli detsember (170 623 €, +54,3% novembrist), nõrgim jaanuar
--    (85 619 €). Suvekuud (juuni–august) hoidsid stabiilselt ~145 000 €/kuus.
-- 3. Suurim langus oli septembris (−24,6%) – pärast suvehooaega.
-- 4. Jalanõud ja meesterõivad toovad kokku 52% kogukäibest; lasteriided on
--    väikseim kategooria (305 844 €) ja ainus, mis jäi alla 350 000 € piiri.
-- 5. Soovitus Kristile: juhatusele tuleb rõhutada tugevat hooajalisust –
--    planeerida laovarud ja turundus detsembri ning suve tippude jaoks
--    ning leida meetmed septembri ja jaanuari languse leevendamiseks.
-- =====================================================================
