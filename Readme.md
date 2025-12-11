# Olist E-commerce Analytics - Data Analysis Project

E-commerce analytics project demonstrating data analysis skills using the Olist Brazilian E-commerce Dataset.

---

## Project Overview
### Business Problem
E-commerce platforms need to optimize operations, improve customer satisfaction, and enhance logistics efficiency. This project addresses the critical need to **reduce delivery delays and improve order fulfillment** by answering:
- **Which product categories and regions pose the highest risks for delays?**
- **How does estimated delivery time influence customer reviews and order success?**
- **What is the overall supply chain health and time-to-value trend over time?**
  
Built a complete analytics solution using:
1. **Python** - Data exploration
2. **Power BI** - Interactive dashboards and visualizations

The North Star Metric for this project is Average Time-to-Value, which measures the average time from order placement to customer value realization (e.g., successful delivery and high review ( review score>=4)).

## Key Features


### Advanced Analytics (Methodology & Rationale)
- **Performance Calculation Logic:** Defined order status using metrics like Perfect Order Rate (POR), On-Time Delivery Rate, and High Review Rate to accurately categorize and calculate the Average Time-to-Value as the primary efficiency KPI.
- **Geospatial & Category Correlation:** Performed join analysis between order performance and regional characteristics to identify external drivers (e.g., state-specific sales, delivery estimates) and map logistical risks.

### Business Intelligence (Power BI Dashboard)
- **E-commerce Operations Dashboard:** An interactive report designed for Operations Managers and Supply Chain Analysts, featuring Three KPI Cards and Four Core Charts:
    * **KPI Card:** Displaying current Perfect Order Rate, On-Time Delivery Rate, and High Review Rate.
    * **1. Category Breakdown:** Tree Map showing Perfect Order Rate by Product Category (e.g., furniture, construction tools).
    * **2. Geographical Performance:** Scatter Plot illustrating Total Sales, Perfect Order Rate, and Total Orders by State.
    * **3. Delivery Estimation:** Bar Chart showing Total Orders by Estimated Delivered Group (Overestimated, Optimal, Underestimated, Acceptable).

---

## 💡 Key Insights, Actions, and Rationale

| Visualization / Analysis | Key Insight | Recommended Action | Rationale for Design/Action |
| :--- | :--- | :--- | :--- |
| **Tree Map: Perfect Order Rate by Product Category** | The Tree Map highlights the category with the lowest POR, which **in the current selected period (e.g., April 2018) was Furniture and Living Room at 41.7%**, indicating the highest fulfillment issues. | **Action:** Review supply chain partners for low-performing categories and prioritize inventory stocking for high-demand items. | **Rationale:** The Tree Map effectively highlights **hierarchical category risks**, allowing quick identification of problem areas for targeted improvements. |
| **Scatter Plot: Total Sales and POR by State** | The plot reveals states with high sales but low POR (e.g., bubbles clustered below 60% POR) **in the current selected period**, suggesting regional logistics bottlenecks. | **Action:** Partner with local carriers in underperforming states and adjust shipping estimates based on historical data. | **Rationale:** The Scatter Plot **correlates sales volume with performance metrics**, providing a multi-dimensional view of geographical inefficiencies. |
| **Bar Chart: Total Orders by Estimated Delivered Group** | **In the current selected period**, **Overestimated deliveries dominate** (e.g., 60% of orders), but underestimated ones are minimal, impacting customer trust. | **Action:** Refine delivery estimation algorithms to shift more orders to the **"Optimal"** group, reducing customer wait times. | **Rationale:** The Bar Chart compares **categorical delivery outcomes**, supporting data-driven tweaks to forecasting models. |
| **KPI Cards: POR, On-Time Delivery, High Review Rate** | **As of the end of the current period**, On-Time Delivery is strong (e.g., 94.7%), but POR lags (e.g., 78.6%), with positive Month-over-Month growth trends. | **Action:** Focus on post-delivery issues (e.g., product quality) to boost POR, while maintaining delivery strengths. | **Rationale:** KPI Cards provide **at-a-glance metrics** for executives, emphasizing trends and the North Star Metric (Average Time-to-Value). |

---

## Project Structure

```
olist-ecommerce-analytics/
│
├── data/
│   └── raw/                          # Original Olist dataset
│       ├── olist_customers.csv
│       ├── olist_geolocation.csv
│       ├── olist_order_items.csv
│       ├── olist_order_payments.csv
│       ├── olist_order_reviews.csv
│       ├── olist_orders.csv
│       ├── olist_products.csv
│       └── olist_sellers.csv
│
├── notebooks/
│   └── data_exploration.ipynb
│
├── sql/
│   ├── mssql_init.sql                # Database schema creation
│   └── join_table.sql                # Insert data from CSV files to SQL Server
│
├── Power BI/
│   └── ecommerce_dashboard.pbix      # Power BI report
│
├── images/
│   └── dashboard_screenshots/        # Dashboard images for documentation
│
├── README.md                         # This file
│   
└── .gitignore                        # Ignore some folders/files that are not necessary
```
---

## Screenshot
![Power BI Image screenshot](./images/dashboard_screenshots.png)


