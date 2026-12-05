# Olist: Beyond the Sale
### Exploring the relationship between e-commerce growth, delivery performance and customer experience

**Project status:** In progress  
**Role:** Data Analyst Portfolio Project  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

## 1. Business Problem

E-commerce performance cannot be evaluated through sales alone. Delivery reliability and customer satisfaction are also important dimensions of business performance.

This project investigates the following business question:

**Is Olist delivering a positive customer experience, or are delivery issues affecting customer satisfaction?**

The objective is to explore historical e-commerce data, identify operational patterns and translate analytical findings into actionable business recommendations.

## 2. Dataset

The analysis uses the publicly available Brazilian E-Commerce dataset provided by Olist on Kaggle.

The dataset contains information about:
- Orders and order statuses
- Customers and geographic locations
- Products and sellers
- Payments
- Delivery dates
- Customer reviews

Dataset source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The data covers historical transactions from 2016 to 2018.

## 3. Tools and Technologies

- **Python:** data exploration, cleaning and analysis
- **Pandas:** data manipulation
- **SQL:** querying and aggregating data
- **Plotly:** data visualization
- **GitHub:** project documentation and version control
- **Google Colab:** cloud-based Python environment

## 4. Initial Findings

The initial exploration has identified the following patterns:

**Delivery performance**
- 96,470 delivered orders had valid dates for the delivery analysis.
- 91.89% were delivered on or before the estimated delivery date.
- 8.11% were delivered after the estimated date.
- Average delivery time was approximately 12.56 days.

**Customer experience**
- Orders delivered late had an average order-level review score of 2.57 out of 5.
- Orders delivered on time or early had an average order-level review score of 4.29 out of 5.

These results suggest an association between late delivery and lower customer ratings. Further analysis is needed before drawing conclusions about causality.

## 5. Methodology

The project follows these stages:

1. Dataset exploration and data quality assessment.
2. Data cleaning and preparation.
3. Business KPI definition.
4. Exploratory data analysis using Python.
5. SQL analysis and aggregation.
6. Visualization of key findings.
7. Business recommendations and conclusions.

## 6. Next Steps

- Validate the relationship between delivery performance and individual customer reviews.
- Identify sellers, regions and periods with higher delivery delays.
- Investigate customer and sales patterns.
- Develop actionable business recommendations.
- Publish a final analytical report and visualizations.

## 7. Limitations

- The dataset is historical and covers 2016–2018.
- The analysis is observational and does not establish causality.
- The available data does not provide all costs required to calculate net profit.
- Some records contain missing values and require specific treatment.

---

*This is an independent portfolio project based on publicly available data. It does not represent an internal analysis commissioned by Olist.*
