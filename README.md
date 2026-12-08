markdown
# Industrial Safety & Operational Risk Analytics (SQL + Power BI)

## 📌 Project Overview & Business Problem
Workplace incidents in heavy industries (Mining, Metals, and Others) generate severe human impact, operational downtime, and high financial exposure. 

The goal of this end-to-end data analytics project is to evaluate historical incident records across **12 industrial plants**, quantify the estimated financial impact and lost workdays, and identify high-potential near-misses to guide preventive safety investments.

---

## 🛠️ Tech Stack & Architecture
* **Database & ETL:** PostgreSQL & DBeaver (Data cleaning, standardization, and business rule enrichment)
* **Data Modeling:** Power BI Desktop (Star Schema dimensional modeling with dedicated `dCalendario`)
* **Analytics & KPIs:** DAX (Explicit measures using `CALCULATE`, `ALL`, `DIVIDE`, and Time Intelligence `PREVIOUSMONTH`)
* **Data Visualization:** Executive two-page interactive dashboard designed for rapid decision-making

---

## 📊 Key Findings & Business Insights

From the analysis of **425 total recorded incidents** (**16 severe incidents** across levels IV–VI, totaling **1,825 lost workdays** and **\$1.72M USD** in estimated financial impact):

1. **Contractor Vulnerability (77.7% of Total Cost):** Third-party contractors account for **77.71%** of the estimated financial impact compared to **22.29%** for direct employees, signaling an urgent gap in contractor onboarding and safety supervision.
2. **High-Potential Near-Misses (108 Critical Warnings):** While **298 incidents** had low actual severity (Level I), **98 of them carried a Potential Severity of Level IV** and **10 carried Level V**—meaning over **25% of all minor incidents could have resulted in severe or fatal outcomes**.
3. **Top Cost-Driving Risks:** *Pressed*, *Manual Tools*, and *Not Specified / Other* risks represent the highest cumulative financial exposure across plants, requiring targeted ergonomic and mechanical guarding interventions.
4. **Operational Concentration:** Specific plants (such as *Local_03* and *Local_01*) drive a disproportionate share of severe incidents and lost workdays, demanding localized safety audits rather than generic company-wide training.

---

## 💡 Actionable Recommendations
* **Mandatory Contractor Safety Gate:** Implement stricter pre-task risk assessments and supervision protocols for third-party contractors, targeting a **20–30% reduction in contractor-related severe incidents**.
* **Near-Miss Root-Cause Investigation:** Treat all Level I incidents with Level IV–V potential as critical events in weekly operational reviews to prevent catastrophic accidents before they happen.
* **Targeted Plant Audits:** Prioritize engineering controls and machine-guarding investments in the top 3 plants identified in the Pareto cost breakdown.

---

## 🗂️ Repository Structure
```text
├── 01_cleaning_and_enrichment.sql      # Data type casting, null handling & cost/absence modeling
├── 02_business_queries.sql             # Financial impact & severe incidents breakdown by plant
├── 03_critical_risk_by_country.sql     # CTEs & Window Functions (DENSE_RANK) for top critical risks
├── 04_Monthly_cost_evolution.sql       # Time-series aggregation (DATE_TRUNC) & MoM variation (LAG)
├── Safety_Industry.pbix                # Complete Power BI Desktop file (Star Schema + DAX)
├── Print01_Dashboard.png               # Page 1: Executive Overview & Financial Impact
├── Print02_Dashboard.png               # Page 2: Risk Prevention & Near-Miss Matrix
└── Print03_conections.png              # Dimensional Data Model (Star Schema)
```

---

## 📸 Dashboard Preview

### 1. Executive Overview & Financial Impact
![Executive Overview](Print01_Dashboard.png)

### 2. Risk Prevention & Near-Miss Matrix
![Risk Prevention](Print02_Dashboard.png)

### 3. Dimensional Data Model (Star Schema)
![Data Model](Print03_conections.png)
