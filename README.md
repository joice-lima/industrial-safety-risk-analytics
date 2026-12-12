# Industrial Safety & Operational Risk Analytics (PostgreSQL + Power BI)

## 📌 Project Overview
An end-to-end Business Intelligence and relational database engineering project analyzing **425 workplace safety incidents**, **38 severe events**, **2,895 absence days**, and **~$3M+ in financial impact** across global industrial sectors.

Leveraging **PostgreSQL (DBeaver)** for SQL data cleaning, enrichment, and business queries alongside **Microsoft Power BI** for Star Schema dimensional modeling and executive visualization, this solution transforms raw EHS (Environment, Health & Safety) incident logs into actionable financial and operational risk insights.

---

## 🗄️ 1. Raw Data Sources & Input Structure
The project originated from operational EHS tracking records covering workplace incidents, severity classifications, lost workdays, financial costs, country locations, and industry sectors:

* **Incident & Financial Records:** Event dates, incident severity tiers, absence days (`2,895` total), and direct/indirect financial losses (`USD`).
* **Geographic & Sector Dimensions:** Country-level operations and industrial sector classifications used to benchmark critical risk exposure.
* **Proactive Safety & Near-Miss Logs:** Preventive interventions and near-miss indicators used to evaluate leading safety performance.

### Raw Input Dataset (`Safety_raw.png`)
![Raw Industrial Safety Dataset](Safety_raw.png)

---

## 🏗️ 2. SQL Data Engineering & Star Schema Modeling (`PostgreSQL` + `Power BI`)
Raw operational tables were cleaned, enriched, and queried in **PostgreSQL** before connecting to **Microsoft Power BI** via a Star Schema architecture:

1. **Data Cleaning & Enrichment (`01_cleaning_and_enrichment.sql`):** Standardized date fields, handled missing values, validated numeric cost/absence fields, and enriched incident records with derived risk classifications.
2. **Core Business & Risk Queries (`02_business_queries.sql`, `03_critical_risk_by_country.sql`, `04_Monthly_cost_evolution.sql`):** Aggregated KPIs by severity, isolated critical risk hotspots by country and industry sector, and analyzed monthly financial cost trends.
3. **Star Schema Dimensional Modeling (`Conections.png`):** Connected the central safety fact table to clean dimension tables in Power BI with custom **DAX** measures (`Total Incidents`, `Severe Incidents`, `Absence Days`, `Total Cost (USD)`).

### Star Schema & Relational Connections (`Conections.png`)
![Star Schema Connections](Conections.png)

---

## 📊 3. Executive Power BI Dashboards & Key Insights

### Page 1: Executive Overview — Financial Impact & Operational Risk Assessment
![Executive Overview Dashboard](01_Executive_Overview.png)

* **Executive KPI Summary:** Immediate visibility into **Total Incidents (`425`)**, **Severe Incidents (`38`)**, **Absence Days (`2,895`)**, and **Total Cost (`USD`)**, filterable by **Year**, **Country**, and **Industry Sector**.
* **Financial & Severity Concentration:** Pinpoints the specific countries and industrial sectors driving the highest injury severity and financial loss.
* **Monthly Cost & Incident Evolution:** Tracks longitudinal financial impact to evaluate whether corrective safety programs are reducing operational losses.

### Page 2: Risk Prevention & Near-Miss Analysis
![Risk Prevention and Near-Miss Dashboard](02_Risk_Prevention_%26_Near-Miss.png)

* **Leading vs. Lagging Indicators:** Evaluates proactive near-miss reporting and preventive interventions alongside actual incident occurrences.
* **Targeted Risk Mitigation:** Highlights operational areas with low near-miss reporting but high incident severity, enabling EHS leaders to intervene before major accidents occur.

---

## 💡 4. Business & EHS Recommendations
1. **Prioritize High-Cost Industry Corridors:** Direct capital safety investments and engineering controls toward the top countries and sectors generating disproportionate severe incidents and absence days.
2. **Strengthen Leading Indicators (Near-Miss Reporting):** Increase frontline participation in near-miss and unsafe-condition reporting in high-risk departments to prevent severe injuries proactively.
3. **Track Financial ROI of Safety Programs:** Pair monthly USD cost evolution with corrective action closure rates so plant leadership can quantify the financial return of EHS initiatives.

---

## 📂 5. Repository Files
* `01_cleaning_and_enrichment.sql` — PostgreSQL script for raw data cleaning, standardization, and feature enrichment.
* `02_business_queries.sql` — Core SQL analytical queries for incident severity, absence days, and cost KPIs.
* `03_critical_risk_by_country.sql` — Geographic risk concentration and country-level breakdown queries.
* `04_Monthly_cost_evolution.sql` — Time-series SQL analysis tracking monthly financial impact.
* `Safety_Industry.pbix` — Interactive Microsoft Power BI report file with Star Schema model and custom DAX measures.
* `01_Executive_Overview.png` & `02_Risk_Prevention_&_Near-Miss.png` — Final English Power BI dashboard screenshots.
* `Conections.png` & `Safety_raw.png` — Star Schema relational model and raw dataset snapshots.
