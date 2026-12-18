# Nädal 6: Andmelugu – Pärnu kaupluse dashboard (Power BI)

## Ülesanne

Anna Mets: *„Iga kaupluse juhataja tahab OMAENDA dashboard'i. Aga juhatusel peab olema koondvaade. Ja see peab LUGU JUTUSTAMA!“*

Nädal 5 dashboard oli prototüüp. Nädal 6 eesmärk oli viia see investoritele valmis tasemele: lisada juhtide kokkuvõte, annotatsioonid, viitejoon ja andmelugu. Meeskond jagas töö asukohtade kaupa; minu roll oli **C: Pärnu kaupluse dashboard + narratiiv**.

## Dashboard

![Pärnu kaupluse dashboard](individual/week6_parnu_dashboard_screenshot.png)

**Avaldatud versioon:** [lisa Power BI Service link või PDF]

## Juhtide kokkuvõte

- ✅ **Käive 288 455 €** (10% UrbanStyle'i müügist), **1 056** tellimust, keskmine tellimus **273 €**
- ⚠️ **Aeglaseim kasv:** +4,3% (2024 vs 2023) – Tallinn +10,7%, Tartu +13,4%, e-pood +37,9%
- ✅ **Suvi on tugevaim:** augusti tipp 17,1K € (+54% üle keskmise), kuid suvi annab vaid ~30% aastakäibest
- ⚠️ **Talv on nõrgim** (jaanuar −49%) ja **41% ostjatest** ei kuulu lojaalsusprogrammi
- 🎯 **Soovitus:** talvekampaania jaanuar–veebruar + lojaalsusprogrammiga liitumine kassas

## Andmelugu

Pärnu on UrbanStyle'i väikseim kauplus ja kasvab kõigist asukohtadest kõige aeglasemalt. Suvi on tugevaim aeg, kuid hooajalisus on mõõdukam kui oodatud – tegelik probleem on talv ja see, et 41% ostjatest ei kuulu lojaalsusprogrammi. Soovitame talvekampaaniat ja lojaalsusprogrammiga liitumist kassas, et suvised kliendid tuleksid tagasi ka talvel.

Täielik andmelugu: [week6_parnu_narrative.md](individual/week6_parnu_narrative.md)

## Failid

| Fail | Sisu |
|------|------|
| [urbanstyle_week6_parnu_vaiko.pbix](individual/urbanstyle_week6_parnu_vaiko.pbix) | Power BI dashboard (W5 fail, lisatud Pärnu leht) |
| [week6_parnu_dashboard_screenshot.png](individual/week6_parnu_dashboard_screenshot.png) | Dashboard'i ekraanipilt |
| [week6_executive_summary.md](individual/week6_executive_summary.md) | Juhtide kokkuvõte + dashboard'i numbrid |
| [week6_parnu_narrative.md](individual/week6_parnu_narrative.md) | Andmelugu ja loo kaar |

## Dashboard'i elemendid

| Element | Mida näitab |
|---------|-------------|
| KPI kaardid | Käive, tellimused, keskmine tellimus |
| Joondiagramm „Pärnu tipp on augustis, madalseis jaanuaris“ | Kuukäive 01.2023–02.2025 + viitejoon (keskmine kuukäive 11,1K €) + 2 annotatsiooni (tipp ja madalseis) |
| Tulpdiagramm „Pärnu TOP 5: jalanõud ja meeste särgid“ | 5 suurima käibega toodet |
| Sõõrikdiagramm „Pärnu: 41% ostjatest pole lojaalsusprogrammis“ | Ostjad lojaalsustaseme järgi (746 ostjat) |
| Juhtide kokkuvõte | 4 järeldust + soovitus dashboard'i ülaosas |

## Disainiotsused

- **Pealkiri on järeldus**, mitte teema („Pärnu tipp on augustis…“, mitte „Müük kuude lõikes“).
- **Teljed algavad nullist** – eelmise nädala tagasiside; muidu näeksid kõikumised suuremad välja, kui need on.
- **Juhtide kokkuvõte üleval** – esimene asi, mida vaataja näeb.
- **Värvidel on tähendus:** brändivärv teal `#009B8D` andmetele; lojaalsustasemed oma loomulikes värvides (kuld, hõbe, pronks).
- **Numbrid loetavaks:** DAX-mõõdikutega `FORMAT()` – kaartidel „288 455 €“ ja „1 056“, mitte „288.46K“ ja „1.056K“.
- **Lehe filter** `store_location = Pärnu` (mitte kogu faili filter), et W5 leht jääks muutmata.

## Leitud lõksud

- **Rollikaardi näitenumbrid ei vasta andmetele:** kaart pakkus, et suvi annab 60% aastakäibest ja juuli–august on +80% üle keskmise. Andmetes annab suvi ~30% ning august 2024 on +54% üle keskmise.
- **Tartu ei ole languses:** materjal kirjeldab Tartut −5% langusena, andmetes kasvas Tartu 2024. aastal 13,4%. Kõige aeglasem on Pärnu (+4,3%).
- **Filter vales kohas:** „Filters on all pages“ filtreeris ka W5 lehe Pärnule – õige koht on „Filters on this page“.
- **Väli visuaali sees vs filtris:** `store_location` kaardi sees jagas numbri asukohtade kaupa; filtrina ainult piirab ridu.

## Mida õppisin

- **Number + tähendus + tegevus** – juhtide kokkuvõte erineb tavalisest kokkuvõttest selle poolest, et ütleb, mida teha.
- **Kontrolli materjali näiteid andmetega** – „Ja mis siis?“ test töötab ainult päris numbritega.
- **Andmelugu on tasakaal** – näitasin nii tugevust (suvi) kui ka riski (talv, aeglane kasv).

## Meeskonna töö

Meie meeskond UrbanStyle-ladu analüüsis UrbanStyle'i 4 asukohta. Minu panus: Pärnu kaupluse dashboard + narratiiv.

- [Meeskonna repo – nädal 6](https://github.com/vvaiko1/UrbanStyle-ladu/tree/main/week-6)

## AI kasutamine

Kasutasin Claude'i Power BI seadistuste leidmiseks (lehe filter, Count, viitejoone silt, DAX `FORMAT()` mõõdikud) ja oodatavate numbrite kontrollimiseks CSV andmetest. Annotatsioonide ja juhtide kokkuvõtte sõnastuse kontrollisin ise dashboard'i numbritega.

## Kuidas käivitada

1. Eeldus: `sales` on puhastatud ([nädal 3](../week-3/) Samm 0 – 10 118 rida); dashboard'il kuupäevad kuni 28.02.2025.
2. Ava [urbanstyle_week6_parnu_vaiko.pbix](individual/urbanstyle_week6_parnu_vaiko.pbix) Power BI Desktopis (Windows) ja vali leht **Pärnu**.
3. Andmete värskendamiseks on vaja oma Supabase'i ühendust: Session pooler host, kasutaja `postgres.<projekti-id>` ja andmebaasi parool.

## Järgmine samm

Nädal 7: Python ja pandas – RFM analüüs, kes on UrbanStyle'i väärtuslikumad kliendid.
