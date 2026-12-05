# Olist: Beyond the Sale
### The delivery experience behind customer satisfaction

**Data Analyst Portfolio Project · E-commerce · 2016–2018**

[**Explore the Interactive Dashboard →**]([https://martabelmonteandres-bit.github.io/olist-ecommerce-business-analysis/dashboard/](https://martabelmonteandres-bit.github.io/olist-ecommerce-business-analysis/))

## 1. Introduction

This project was developed as part of my Data Analyst portfolio to demonstrate my skills in data exploration, cleaning, analysis, SQL querying and data visualisation.

Using Olist's public e-commerce dataset, I investigate whether delivery delays are associated with lower customer satisfaction and identify potential opportunities for business improvement.

## 2. Project objectives

- Analyse delivery performance and late delivery rates.
- Explore the relationship between delivery delays and customer reviews.
- Identify monthly trends and regional differences.
- Present key findings through an interactive dashboard.
- Develop data-driven business recommendations.

## 3. Data preparation & methodology

The project followed these main steps:

**1. Data exploration**
- Loaded and inspected the nine CSV datasets.
- Reviewed dataset dimensions, data types, missing values and duplicate records.

**2. Data cleaning & preparation**
- Identified and assessed missing values and duplicate records.
- Converted date columns into appropriate datetime formats.
- Selected valid delivered orders for delivery calculations.
- Excluded records with missing required delivery timestamps.
- Aggregated customer reviews at order level before joining them to delivery data.

**3. SQL analysis**
- Loaded datasets into DuckDB.
- Used SQL queries, filtering, aggregations and joins.
- Analysed order statuses, delivery performance, customer reviews, monthly trends and regional differences.

**4. Data visualisation**
- Created interactive charts using Plotly.
- Developed an interactive dashboard to present the main findings.

**5. Business interpretation**
- Identified relevant patterns and performance differences.
- Developed recommendations based on the results.

## 4. Key findings

| Indicator | Result |
|---|---:|
| Delivered orders analysed | 96,470 |
| Average delivery time | 12.56 days |
| Late deliveries | 8.11% |
| Average review — on time/early | 4.29 / 5 |
| Average review — late | 2.57 / 5 |

**Main finding:** Orders delivered late received considerably lower average review scores than orders delivered on time or early, with a difference of 1.72 points.

**Other findings:**
- Late delivery rates varied considerably across Brazilian states.
- Monthly delivery performance showed significant fluctuations, with some periods experiencing higher delay rates.

## 5. Conclusions

The analysis highlights three main conclusions:

1. **Delivery performance:** Most analysed orders arrived on time or earlier than estimated, but a proportion still experienced delays.
2. **Customer satisfaction:** Late deliveries were strongly associated with lower customer review scores.
3. **Operational performance:** Regional and monthly differences highlight potential areas for further investigation and improvement.

### Overall conclusion

Delivery performance appears to be an important factor associated with customer satisfaction. Improving delivery reliability and monitoring operational performance could help enhance the overall customer experience.

However, the analysis identifies associations rather than proving causation.

## 6. Business recommendations

Based on the findings, the following actions are proposed:

- **Regional monitoring:** Investigate states with higher late delivery rates.
- **Delivery planning:** Review months with unusually high delay rates to identify potential bottlenecks.
- **Customer experience:** Monitor customer reviews to detect recurring delivery issues.
- **Performance tracking:** Regularly compare estimated and actual delivery dates.

These are proposed recommendations, not actions confirmed to have been implemented by Olist.

## 7. Tools & technologies

**Python · pandas · SQL · DuckDB · Plotly · Google Colab · GitHub · GitHub Pages**

## 8. Project structure

```text
olist-ecommerce-business-analysis/
│
├── README.md
├── index.html
├── notebooks/
│   └── 01_olist_data_exploration.ipynb
├── sql/
│   ├── 01_orders_by_status.sql
│   ├── 02_delivery_performance.sql
│   ├── 03_reviews_and_delivery.sql
│   ├── 04_monthly_late_deliveries.sql
│   └── 05_late_deliveries_by_state.sql
└── dashboard/
    └── olist_dashboard.html
```

## 9. Dataset & limitations

**Dataset:** [Olist Brazilian E-Commerce Public Dataset — Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

- Public historical data covering 2016–2018.
- Results describe historical patterns, not Olist's current performance.
- Findings are observational and do not establish causation.
- Orders with missing required delivery timestamps were excluded from delivery calculations.
- The available data does not contain all the cost information needed to calculate true net profit or profit margins.

---

**Independent Data Analyst Portfolio Project · E-commerce Analytics**
