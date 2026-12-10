# Nädal 5: Visualiseerimise disain (Power BI dashboard)

## Ülesanne

Investorid tulevad viie nädala pärast ja CEO Kristi Tamm tahab dashboard'i, mis näitab ettevõtte olukorda ühe pilguga. Kolm stakeholder'it vajavad aga erinevat vaadet samadele andmetele – Kristi kasvu, Anna turundust ja Liis laoseise.

Nädal koosnes kahest osast:
1. **Iseseisev töö** – diagrammitüübi valik, dashboard'i anatoomia, data-ink ratio (Tufte) ja Knaflic ptk 5; Power BI Desktopi seadistamine ja Supabase'iga ühendamine
2. **Grupitöö** – iga liige tegi dashboard'i ühele stakeholder'ile; minu roll oli **B: Marketing Dashboard (Anna Mets)** – küsimus *„Kas turundus töötab?“*

## Dashboard

![UrbanStyle turundusdashboard](individual/urbanstyle_week5_dashboard_vaiko.png)

## Kasutatud tööriistad

- **Power BI Desktop** (Track A) – ühendus Supabase PostgreSQL-iga (Session pooler, Import-režiim)
- PostgreSQL (Supabase) – päringud ja numbrite kontroll
- SQL: `GROUP BY`, `COUNT(DISTINCT)`, CTE, `MIN()`, `DATE_TRUNC`
- DAX: `DISTINCTCOUNTNOBLANK`

## Failid

| Fail | Sisu |
|------|------|
| [urbanstyle_week5_dashboard_vaiko.pbix](individual/urbanstyle_week5_dashboard_vaiko.pbix) | Power BI dashboard (2 diagrammi) |
| [urbanstyle_week5_dashboard_vaiko.png](individual/urbanstyle_week5_dashboard_vaiko.png) | Dashboard'i ekraanipilt |
| [week5_roll_b_turundus.sql](individual/week5_roll_b_turundus.sql) | Diagrammide SQL-päringud koos tulemuste ja soovitustega |

## Diagrammid ja äritõlgendus

### 1. „Pood toob 2/3 müügitulust“ – tulpdiagramm

| Kanal | Kliendid | Müügitulu | Osakaal |
|-------|----------|-----------|---------|
| pood | 2 277 | 1 898 205,02 € | 65,4 % |
| online | 1 704 | 1 002 107,02 € | 34,6 % |

**Äritõlgendus:** Anna, parim kanal on **pood**, mis tõi 2 277 klienti ja 1,90 M € tulu (65 %); online tõi 1 704 klienti ja 1,00 M € (35 %). Kuna ostjaid on kokku 2 551, ostavad paljud kliendid mõlemas kanalis – soovitus: käsitleda online'i ja poodi teineteist täiendavate kanalitena, mitte konkurentidena.

### 2. „~57 uut klienti kuus alates 2024“ – joondiagramm

Uus klient = kliendi esimese ostu kuu. 26 kuud (01.2023–02.2025), kokku 2 551 klienti.

**Äritõlgendus:** Alates 2024. aastast lisandub keskmiselt ~57 uut klienti kuus, kuid trend on langev: 2024. a I poolaastal ~67, II poolaastal ~51 ja 2025. a alguses ~42 kuus. Soovitus: uurida, miks uute klientide juurdevool aeglustub – kampaania- ja reklaamikulude andmed puuduvad, seega turunduse ROI-d praegu arvutada ei saa.

## Disainiotsused

- **Diagrammitüübid:** kanalite võrdlus = tulpdiagramm (kategooriad, sorteeritud suurimast väiksemani); uued kliendid ajas = joondiagramm (trend).
- **Pealkiri räägib loo:** pealkiri on järeldus („Pood toob 2/3 müügitulust“), mitte lihtsalt diagrammi nimi.
- **Brändivärv:** UrbanStyle teal `#009B8D` mõlemas diagrammis – sama värv kogu dashboard'il.
- **Data-ink ratio:** eemaldatud ruudustikujooned ja markerid; tulpadel andmesildid, joon sirgete lõikudega (mitte silutud, et ei tekiks olematuid väärtusi).
- **Annotatsioon (edasijõudnute tase):** joondiagrammil märge „2023 on üle hinnatud: andmed algavad 01.2023“ – selgitab, miks 2023. aasta numbrid on kõrged.

## Leitud lõksud

- **32 tulevikukuupäevaga müüki** (pärast 28.02.2025) – jäetud välja nii SQL-ist (`WHERE sale_date <= '2025-02-28'`) kui ka Power BI-st (Power Query filter), et SQL ja dashboard annaksid samad numbrid.
- **Power BI „Count (Distinct)“ loeb tühja väärtuse kliendiks:** külalisostud (customer_id puudub) andsid ühe lisakliendi (2 278 vs 2 277). Lahendus: DAX-mõõdik `DISTINCTCOUNTNOBLANK`.
- **Uute klientide arv 2023. aastal on üle hinnatud:** andmed algavad 01.2023, seega ka varasemad püsikliendid paistavad alguses „uutena“. Usaldusväärne pilt algab 2024. aastast.
- **Turunduse ROI-d ei saa arvutada:** andmetes pole kampaania- ega reklaamikulusid; `channel` veerus on ainult 2 väärtust (pood, online).

## Mida õppisin

- **Diagrammitüüp tuleb valida küsimuse järgi** – võrdlus = tulp, trend = joon.
- **Pealkiri on sõnum** – stakeholder loeb pealkirja enne diagrammi.
- **Kontrolli tööriista numbreid SQL-iga** – Power BI ja SQL loevad unikaalseid väärtusi tühjade puhul erinevalt.
- **Andmete algus mõjutab trendi** – „uus klient“ sõltub sellest, millal andmed algavad.

## Meeskonna töö

- [Meeskonna repo – nädal 5](https://github.com/vvaiko1/UrbanStyle-ladu/tree/main/week-5)

## AI kasutamine

Kasutasin AI-d Power BI seadistamisel (Supabase'i sertifikaadi viga, Session pooler ühendus), diagrammide vormindamisel ja oodatavate numbrite kontrollimiseks. Kõik päringud käivitasin ise Supabase SQL Editoris ja võrdlesin tulemusi Power BI numbritega.

## Kuidas käivitada

1. Eeldus: `sales` on puhastatud ([nädal 3](../week-3/) Samm 0 – 10 118 rida).
2. Käivita [week5_roll_b_turundus.sql](individual/week5_roll_b_turundus.sql) päringud Supabase SQL Editoris ükshaaval.
3. Ava [urbanstyle_week5_dashboard_vaiko.pbix](individual/urbanstyle_week5_dashboard_vaiko.pbix) Power BI Desktopis (Windows). Andmete värskendamiseks on vaja oma Supabase'i ühendust: Session pooler host, kasutaja `postgres.<projekti-id>` ja andmebaasi parool.

## Järgmine samm

Nädal 6: andmelugu – dashboard'i viimistlemine ja lugu, *miks* numbrid on sellised, mitte ainult *mis* need on.
