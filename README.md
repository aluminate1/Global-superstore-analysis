<img width="1834" height="743" alt="image" src="https://github.com/user-attachments/assets/7cf5e627-5a67-4a6f-80e6-b53f6fc9021b" /># Global Superstore: Sales Performance & Margin Leakage Analysis (2011–2014)

## Project Overview
An interactive business intelligence dashboard built in **Tableau Public** analyzing four years of retail transaction data (2011–2014) across global markets. The primary goal of this project is to evaluate overall revenue growth, track regional sales performance, and identify product sub-categories driving margin erosion.

🔗 **[View Interactive Dashboard on Tableau Public](https://public.tableau.com/shared/KFDTW6MTW?:display_count=n&:origin=viz_share_link)**

![Global Superstore Dashboard](Dashboard.png)

---

## Key Business Metrics (2011–2014)
* **Total Sales:** $12.64M
* **Total Profit:** $1.47M
* **Average Discount:** 14.29%

---

## Key Insights & Findings
* **Strong Top-Line Growth, Lagging Profitability:** Annual sales nearly doubled between 2011 ($2.26M) and 2014 ($4.30M), whereas net profit grew at a slower pace ($249K to $504K), pointing to underlying margin pressure.
* **Margin Leakage in Furniture (Tables):** While sub-categories like *Copiers* and *Phones* generate the highest profit, *Tables* is the only sub-category operating at a net loss. This is directly linked to aggressive discounting, with *Tables* averaging a **~29% discount rate** — more than double the company-wide average.
* **Geographic Revenue Concentration:** Revenue is heavily concentrated in major markets led by the **United States**, followed by **China**, **Australia**, **India**, and Western Europe.

## Exploratory Data Analysis (EDA) & Visual Insights

Exploratory analysis was conducted in Python (`Pandas`, `Matplotlib`, `Seaborn`) on **51,290 order line records** from the Global Superstore dataset to identify revenue drivers, seasonal patterns, and profitability risks.

### 1. Total Sales by Category
![Total Sales by Category](charts/01_sales_by_category.png)
* **Key takeaway:** **Technology** generates the highest cumulative revenue, followed closely by **Furniture** and **Office Supplies**, establishing the primary top-line growth drivers across the catalog.

### 2. Monthly Sales Trend
![Monthly Sales Trend](charts/02_monthly_sales_trend.png)
* **Key takeaway:** Monthly revenue shows clear **upward year-over-year momentum** with recurring **Q4 seasonal peaks** (November–December) and noticeable post-holiday slowdowns in Q1.

### 3. Discount Distribution
![Distribution of Discounts](charts/03_discount_distribution.png)
* **Key takeaway:** Most order lines are processed with **no discount (`0%`) or low promotional discounts (`10%–20%`)**, while steep discounts (`>40%`) represent a smaller but high-risk tail of transactions.

### 4. Profit vs. Discount by Category
![Profit vs. Discount by Category](charts/04_profit_vs_discount.png)
* **Key takeaway:** There is a strong **negative relationship between discount depth and profitability** — once discounts exceed ~`20%–30%`, transactions across all categories (especially **Furniture** and **Technology**) frequently drop below the break-even line (`Profit < 0`).

---

## Recommendations
1. **Cap Discounts on Tables:** Introduce a strict approval threshold or cap maximum discounts on *Tables* below 15–20% to eliminate negative-margin orders.
2. **Bundle High-Margin Items:** Pair furniture orders with profitable *Technology* or *Office Supplies* items (*Phones*, *Copiers*, *Accessories*) to protect overall order profitability.

---
## Repository Structure
* `Dashboard.png` — Final Tableau Public dashboard preview
* `Script_Global_Superstore.sql` — SQL queries for data exploration, profitability, and discount checks
* `Global_Superstore_Analysis.xlsx` — Excel workbook used for data inspection and preparation
* `charts/` – Exploratory Data Analysis visualizations generated with Python (Matplotlib & Seaborn)
* `superstore_charts.py` – Python script for data exploration and chart generation

## Tools & Skills Demonstrated
* **Python (Pandas, Matplotlib, Seaborn):** Data cleaning, exploratory data analysis (EDA), and statistical visualizations
* **SQL (PostgreSQL / SQLite / DBeaver):** Data quality checks (`NULL` detection), filtering, grouping, and metric aggregation
* **Data Visualization & BI (Tableau Public):** Dual-axis charts, KPI cards, geographic mapping, interactive cross-filtering, dynamic category/sub-category filters
* **Excel:** Structured summary tables, margin and discount calculations, data validation
* **Analytical Skills:** Exploratory Data Analysis (EDA), profitability vs. discount correlation analysis, executive dashboard layout design
