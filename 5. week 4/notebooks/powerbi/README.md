# Power BI Dashboard Instructions

After running the notebook, import `cleaned_data.csv` into Power BI Desktop.

Suggested report pages:
1. **Overview** – Total Sales, number of records/orders (only if those fields exist), average sales.
2. **Sales Trends** – Sales by date/month (only if a date column exists).
3. **Category / Region Analysis** – Sales by product/category/region (use fields that actually exist).
4. **Prediction** – Compare actual sales with predicted sales using `sales_predictions.csv`.

Suggested visuals:
- KPI cards for verified measures.
- Line chart for sales over time when a valid date field exists.
- Bar chart for sales by category or region when those fields exist.
- Scatter chart for actual vs predicted sales.
- Slicers for available date, category, and region fields.

Do not use every suggested visual if the dataset does not contain the required field. Save the finished Power BI report as `Week4_Sales_Dashboard.pbix` in this folder.
