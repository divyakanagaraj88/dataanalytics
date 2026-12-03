# Week 2 – Data Analysis with SQL and Python

A beginner-level data analysis project completed using a sample sales dataset containing **200 records** and **10 columns**.

## Project objective

Practise SQL queries and Python Pandas operations to explore and analyse sales data.

## Dataset

The dataset is stored in `data/sales_data.csv`.

Columns:
- `order_id` – order identifier
- `customer_name` – customer name
- `order_date` – order date
- `category` – product category
- `sub_category` – product subcategory
- `product_name` – product name
- `quantity` – quantity purchased
- `unit_price` – price per item
- `total_price` – total order value
- `region` – sales region

## Project structure

```text
Week-2-Data-Analysis/
├── data/
│   └── sales_data.csv
├── SQL/
│   └── sales_analysis.sql
├── Python/
│   └── sales_analysis.py
├── requirements.txt
└── README.md
```

## SQL tasks

The SQL script demonstrates:
1. SELECT – retrieve records
2. WHERE – filter orders
3. GROUP BY – aggregate sales by customer, category and region
4. ORDER BY – sort results
5. SUM, AVG and COUNT – calculate sales metrics
6. CASE – classify order values
7. Subquery – compare customer spending with average order value
8. INNER JOIN – combine sales with a region lookup table

### Run SQL

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Create a new SQLite database.
3. Import `data/sales_data.csv` as a table named `sales`.
4. Open `SQL/sales_analysis.sql` in the Execute SQL tab.
5. Run the queries. The JOIN exercise creates a small `regions` lookup table.

## Python tasks

The Python script covers the five practice questions:
1. Load a CSV file with Pandas and display basic information.
2. Check and handle missing values and duplicate rows.
3. Group data by category and calculate total revenue.
4. Sort records by multiple columns.
5. Create a correlation matrix for numerical columns.

### Run Python

```bash
pip install -r requirements.txt
python Python/sales_analysis.py
```

## Tools used

- SQL (SQLite)
- Python
- Pandas
- Microsoft Excel / CSV
- DB Browser for SQLite

## Note

This repository contains practice work based on the supplied Week 2 assessment instructions and sample dataset. Review query outputs and add your own observations before submitting.
