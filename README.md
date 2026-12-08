# ✈️ Airline Loyalty Program Analysis (End-to-End Analytics)

## 📌 Business Problem & Objective
Airlines rely heavily on loyalty programs to drive repeat bookings and stabilize revenue. This project analyzes member enrollment, flight activity, point redemptions, and churn patterns across loyalty tiers to uncover opportunities for improving customer retention and campaign ROI.

---

## 🏗️ Project Architecture & Workflow
1. **Data Extraction & Transformation (`SQL`):** Cleaned raw customer and flight logs, imputed missing salary values, and built views for Month-over-Month flight growth and CLV deciles.
2. **Statistical Analysis & Clustering (`Python`):** Performed Exploratory Data Analysis (EDA) and applied K-Means clustering to segment members into high-value frequent flyers, occasional travelers, and at-risk churners.
3. **Interactive Visualization (`Power BI`):** Built a 4-page interactive executive report featuring dynamic slicers, KPI cards, and drill-through insights.

---

## 📂 Repository Structure
```text
├── data/               # Raw and enriched CSV datasets
├── sql/                # SQL scripts for data cleaning and KPI aggregation
├── notebooks/          # Python script/notebook for EDA & customer clustering
├── powerbi/            # Power BI report (.pbix) and custom theme files
├── images/             # High-resolution screenshots of all 4 dashboard pages
└── README.md           # Project documentation and key findings
```

---

## 📊 Power BI Dashboard Preview

### 1. Executive Overview
![Executive Overview](Airline_Loyalty_Program_Analysis/Images/page1-overview.png)

### 2. Customer Demographics & Tier Performance
![Tier Performance](Airline_Loyalty_Program_Analysis/Images/Customers_page2-details.png)

### 3. Points & Redemption Analysis
![Points and Redemption](Airline_Loyalty_Program_Analysis/Images/Points_and_Redemption_Page3.png)

### 4. Retention & Growth Trends
![Retention and Growth](Airline_Loyalty_Program_Analysis/Images/Retention_Growth_Page4.png)


## 💡 Key Insights & Business Recommendations

* **Program Scale & Retention Health:** Out of **8K total loyalty members**, **7K remain active**, resulting in an overall **12.54% churn rate** and an average Customer Lifetime Value (**CLV**) of **7.98K**.
  * *Recommendation:* Launch automated win-back campaigns with bonus miles targeted at members showing 6+ months of flight inactivity to push churn below 10%.

* **High Flight & Points Engagement:** Members logged **254K total flights** and accumulated **398M loyalty points**, demonstrating strong recurring flight activity across core regions.
  * *Recommendation:* Introduce tiered point-redemption perks (such as seat upgrades or lounge passes) to encourage higher redemption velocity among frequent flyers.

* **Tier-Based Value Concentration:** Higher-tier cardholders drive a disproportionate share of total flight distance and CLV compared to entry-level members.
  * *Recommendation:* Create a fast-track tier-upgrade challenge during off-peak travel quarters to convert mid-tier flyers into high-CLV loyalists.


---

## 🚀 How to Use This Project
1. Clone or download this repository.
2. Open `powerbi/Airline_Loyalty_Program_Analysis.pbix` using **Power BI Desktop**.
3. Review `sql/loyalty_kpi_analysis.sql` and `notebooks/` for the underlying data preparation and segmentation logic.
