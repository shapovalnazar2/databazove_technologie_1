# AmazonBooks ELT – dbt + PostgreSQL

## Obsah projektu
- `data/`: 5 dodaných CSV súborov.
- `sql/bronze/01_bronze_load.sql`: vytvorenie Bronze schémy/tabuliek a import cez psql `\copy`.
- `models/staging/`: Silver dbt modely používajúce `source()`.
- `models/marts/`: Gold dimenzie a faktová tabuľka používajúce `ref()`.
- `macros/generate_schema_name.sql`: zabezpečí presné názvy schém `silver` a `gold`.
- `models/sources.yml`: deklarácia Bronze zdrojov.
- `profiles.yml.example`: vzor konfigurácie pripojenia dbt-postgres.
- `docs/amazonbooks_star_erd.png`: ERD výslednej hviezdicovej schémy.
- `docs/dashboard.html` + tri PNG: dashboard s tromi vizualizáciami.
- `analysis/dashboard_queries.sql`: SQL dotazy pre dashboard.

## Model a granularita
Použitý je STAR model:
- `dim_user`: používateľ, veková skupina, pohlavie, povolanie a vzdelanie.
- `dim_book`: ISBN, názov, autor, rok vydania a vydavateľ.
- `dim_date`: dátum hodnotenia.
- `fact_ratings`: jeden riadok predstavuje jeden záznam hodnotenia zo zdrojového `ratings.csv`.

`rating_id` je vytvorené ako identity stĺpec v Bronze, pretože CSV neobsahuje `ratingId`, hoci je uvedený v ERD. ISBN je `VARCHAR(30)`, keďže niektoré hodnoty obsahujú písmená. Rok vydania je v Bronze zachovaný ako text a v Silver bezpečne pretypovaný na celé číslo; hodnoty mimo rozsahu 1000–2100 a hodnota 0 sa zmenia na NULL. V books.csv sa nachádza jedno duplicitné ISBN; Bronze preto povoľuje duplicitné riadky a Silver ich deduplikuje.

## SCD
V dodanom datasete je iba jeden aktuálny záznam na používateľa a nie sú k dispozícii historické snapshoty používateľských atribútov. Preto nie je možné korektne rekonštruovať SCD Type 2 históriu. Projekt používa Type 1 (aktuálny stav) pre dim_user. Ak by boli dodané pravidelné historické exporty, dim_user by sa dala rozšíriť na SCD2.

## Spustenie

### 1. Požiadavky
PostgreSQL, Python nie je potrebný pre spustenie dbt modelov; pre dbt treba nainštalovať:
`pip install dbt-postgres`

### 2. Bronze import
Z koreňového priečinka projektu:
```bash
createdb amazonbooks
psql -d amazonbooks -f sql/bronze/01_bronze_load.sql
```
Skript používa psql `\copy`, preto ho spúšťajte cez `psql`, nie cez pgAdmin Query Tool. CSV import je nastavený na `LATIN1` kvôli znakom v dodaných súboroch. Ak sú súbory na inom mieste, upravte cesty `data/...`.

### 3. dbt profil
Skopírujte `profiles.yml.example` do `~/.dbt/profiles.yml` (Windows: `%USERPROFILE%\.dbt\profiles.yml`) a doplňte PostgreSQL prihlasovacie údaje. Názov profilu musí byť `amazonbooks`.

### 4. Spustenie dbt
```bash
dbt debug
dbt run
dbt test
```
Staging pohľady sa vytvoria v schéme `silver` a Gold tabuľky v schéme `gold`; makro `generate_schema_name` nastaví tieto názvy presne.

### 5. Dashboard
Otvorte `docs/dashboard.html` v prehliadači. Grafy sú vygenerované z dodaných CSV. SQL ekvivalenty dotazov nad Gold modelmi sú v `analysis/dashboard_queries.sql`.

## Poznámky
- CSV súbory obsahujú stĺpce podľa dodaných hlavičiek.
- V ERD obrázku je v ratings uvedené ratingId, ale dodaný CSV súbor má iba `ISBN,UserID,rating,datetime`. Preto sa technický identifikátor `rating_id` generuje pri importe.
- V schéme Gold sú použité prirodzené kľúče používateľa a ISBN knihy ako dimenzionálne kľúče; je to jednoduché a stabilné pre poskytnutý dataset.
