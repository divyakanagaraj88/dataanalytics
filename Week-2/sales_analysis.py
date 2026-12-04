"""
Week 2: Python for Data Analysis
Run from the project root folder:
    pip install -r requirements.txt
    python Python/sales_analysis.py
"""

from pathlib import Path
import pandas as pd

DATA_FILE = Path(__file__).resolve().parents[1] / "data" / "sales_data.csv"

# 1. Load a CSV file using Pandas and display basic information.
df = pd.read_csv(DATA_FILE)
print("\n--- First five rows ---")
print(df.head())
print("\n--- Dataset information ---")
df.info()
print("\n--- Descriptive statistics ---")
print(df.describe(include="all"))

# 2. Handle missing values and duplicates using Pandas.
print("\n--- Missing values before cleaning ---")
print(df.isnull().sum())
print("\nDuplicate rows:", df.duplicated().sum())

df = df.drop_duplicates().copy()
# Fill missing numeric values with the column median.
numeric_columns = df.select_dtypes(include="number").columns
for column in numeric_columns:
    df[column] = df[column].fillna(df[column].median())
# Fill missing text values with an explicit label.
text_columns = df.select_dtypes(include="object").columns
for column in text_columns:
    df[column] = df[column].fillna("Unknown")

print("\n--- Missing values after cleaning ---")
print(df.isnull().sum())

# 3. Group data by category and find total revenue.
print("\n--- Revenue by category ---")
category_revenue = (
    df.groupby("category", dropna=False)["total_price"]
      .sum()
      .sort_values(ascending=False)
)
print(category_revenue)

# 4. Sort data by multiple columns.
print("\n--- Sorted by region, then total price (descending) ---")
sorted_data = df.sort_values(
    by=["region", "total_price"],
    ascending=[True, False]
)
print(sorted_data.head(20))

# 5. Create a correlation matrix for numerical columns.
print("\n--- Correlation matrix ---")
correlation_matrix = df.select_dtypes(include="number").corr()
print(correlation_matrix)
