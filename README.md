# Olist: Beyond the Sale
### How delivery times affect the customer experience

**Personal Data Analyst Portfolio Project · E-commerce · 2016–2018**

![Olist Dashboard Preview](images/olist-dashboard-preview.png)

[**Explore the Interactive Dashboard →**](https://martabelmonteandres-bit.github.io/olist-ecommerce-business-analysis/)

## 1. Introduction

I created this project to put into practice what I have been learning about data analysis and to show the skills I can use in a real project.

I worked with public data from Olist, a Brazilian e-commerce platform, to explore how orders, deliveries and customer reviews are connected.

The main question I wanted to answer was: **Do late deliveries lead to lower customer ratings?**

To find out, I explored and cleaned the data, used Python and SQL to analyse it, created charts and built an interactive dashboard to share the results.

## 2. Project objectives

The main goals of this project were:

- Find out how many orders arrived late.
- Calculate how long deliveries usually took.
- Compare customer ratings for orders that arrived late and those that arrived on time or early.
- See which Brazilian states had more delivery delays.
- Check how delivery delays changed from month to month.
- Present the results in a clear and easy-to-understand dashboard.
- Suggest possible improvements based on what I found.

## 3. Data preparation & methodology

I worked through the project step by step.

**1. Exploring the data**

- Loaded the nine CSV files provided in the dataset.
- Checked how many rows and columns each file contained.
- Looked at the column names and data types.
- Checked for missing information and duplicate records.

**2. Cleaning and preparing the data**

- Checked which values were missing and where they appeared.
- Looked for duplicate records and considered whether they could affect the analysis.
- Changed date columns into the correct date format so I could calculate delivery times.
- Selected delivered orders with the dates needed for the analysis.
- Left out orders with missing delivery dates when calculating delivery performance, without deleting them from the original data.
- Combined customer reviews with delivery information. Before joining the tables, I grouped reviews by order to avoid counting the same order more than once.

**3. Analysing the data with SQL**

- Loaded the datasets into DuckDB so I could work with them using SQL.
- Wrote queries to filter, group and combine information from different tables.
- Analysed order statuses, delivery times, customer ratings, monthly results and differences between Brazilian states.

**4. Creating charts and the dashboard**

- Used Python and pandas to work with the data.
- Created charts with Plotly to make the results easier to understand.
- Built an interactive dashboard bringing together the main figures and findings.

**5. Looking at the results**

- Compared delivery times with customer ratings.
- Looked for months and regions with more delivery delays.
- Identified the most interesting results and thought about what they could mean for the business.

## 4. Key findings

Here are the main figures from the analysis:

| Indicator | Result |
|---|---:|
| Delivered orders analysed | 96,470 |
| Average delivery time | 12.56 days |
| Late deliveries | 8.11% |
| Average review — on time/early | 4.29 / 5 |
| Average review — late | 2.57 / 5 |

**The main finding:** Orders that arrived late received much lower average customer ratings than orders that arrived on time or earlier than expected. The difference was 1.72 points.

**Other findings:**

- Delivery delays were not the same across all Brazilian states. Some states had considerably higher late delivery rates than others.
- The percentage of late deliveries also changed from month to month, with some periods showing noticeable increases.

## 5. Conclusions

After analysing the data, I reached three main conclusions:

1. **Most orders arrived on time:** 91.89% of the analysed deliveries arrived on or before the estimated date.
2. **Late deliveries had lower ratings:** orders that arrived late received an average rating of 2.57 out of 5, compared with 4.29 for orders delivered on time or early.
3. **Some areas and months had more problems:** delivery performance varied between Brazilian states and across different months.

### Overall conclusion

The results show a clear connection between delivery delays and customer satisfaction. Orders that arrived late tended to receive lower customer ratings.

This suggests that delivery times are an important part of the shopping experience and that keeping track of delays could help an online business understand where improvements are needed.

However, this analysis does not prove that late deliveries are the only reason for lower customer ratings. Other factors could also influence the customer experience.

## 6. Business recommendations

Based on what I found, I would suggest the following:

- **Check the areas with more delays:** take a closer look at the Brazilian states with the highest late delivery rates.
- **Look at the months with more delays:** investigate what might have happened during periods when delivery performance was worse.
- **Pay attention to customer reviews:** use customer feedback to understand what problems people experienced with their deliveries.
- **Keep track of delivery times:** regularly compare estimated and actual delivery dates to spot problems earlier.

These are my own suggestions based on the results. They are not actions that Olist has confirmed implementing.

## 7. Tools & technologies

These are the tools I used throughout the project:

- **Python & pandas:** to explore, clean and work with the data.
- **SQL & DuckDB:** to search, filter and combine information from different tables.
- **Plotly:** to create interactive charts.
- **Google Colab:** to write and run my Python code.
- **GitHub:** to store and organise the project.
- **GitHub Pages:** to publish the dashboard online.

## 8. Project structure

The repository is organised into the following folders and files:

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

A few important things to keep in mind:

- The dataset contains historical information from 2016 to 2018. It does not show Olist's current performance.
- Some orders had missing delivery dates, so they were not included in the delivery calculations.
- The results show a connection between delivery delays and customer ratings, but they do not prove that delays directly caused lower ratings.
- The dataset does not include all the cost information needed to calculate actual net profit or profit margins.


## 10. Use of AI

I used AI tools throughout this project to support my learning, improve my code, explore different approaches and solve technical issues.

It was a useful tool during the development of the project, helping me work more efficiently and build my data analysis skills.
