# Global Student Mobility & Economic Drivers (2010–2024)

An end-to-end data analytics case study analyzing global outbound tertiary student trends, economic income tiers, and West African student mobility patterns using **Excel Power Query, MySQL, and Power BI**.

---

## 🎯 Project Objective
As international student mobility surges across Sub-Saharan Africa, understanding **where students move** and **how national income levels influence outbound study rates** helps higher education institutions and policy advisors identify emerging talent markets.

## 🛠️ Tools & Tech Stack
* **Excel (Power Query):** Cleaned UNESCO UIS records and unpivoted wide-format World Bank GDP tables into relational long-format CSVs.
* **MySQL Workbench:** Built a staging-to-production schema, audited duplicates/NULLs via `ROW_NUMBER()` CTEs, calculated Year-over-Year (YoY) growth rates with `LAG()` window functions, categorized World Bank income tiers using `CASE WHEN`, and created a reusable view (`vw_mobility_master`).
* **Power BI Desktop:** Built a 2-page interactive executive dashboard with custom DAX measures (`Total Outbound Students`, `Prev Year Students`, `YoY Growth %`, and `Countries Tracked`).

---

## 📊 Key Analytical Findings
1. **Middle-Income Nations Drive Global Mobility:** Across 196 countries in 2024, **Upper-Middle Income** (~49,525 avg. students/country) and **Lower-Middle Income** (~47,133 avg. students/country) nations generate more than **double** the average outbound student volume of High-Income nations (~21,769).
2. **Sustained West African Growth:** Ghana (`GHA`) and regional peers (`NGA`, `KEN`, `ZAF`) show steady multi-year expansion in outbound tertiary enrollment, reflecting rising demand for international STEM and postgraduate education.
3. **Reporting Lag Awareness:** Auditing preliminary 2025 UNESCO/World Bank records revealed incomplete global reporting (only 2 overlapping countries), leading to anchoring cross-country rankings on **2024** as the latest complete benchmark year.

---

## 📸 Dashboard Previews

### Page 1: Global Overview & Income Tiers
![Global Overview Dashboard](dashboard_page1.png)

### Page 2: Ghana & Regional Peer Focus
![Ghana and Regional Focus](dashboard_page2.png)

---

## 📂 Repository Structure
* `mobility_analysis.sql` — Complete SQL data-cleaning checks, analytical queries (`LAG`, `JOIN`, `CTE`), and Power BI view definition.
* `student_mobility_dashboard.pbix` — Interactive Power BI Desktop report file.
* `dashboard_page1.png` & `dashboard_page2.png` — High-resolution dashboard visuals.

---

## 👤 Author
Mansur Mohammed — Data Analyst | BTech Computer Science | SQL • Power BI • Excel • Python  
www.linkedin.com/in/mansur-mohammed-a4442240bwww.linkedin.com/in/mansur-mohammed-a4442240b

