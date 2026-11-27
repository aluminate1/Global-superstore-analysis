# Global Superstore: Sales Performance & Margin Leakage Analysis (2011–2014)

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

---

## Recommendations
1. **Cap Discounts on Tables:** Introduce a strict approval threshold or cap maximum discounts on *Tables* below 15–20% to eliminate negative-margin orders.
2. **Bundle High-Margin Items:** Pair furniture orders with profitable *Technology* or *Office Supplies* items (*Phones*, *Copiers*, *Accessories*) to protect overall order profitability.

---
## Repository Structure
* `Dashboard.png` — Final Tableau Public dashboard preview
* `Script_Global_Superstore.sql` — SQL queries for data exploration, profitability, and discount checks
* `Global_Superstore_Analysis.xlsx` — Excel workbook used for data inspection and preparation

## Tools & Skills Demonstrated
* **Data Visualization & BI:** Tableau Public (Dual-axis charts, KPI cards, geographic mapping, interactive cross-filtering, dynamic category/sub-category filters)
* **SQL & Excel:** Data querying, metric verification, discount/margin checks, and data preparation
* **Analytical Skills:** Exploratory Data Analysis (EDA), profitability & discount correlation analysis, executive dashboard layout design

## Tools & Skills Demonstrated
* **SQL (SQLite / DBeaver):** Data quality checks (`NULL` detection), filtering, grouping, and metric aggregation
* **Excel:** Structured summary tables, margin and discount calculations, data validation
* **Data Visualization & BI (Tableau Public):** Dual-axis charts, KPI cards, geographic mapping, interactive cross-filtering, dynamic category and sub-category filters
* **Analytical Skills:** Exploratory Data Analysis (EDA), profitability vs. discount correlation analysis, executive dashboard layout design
