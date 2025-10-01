# NYC Restaurants SQL Project 🍕🍣🥩

This project is about exploring a (synthetic) dataset of NYC restaurants using SQL.
The dataset was inspired by a Codecademy exercise, but recreated as a **mock dataset** so I can safely share it.
Goal: practice querying, ranking, filtering, and just having some fun with SQL.

---

## 🗂 Project Structure

sql-nyc-restaurants/
│
├── data/
│ ├── nyc_rest.db #Created SQLite database
│
├── queries/
│ ├── exploration.sql # exploratory queries
│ ├── top_3_per_price.sql # top 3 per price tier
│ └── best_asian_cuisine_neigh.sql # best per Asian cuisine
│
├── notebooks/
│ ├── analysis.ipynb # main SQL exploration + results
│ └── nyc_rest_data_creation.ipynb # dataset creation
│
└── README.md

---

## 📊 Dataset
- Table: `nyc_rest`
- Columns:
  - `name` – restaurant name
  - `neighborhood` – NYC neighborhood (Brooklyn, Midtown, etc.)
  - `cuisine` – type of cuisine
  - `review` – review score (2.0–5.0)
  - `price` – price tier (`$`, `$$`, `$$$`, `$$$$`)
  - `health` – health grade (`A`, `B`, `C`, or NULL)

⚠️ Note: Data is **synthetic** (randomized from scratch). Don’t use it for Yelp reviews, or to decide where to eat 😉.

---

## 🔍 Queries
Some examples from `/queries/`:

- **exploration.sql**
  - distinct neighborhoods & cuisines
  - filtering by cuisine, rating, price
  - top 10 restaurants by review
  - custom rating labels with `CASE`

- **top_3_per_price.sql**
  - best 3 restaurants per price tier (`$`, `$$`, `$$$`, `$$$$`)

- **best_asian_cuisine_neigh.sql**
  - top restaurant for each Asian cuisine (Chinese, Korean, Japanese, Indian)

---

## ⚙️ How to Run
### Option 1 – In VS Code
1. Install the SQLTools + SQLite driver extension.
2. Connect to `data/nyc_rest.db`.
3. Open any `.sql` file from `queries/`.
4. Run the query.

### Option 2 – In Jupyter Notebook
Use `analysis.ipynb` to see queries + results inline.

### Option 3 – CLI (hardcore mode)
```bash
sqlite3 data/nyc_rest.db
.read queries/exploration.sql
