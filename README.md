# Andmeanalüütiku Portfoolio – Vaiko Vainola

## Minust

Olen viimased 10–15 aastat töötanud esports traderina. See töö tähendas igapäevast numbrite, tõenäosuste ja turu liikumiste analüüsimist ning kiirete, andmetel põhinevate otsuste tegemist. Nüüd otsin uusi väljakutseid ja soovin oma analüütilist mõtteviisi rakendada laiemalt – andmeanalüütikuna.

Minu kogemus traderina annab mulle tugeva numbritaju, harjumuse riske hinnata ja oskuse eristada päris signaali mürast.

## Portfooliost

See portfoolio sisaldab projekte, mille tegin **DACA (Data Analytics Career Accelerator)** 11-nädalase programmi käigus.

Kõik analüüsid põhinevad **UrbanStyle.ltd** andmetel. See on simuleeritud Eesti moeettevõte, millel on kolm füüsilist poodi (Tallinn, Tartu, Pärnu) ja e-pood. Ettevõtte andmed on tahtlikult "kaoses": duplikaadid, puuduvad väärtused (NULL) ja ebakonsistentsed hinnad. Minu ülesanne on andmed korda teha ja analüüsida neid nii, et juhtkond saaks teha andmepõhiseid otsuseid ning valmistuda investorite kohtumiseks.

## Mida soovin õppida

- **SQL (PostgreSQL)** – andmete pärimine, puhastamine ja koondamine
- **[Power BI / Python + Plotly]** – andmete visualiseerimine ja dashboardid
- **Andmete puhastamine** – duplikaatide ja NULL väärtuste käsitlemine
- **Tulemuste esitamine** – selgete järelduste ja soovituste esitamine ka mittetehnilistele inimestele

## Tööriistad

PostgreSQL (Supabase) · SQL · [Power BI / Python, pandas, Plotly] · GitHub · VS Code · NotebookLM

## Projektid

| Nädal | Projekt | Oskused |
|-------|---------|---------|
| 0 | Sissejuhatus ja töökeskkond | GitHub, Supabase, esimene SQL päring |
| 1 | [UrbanStyle andmete uurimine (sales, products)](week-1/) | SELECT, WHERE, ORDER BY, COUNT, DISTINCT, GROUP BY |
| 2 | [UrbanStyle andmete puhastamine (customers)](week-2/) | GROUP BY + HAVING, IS NULL, COALESCE, TRIM, INITCAP, UPDATE test koopial |
| 3 | [UrbanStyle tabelite ühendamine (products, inventory)](week-3/) | INNER JOIN, LEFT JOIN + IS NULL, 3 tabeli JOIN |
| 4 | [UrbanStyle müügi koondandmed (sales, products)](week-4/) | GROUP BY, HAVING, CTE, LAG() window function |
| 5 | [UrbanStyle turundusdashboard (Power BI)](week-5/) | Power BI Desktop, Supabase ühendus, tulp- ja joondiagramm, DAX DISTINCTCOUNTNOBLANK |
| 6 | [Pärnu kaupluse dashboard + andmelugu (Power BI)](week-6/) | Juhtide kokkuvõte, annotatsioonid, viitejoon, DAX FORMAT(), andmelugu |
| 7 | *tulekul* | Python ja pandas |
| 8 | *tulekul* | Python ja API-d |
| 9 | *tulekul* | Karjääriks valmistumine |
| 10 | *tulekul* | Lõpuprojekt ja esitlus |

## Nädal 0: Mida tegin

- Lõin GitHub konto ja selle portfoolio repositooriumi
- Seadistasin Supabase projekti (PostgreSQL andmebaas)
- Käivitasin oma esimese SQL päringu:

```sql
SELECT 'Tere, UrbanStyle!' AS tervitus, NOW() AS aeg;
```

- Seadistasin NotebookLM õppekaaslase DACA RAG failidega
- Valisin visualiseerimise raja: **[Track A – Power BI / Track B – Python + Plotly + Streamlit]**

## Kontakt

vvaiko@gmail.com
