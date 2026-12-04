# CommerceIQ — E-Commerce Revenue & Customer Intelligence

**End-to-End Data Analytics Portfolio Project | Python • SQL • Tableau**

## Project Overview

CommerceIQ is an end-to-end data analytics project that examines e-commerce revenue performance, customer purchasing behaviour, product category performance, and delivery satisfaction using the Brazilian Olist e-commerce dataset.

The project transforms raw transactional data into actionable business insights through data cleaning, SQL analysis, and interactive Tableau dashboards.

**Project Objectives:**
- Analyze monthly sales trends and product category performance.
- Evaluate customer purchasing behaviour and repeat purchase rates.
- Investigate the relationship between delivery timeliness and customer satisfaction.
- Translate analytical findings into practical business recommendations.

## Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data exploration and preparation |
| Pandas | Data cleaning and validation |
| SQL / SQLite | Data querying and business analysis |
| DBeaver | Database management and SQL execution |
| Tableau Public | Interactive dashboards and visualizations |
| Jupyter Notebook | Exploratory analysis and documentation |
| Git & GitHub | Version control and portfolio publishing |

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The dataset contains approximately 100,000 orders from a Brazilian e-commerce marketplace, along with information about customers, products, sellers, payments, delivery, and customer reviews.

The analysis uses nine relational datasets to examine commercial performance and customer experience.

## Project Workflow

### 1. Data Exploration & Cleaning

Used Python and Pandas to:
- Explore dataset structure, data types, and missing values.
- Investigate duplicates and data quality issues.
- Prepare cleaned data for relational analysis.
- Export processed datasets for database loading.

**Notebook files:**
- `01_data_exploration.ipynb`
- `02_data_cleaning.ipynb`

### 2. Database & SQL Analysis

Loaded nine datasets into SQLite and used SQL queries to calculate business metrics.

Areas of analysis included:
- Order performance and delivered-order value
- Monthly sales trends
- Product category performance
- Customer purchase frequency
- Delivery timeliness and customer review scores

SQL queries are available in the `sql/` directory.

### 3. Data Visualization

Built three Tableau dashboards to communicate findings:

**Dashboard 1 — Revenue Performance**

Explores monthly order value and leading product categories.

**Dashboard 2 — Customer Intelligence**

Highlights unique customers, repeat customers, and purchase frequency.

**Dashboard 3 — Delivery & Customer Satisfaction**

Compares customer reviews across late and on-time deliveries.

*Tableau Public dashboard links will be added after publication.*

## Key Findings

### Revenue Performance

- **99,441** orders recorded in the dataset.
- **96,478** delivered orders.
- Approximately **R$15.42 million** in delivered-order value, including freight.
- Average delivered-order value of approximately **R$159.83**.
- Health & Beauty and Watches & Gifts were among the leading product categories by merchandise value.

### Customer Intelligence

| Metric | Value |
|---|---:|
| Unique Customers | 93,358 |
| One-Time Customers | 90,557 |
| Repeat Customers | 2,801 |
| Repeat Purchase Rate | 3.00% |

The low observed repeat purchase rate suggests an opportunity to investigate customer retention and purchasing behaviour.

### Delivery & Customer Satisfaction

| Metric | Late Deliveries | On-Time Deliveries |
|---|---:|---:|
| Orders | 7,865 | 89,134 |
| Average Review Score | 2.57 / 5 | 4.29 / 5 |

Late deliveries were associated with lower customer review scores.

These are observational results, so they do not establish a causal relationship between delivery delays and customer satisfaction.

## Business Recommendations

**1. Investigate Customer Retention**

Analyze repeat purchasing patterns by cohort, category, and purchase history to identify potential opportunities for customer engagement.

**2. Improve Delivery Reliability**

Monitor delivery delays across sellers and regions, and investigate operational factors associated with low review scores.

**3. Optimize Product Category Performance**

Use category-level sales and monthly trends to inform inventory planning, marketing decisions, and additional performance analysis.

## Repository Structure

```text
CommerceIQ/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   └── 02_data_cleaning.ipynb
├── sql/
├── dashboards/
├── reports/
│   └── business_insights.md
├── scripts/
├── README.md
└── commerceiq.db
```

## Project Limitations

- The analysis uses historical transaction data.
- Recorded order values do not necessarily represent net business revenue or profit.
- Repeat purchase rates are influenced by the available observation period.
- Customer review coverage and duplicate records may affect delivery analysis results.
- Delivery satisfaction results should be reconciled with the original SQL analysis before final publication.
- Observed relationships do not establish causation.

## Future Improvements

- Build customer retention cohorts and retention curves.
- Analyze regional delivery performance.
- Investigate product-level purchasing patterns.
- Develop predictive models for repeat purchasing or delivery delays.
- Automate data loading and metric generation.

## Project Report

For a more detailed discussion of the findings, recommendations, and limitations, see [Business Insights Report](reports/business_insights.md).

## Interactive Tableau Dashboards

Explore all three CommerceIQ dashboards on Tableau Public:


[View CommerceIQ Interactive Dashboards](https://public.tableau.com:9443/views/CommerceIQ/DeliveryCustomerSatisfaction?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)

The workbook includes:
- Revenue Performance
- Customer Intelligence
- Delivery & Customer Satisfaction
