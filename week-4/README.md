# Nädal 4: Koondamine (SQL agregatsioon)

## Ülesanne

Turundusjuht Anna Mets: *„Kristi tahab juhatuse koosolekuks numbreid. Keskmine tellimusväärtus, top kategooriad, müügitrendid — KIIRESTI!“*

CEO Kristi Tamm vajab juhatuse koosolekuks koondnumbreid ning iga domeen (müük, kliendid, inventuur, turundus) annab oma osa. Seekord ei piisa lihtsast SELECT-ist – vaja on `GROUP BY`, `HAVING` ja CTE-dega ehitatud analüüse.

Minu roll grupitöös oli **A: müügi koondandmed** (sales + products): kuu- ja kategooriapõhised koondnumbrid ning kuised trendid.

## Kasutatud tööriistad

- PostgreSQL (Supabase)
- SQL: `GROUP BY`, `HAVING`, `DATE_TRUNC`, `COUNT`, `SUM`, `AVG`, `ROUND`, CTE (`WITH`), window function `LAG() OVER`

## Failid

| Fail | Sisu |
|------|------|
| [week4_myyk_aggregation.sql](individual/week4_myyk_aggregation.sql) | Rolli A päringud koos tulemuste ja kokkuvõttega |

## Peamised leiud – müük (roll A)

- **2024. aasta käive oli 1 470 358 €** – 5 137 tellimust, keskmine tellimus 286 €.
- **Trend on tõusev:** II poolaasta käive oli 22,6% suurem kui I poolaastal; detsembri käive oli jaanuari omast ligi kaks korda suurem.
- **Parim kuu oli detsember** (550 tellimust, 170 623 €, +54,3% novembrist), nõrgim jaanuar (85 619 €).
- **Suurim langus oli septembris** (−24,6%) – pärast suvehooaega, mil käive püsis ~145 000 € kuus.
- **Jalanõud ja meesterõivad toovad kokku 52% käibest**; lasteriided on väikseim kategooria (305 844 €).
- **Tähelepanek:** kaardi päring (`sale_date >= '2024-01-01'`) annab 21 rida, sh 7 vigast tulevikukuud (2025-12…2026-06). Lisasin ülempiiri `< '2025-01-01'`, et saada 2024. aasta 12 kuud.

## Tulemused

**Müük kuude kaupa ja kuust-kuusse muutus** (`GROUP BY DATE_TRUNC('month', …)` + CTE + `LAG()`):

| kuu     | tellimusi | kogukäive € | keskmine € | muutus €   | kasv % |
| ------- | --------- | ----------- | ---------- | ---------- | ------ |
| 2024-01 | 312       | 85 618,65   | 274,42     | –          | –      |
| 2024-02 | 334       | 90 181,83   | 270,01     | +4 563,18  | +5,3   |
| 2024-03 | 412       | 109 559,98  | 265,92     | +19 378,15 | +21,5  |
| 2024-04 | 411       | 113 838,38  | 276,98     | +4 278,40  | +3,9   |
| 2024-05 | 413       | 116 843,02  | 282,91     | +3 004,64  | +2,6   |
| 2024-06 | 509       | 144 558,18  | 284,00     | +27 715,16 | +23,7  |
| 2024-07 | 510       | 146 800,80  | 287,84     | +2 242,62  | +1,6   |
| 2024-08 | 511       | 144 870,17  | 283,50     | −1 930,63  | −1,3   |
| 2024-09 | 392       | 109 267,47  | 278,74     | −35 602,70 | −24,6  |
| 2024-10 | 391       | 127 622,32  | 326,40     | +18 354,85 | +16,8  |
| 2024-11 | 392       | 110 573,94  | 282,08     | −17 048,38 | −13,4  |
| 2024-12 | 550       | 170 623,28  | 310,22     | +60 049,34 | +54,3  |

**Müük kategooriate kaupa** (`sales JOIN products`, `HAVING SUM(total_price) > 350 000`):

| kategooria    | toodete arv | kogumüük € | keskmine hind € |
| ------------- | ----------- | ---------- | --------------- |
| jalanõusid    | 71          | 774 034,75 | 213,26          |
| meeste_riided | 81          | 749 798,72 | 188,61          |
| naiste_riided | 68          | 686 464,24 | 195,55          |
| aksessuaarid  | 62          | 393 035,82 | 122,88          |

`HAVING` jättis välja laste_riided (305 844,45 €). Kontroll: kõik 5 kategooriat kokku = 2 909 177,98 € = kogu puhastatud käive.

## Soovitus Kristile

Juhatusele tasub rõhutada tugevat hooajalisust: planeerida laovarud ja turundus detsembri ning suve tippude jaoks ning leida meetmed septembri ja jaanuari languse leevendamiseks.

## Mida õppisin

- **WHERE filtreerib ridu enne grupeerimist, HAVING gruppe pärast** – HAVING-is saab kasutada `SUM()` ja teisi agregaatfunktsioone.
- **CTE teeb keeruka päringu loetavaks** – kõigepealt kuu koondtabel, siis selle peal trendiarvutus.
- **`LAG()` võimaldab võrrelda rida eelmisega** ilma tabelit iseendaga ühendamata.
- **Kontrolli ridade arvu** – oodatud 12 kuu asemel 21 rida paljastas vigased kuupäevad andmetes.

## Meeskonna töö

- [Meeskonna ühine slaid](https://docs.google.com/presentation/d/1aJBgmlg3Ey1DF9zxJUz5Y43_s9pUyKRKmkarUm_Xr18/edit)
- [Meeskonna nädala 4 README](https://github.com/vvaiko1/UrbanStyle-ladu/tree/main/week-4)

## AI kasutamine

Kasutasin Claude'i päringute struktuuri ja oodatavate tulemuste kontrollimiseks CSV-andmete põhjal. AI juhtis tähelepanu, et kaardi päring annab 12 kuu asemel 21 rida vigaste tulevikukuupäevade tõttu. Kõik päringud käivitasin ise Supabase SQL Editoris.

## Kuidas käivitada

1. Eeldus: `sales` ja `products` on imporditud ([nädal 1](../week-1/)) ja puhastatud ([nädal 3](../week-3/), sales 10 118 rida).
2. Käivita [week4_myyk_aggregation.sql](individual/week4_myyk_aggregation.sql) päringud ükshaaval ülevalt alla.

## Järgmine samm

Nädal 5: visualiseerimise disain – selle nädala koondnumbrid on hea alus esimestele diagrammidele.
