# CommerceIQ — E-Commerce Revenue & Customer Intelligence

## 1. Executive Summary

CommerceIQ is an end-to-end e-commerce analytics project using the Brazilian Olist e-commerce dataset. The project examines sales performance, customer purchasing behaviour, product category performance, and the relationship between delivery timeliness and customer satisfaction.

Using Python and Pandas for data preparation, SQL for business analysis, and Tableau for interactive dashboards, the project identifies three key opportunities:

- **Revenue optimization:** Understand purchasing trends and identify the product categories generating the greatest order value.
- **Customer retention:** Investigate the low proportion of customers who make repeat purchases.
- **Delivery performance:** Examine the association between late deliveries and negative customer experiences.

The analysis demonstrates how transactional data can support business decisions related to growth, retention, and operational efficiency.

## 2. Key Findings

### 2.1 Revenue Performance

**Finding:** The dataset contains substantial e-commerce transaction activity, with revenue-related value concentrated across identifiable product categories.

Key metrics from the SQL analysis:

- Total orders: **99,441**
- Delivered orders: **96,478**
- Delivered order value, including freight: approximately **R$15.42 million**
- Average delivered order value: approximately **R$159.83**

Two leading product categories by merchandise value were:

| Product Category | Merchandise Value |
|---|---:|
| Health & Beauty | R$1,233,131.72 |
| Watches & Gifts | R$1,166,176.98 |

**Business Interpretation**

The company can use product-level and monthly order trends to understand which categories contribute most to transaction value. These patterns can help guide inventory planning, marketing allocation, and sales forecasting.

**Recommendation**

Prioritize further investigation of high-performing categories while monitoring monthly order value and order volume. Compare category performance over time before changing inventory or marketing budgets.

### 2.2 Customer Intelligence

**Finding:** Repeat purchasing represents a small proportion of the observed customer base.

| Customer Metric | Value |
|---|---:|
| Unique Customers | 93,358 |
| One-Time Customers | 90,557 |
| Repeat Customers | 2,801 |
| Repeat Purchase Rate | 3.00% |

**Business Interpretation**

Approximately **97% of customers made only one purchase** in the analyzed delivered-order population.

This suggests that increasing repeat purchasing could be an important area of investigation. However, the low observed repeat rate does not by itself prove customer dissatisfaction or ineffective retention efforts.

**Recommendation**

- Analyze the time between first and subsequent purchases.
- Segment customers by first-purchase category and order value.
- Investigate potential retention campaigns, such as personalized follow-up offers.
- Measure repeat purchasing across customer cohorts to account for differences in how long customers have been observed.

### 2.3 Delivery Performance & Customer Satisfaction

**Finding:** Late deliveries are associated with substantially lower customer review scores and higher negative review rates.

Results from the delivery satisfaction analysis:

| Metric | Late Deliveries | On-Time Deliveries |
|---|---:|---:|
| Orders | 7,826 | 88,644 |
| Average Review Score | 2.57 / 5 | 4.29 / 5 |
| Negative Review Rate | 53.99% | 9.19% |

**Business Interpretation**

Orders classified as late received an average review score of **2.57**, compared with **4.29** for on-time deliveries.

Late deliveries also had a substantially higher negative review rate, at **53.99% compared with 9.19%** for on-time deliveries.

These findings suggest that delivery reliability is closely associated with the overall customer experience. Improving delivery performance may therefore represent an important opportunity to strengthen customer satisfaction.

However, the analysis is observational and does not establish that late delivery alone caused the lower review scores.

**Recommendation**

- Identify product categories, sellers, or shipping routes associated with late deliveries.
- Monitor on-time delivery performance alongside review scores.
- Investigate common sources of fulfillment delays.
- Evaluate whether operational improvements correspond with better customer feedback over time.

## 3. Strategic Business Recommendations

Based on the findings, three priorities emerge.

### Priority 1 — Improve Customer Retention

**Opportunity:** Only 3.00% of observed customers made repeat purchases.

**Proposed Actions:**
- Develop customer cohorts based on initial purchase month.
- Identify categories with comparatively high repeat purchase behaviour.
- Test targeted post-purchase engagement campaigns.

**Success Metrics:** Repeat purchase rate, customer retention by cohort, and repeat order value.

### Priority 2 — Improve Delivery Reliability

**Opportunity:** Late orders received lower average customer ratings and had substantially higher negative review rates.

**Proposed Actions:**
- Monitor late delivery frequency by seller and region.
- Identify recurring fulfillment bottlenecks.
- Establish a delivery performance reporting process.

**Success Metrics:** Late delivery rate, average review score, and negative review rate.

### Priority 3 — Optimize Category Performance

**Opportunity:** Certain categories account for large amounts of merchandise value.

**Proposed Actions:**
- Review monthly sales trends for leading categories.
- Investigate seasonal fluctuations.
- Compare category-level sales, order volume, and customer purchasing patterns.

**Success Metrics:** Merchandise value, order volume, and average order value by category.

## 4. Limitations

Several limitations should be considered when interpreting these results.

1. **Historical dataset:** Results describe transactions recorded in the dataset and may not reflect current market conditions.
2. **Order value versus profit:** The monetary figures represent recorded order and merchandise values, not verified net revenue or profit.
3. **Customer observation period:** Some customers may have purchased again after the dataset's observation window.
4. **Customer identity:** Customer-level analysis depends on using the dataset's consistent customer identifier rather than treating each order-specific customer record as a different person.
5. **Review coverage:** Not every order necessarily has a corresponding review, which may affect the representativeness of customer satisfaction results.
6. **Correlation versus causation:** Differences in review scores between late and on-time deliveries do not establish a causal relationship.

## 5. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and preparation |
| Pandas | Cleaning, transformation, and validation |
| SQLite | Relational database storage |
| DBeaver | SQL query development and execution |
| SQL | Business metric calculations and analysis |
| Tableau Public | Data visualization and interactive dashboards |
| GitHub | Project documentation and portfolio presentation |

## 6. Conclusion

The CommerceIQ project demonstrates an end-to-end analytics workflow, from raw transaction data to interpretable business metrics and dashboards.

Three findings stand out: product categories differ substantially in merchandise value, repeat purchasing is limited in the observed customer population, and late deliveries are associated with lower customer review scores and higher negative review rates.

Together, these findings provide a foundation for more targeted customer retention analysis, improved delivery performance monitoring, and data-informed category planning.

The next stage would be to validate the identified opportunities through customer cohort analysis, operational segmentation, and controlled business experiments.
