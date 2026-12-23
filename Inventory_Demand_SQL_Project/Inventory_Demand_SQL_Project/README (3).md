# Inventory & Demand Queries --- Food & Beverage

## Project Overview

This project analyses sales, product demand, and inventory data for a
cloud-kitchen network with 12 outlets. SQL is used to identify
high-revenue products, slow-moving products, stock-out patterns, monthly
demand trends, and customer retention behaviour.

> **Dataset note:** The datasets are synthetic records created for
> learning and demonstration. They are not real customer or business
> records.

## Objectives

-   Classify products using revenue contribution (ABC analysis).
-   Identify slow-moving products.
-   Analyse stock-out frequency by product and outlet.
-   Study monthly and category-wise sales demand.
-   Perform customer cohort analysis to understand retention.
-   Review outlet performance, top-selling products, and monthly
    revenue.

## Tools

-   SQLite
-   DB Browser for SQLite
-   SQL (JOINs, CTEs, aggregate functions, date functions, and window
    functions)
-   Microsoft Excel
-   Microsoft Word

## Repository Structure

``` text
Inventory_Demand_SQL_Project/
├── Dataset/
│   ├── outlets.csv
│   ├── categories.csv
│   ├── products.csv
│   ├── customers.csv
│   ├── sales_orders.csv
│   ├── order_items.csv
│   └── inventory_daily.csv
├── SQL_Scripts/
│   ├── 01_create_tables.sql
│   ├── 02_data_validation.sql
│   ├── 03_abc_classification.sql
│   ├── 04_slow_movers.sql
│   ├── 05_stockout_analysis.sql
│   ├── 06_demand_trends.sql
│   ├── 07_cohort_analysis.sql
│   └── 08_additional_analysis.sql
├── Results/
├── cloud_kitchen.db
├── schema_diagram.png
├── Final_Project_Report.docx
└── README.md
```

## Dataset Description

  CSV file                Description
  ----------------------- -----------------------------------------------
  `outlets.csv`           Details of 12 kitchen outlets
  `categories.csv`        Product category information
  `products.csv`          Product details and category references
  `customers.csv`         Customer records
  `sales_orders.csv`      Customer orders, dates, and outlet references
  `order_items.csv`       Products and quantities included in orders
  `inventory_daily.csv`   Daily product stock information at outlets

The prepared dataset contains 12 outlets, 8 categories, 46 products,
2,000 customers, 10,000 sales orders, 15,072 order-item records, and
49,680 daily inventory records.

## Database Design

The SQLite database contains seven tables: `outlets`, `categories`,
`products`, `customers`, `sales_orders`, `order_items`, and
`inventory_daily`. Primary keys identify records and foreign keys
connect related records. See `schema_diagram.png` for the relationships.

## SQL Analysis

### Database creation and validation

`01_create_tables.sql` creates the tables and relationships.
`02_data_validation.sql` checks table counts, duplicate order IDs,
invalid quantities, and product references.

### ABC classification

`03_abc_classification.sql` calculates product revenue and cumulative
revenue contribution, then assigns A, B, or C classes.

### Slow-moving products

`04_slow_movers.sql` analyses product sales quantities over a recent
period ending on the latest sales date in the dataset.

### Stock-out analysis

`05_stockout_analysis.sql` identifies inventory records with zero
closing stock and summarises stock-out frequency by product and outlet.

### Demand trend analysis

`06_demand_trends.sql` groups sales by month and product category and
calculates units sold and revenue.

### Customer cohort analysis

`07_cohort_analysis.sql` groups customers by the month of their first
order, tracks their activity in later months, and calculates retention
percentages.

### Additional analysis

`08_additional_analysis.sql` includes outlet performance, reorder-level
checks, top-selling products, and monthly revenue.

## How to Run


### Use the prepared database

1.  Open DB Browser for SQLite.
2.  Choose **Open Database** and select `cloud_kitchen.db`.
3.  Use **Database Structure** to view tables and **Browse Data** to
    inspect records.
4.  Open **Execute SQL** to run the SQL scripts.

### Create a fresh database instead

1.  Create a new SQLite database.
2.  Run `01_create_tables.sql`.
3.  Import the seven CSV files into their corresponding tables.
4.  Check the imported column names and data types.
5.  Run `02_data_validation.sql`.
6.  Execute the analysis scripts in the order below.

### Recommended execution order

``` text
01_create_tables.sql       
02_data_validation.sql
03_abc_classification.sql
04_slow_movers.sql
05_stockout_analysis.sql
06_demand_trends.sql
07_cohort_analysis.sql
08_additional_analysis.sql
```

Open each file in the **Execute SQL** tab. If a file contains multiple
independent SELECT statements, execute and review each query separately.
Export results to the `Results/` folder.

## Results

The `Results/` folder contains CSV outputs for ABC classification, slow
movers, stock-outs, demand trends, cohort retention, outlet performance,
top products, and monthly revenue.

The slow-mover query may return no rows if no products meet its
low-sales condition for the selected period. An empty result is not
automatically an SQL error; interpret it using the query condition and
data.

## Business Value

The analysis can help a cloud-kitchen business focus on high-revenue
products, review low-selling items, identify recurring stock shortages,
plan purchases using demand trends, understand customer retention, and
compare outlet performance. Recommendations should be based on actual
query outputs.

## Limitations

-   The datasets are synthetic and intended for educational
    demonstration.
-   Findings are limited to the date range and fields in the supplied
    data.
-   Cohort activity shows observed ordering patterns; it does not
    explain why customers return or stop ordering.
-   Results may change if the data or SQL conditions are modified.

## Deliverables

-   Seven CSV datasets
-   SQLite database
-   Eight SQL scripts
-   Exported analysis results
-   Database schema diagram
-   Final project report

## Author

**Name:** Patel Rushikumar
**Project:** Inventory & Demand Queries --- Food & Beverage\
**Stage:** Stage 2 : Inventory & Demand Queries — Food & Beverage

------------------------------------------------------------------------


