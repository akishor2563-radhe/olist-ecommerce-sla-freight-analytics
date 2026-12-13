# Olist E-Commerce: SLA, Freight and Revenue Analysis

An end-to-end **Data Analytics** case study built with **Python (Google Colab)**, **Microsoft SQL Server**, and **Power BI** to examine how delivery SLA breaches affect customer ratings, which product categories carry the heaviest freight burden, how payment methods contribute to order value, and how revenue distributes across months[cite: 14, 15, 17, 18].

---

## Dashboard Overview

![Olist E-Commerce SLA, Freight and Revenue Analysis](Screenshot%202026-12-13%20134809.png)[cite: 14, 18]

---

## Executive KPIs

| Metric | Value | Business Context |
|--------|-------|------------------|
| **Processed Records** | `99,224` rows | Cleaned and validated records across staging and review workflows[cite: 17, 18] |
| **Total Revenue** | `16.01M BRL` | Gross order/payment value across analyzed transactions[cite: 14, 17] |
| **Late Delivery Rate** | `8.11%` | Share of orders missing expected delivery SLA[cite: 14, 17] |
| **Average Freight Share** | `14.21%` | Freight cost relative to order value across categories[cite: 14, 17] |
| **Average Rating** | `4.0` | Overall customer review score (`4` on-time vs. `3` on late SLA breach)[cite: 14, 17] |

---

## Key Business Questions & Insights

1. **Does late delivery hurt customer ratings?**
   - **Yes.** Late deliveries (SLA breach) drop average customer ratings compared to on-time orders (`4` on-time vs. `3` late), making delivery timeliness a direct lever for customer satisfaction[cite: 14, 17].
2. **Which product categories carry the heaviest freight burden?**
   - **High-freight categories squeeze order value.** Categories such as *Home Comfort 2* (`35.05%`) and *Flowers* (`30.58%`) carry heavy freight ratios and benefit from shipping optimization[cite: 14, 17].
3. **How do customers pay across orders?**
   - **Credit card leads**, accounting for `78.34%` (`12.54M BRL`) of payment value, followed by *boleto* (`17.92%` / `2.87M BRL`), *voucher* (`2.37%` / `0.38M BRL`), and *debit card and other* (`1.37%` / `0.22M BRL`)[cite: 14, 17].
4. **Which months brought in the most revenue?**
   - **Peak months drive top revenue**, reaching around `~1.2M BRL` in the highest-performing month while lower-ranked months taper toward near-zero[cite: 14, 17].

---

## End-to-End Workflow & Tech Stack

- **Data Cleaning & Preparation (`01_olist_data_cleaning_sla.ipynb` — Google Colab / Python):** Inspected raw Olist tables, cleaned formatting and data types, and prepared clean staging inputs[cite: 15, 17, 18].
- **Data Staging & Queries (`SQLQuery1.sql` – `SQLQuery4.sql` — SQL Server):** Created staging structures (including `stg.reviews`), loaded data via `BULK INSERT`, and ran validation/analytical queries[cite: 17, 18].
- **Modeling, DAX & Visualization (`Data Analytics portfolio 13th DEC.pbix` — Power BI):** Built KPI cards, DAX measures, conditional formatting, and a Question-and-Answer story layout using a Dark Navy (`#0B132B`) canvas with Cyan (`#00E5FF`) and Coral Red (`#FF4D6D`) accents[cite: 14, 17, 18].

---

## Repository Files

- `01_olist_data_cleaning_sla.ipynb` — Google Colab data cleaning notebook
- `SQLQuery1.sql`, `SQLQuery2.sql`, `SQLQuery3.sql`, `SQLQuery4.sql` — SQL Server staging, `BULK INSERT`, and analysis scripts[cite: 17, 18]
- `Data Analytics portfolio 13th DEC.pbix` — Power BI report file
- `Screenshot 2026-12-13 134809.png` — Final story layout visual
- `Olist Dashboard Firit image.png` — Power BI working/build view[cite: 18]

> *Note:* Large raw/cleaned CSV exports (>25 MB) are excluded from direct repository commits to stay within GitHub upload limits; full cleaning and staging logic is included in the notebook and SQL scripts[cite: 17, 18].

---

## Author & Portfolio

**A Kishor** — Aspiring Data Analyst building end-to-end projects in Excel, SQL, Power BI, and Python[cite: 18].  
- Portfolio: [akishor2563-radhe.github.io](https://akishor2563-radhe.github.io/)[cite: 16]
