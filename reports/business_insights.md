# CommerceIQ — E-Commerce Revenue & Customer Intelligence

## 1. Executive Summary

CommerceIQ is an end-to-end e-commerce analytics project using the Brazilian Olist e-commerce dataset. The project examines sales performance, customer purchasing behaviour, product category performance, and the relationship between delivery timeliness and customer satisfaction.

Using Python and Pandas for data preparation, SQL for business analysis, and Tableau for interactive dashboards, the project identifies three key areas for further investigation:

- **Revenue optimization:** Understand purchasing trends and identify the product categories generating the greatest merchandise value.
- **Customer retention:** Investigate the low proportion of customers who make repeat purchases.
- **Delivery performance:** Examine the association between late deliveries and negative customer experiences.

The analysis demonstrates how transactional data can support business decisions related to growth, retention, and operational efficiency.

## 2. Key Findings

### 2.1 Revenue Performance

**Finding:** The dataset contains substantial e-commerce transaction activity, with merchandise value concentrated across identifiable product categories.

Key metrics from the SQL analysis:

- Total orders: **99,441**
- Delivered orders: **96,478**
- Delivered-order value, including freight: approximately **R$15.42 million**
- Average delivered-order value: approximately **R$159.83**

Two leading product categories by merchandise value were:

| Product Category | Merchandise Value |
|---|---:|
| Health & Beauty | R$1,233,131.72 |
| Watches & Gifts | R$1,166,176.98 |

**Business Interpretation**

Product-level and monthly order trends can help identify which categories contribute most to transaction value. These patterns provide useful context for inventory planning, marketing allocation, and sales forecasting.

However, merchandise value alone does not establish category profitability because information about costs and profit margins is limited.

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

Approximately **97% of customers made only one purchase** in the analyzed customer population.

This suggests that increasing repeat purchasing could be an important area for further investigation.

However, the low observed repeat purchase rate does not necessarily indicate customer dissatisfaction or ineffective retention strategies. Some customers may have entered the dataset near the end of the observation period, limiting the opportunity to observe subsequent purchases.

**Recommendation**

- Analyze the time between first and subsequent purchases.
- Segment customers by initial purchase category and order value.
- Investigate potential retention strategies, including personalized post-purchase offers.
- Measure repeat purchasing across customer cohorts to account for differences in observation periods.

### 2.3 Delivery Performance & Customer Satisfaction

**Finding:** Late deliveries are associated with substantially lower customer review scores and higher negative review rates.

The corrected SQL analysis produced the following results:

| Metric | Late Deliveries | On-Time Deliveries |
|---|---:|---:|
| Unique Orders | 7,826 | 88,644 |
| Average Review Score | 2.57 / 5 | 4.29 / 5 |
| Negative Review Rate | 53.99% | 9.19% |

The analysis includes **96,470 unique delivered orders** with valid actual and estimated delivery dates.

To prevent duplicate counting, review records were aggregated to the order level before joining them with the orders table. For orders with multiple reviews, the order-level review score was calculated as the average of the available review scores.

The negative review rate represents the percentage of reviewed orders with an average review score of 2 or lower. Orders without review scores were excluded from review-based calculations but retained in the total order counts.

**Business Interpretation**

Orders classified as late received an average review score of **2.57**, compared with **4.29** for on-time deliveries—a difference of **1.72 points** on a five-point scale.

The negative review rate was also substantially higher for late deliveries:

- Late deliveries: **53.99%**
- On-time deliveries: **9.19%**

This represents a difference of **44.80 percentage points**.

These findings suggest that delivery reliability is strongly associated with the customer experience.

However, the analysis is observational. Other factors, such as product quality, seller performance, and fulfillment issues, could also influence customer reviews.

Therefore, the results do not establish that delivery delays alone caused the differences in satisfaction.

**Recommendation**

- Identify product categories, sellers, and regions associated with frequent late deliveries.
- Monitor on-time delivery performance alongside average review scores.
- Investigate recurring fulfillment delays and shipping bottlenecks.
- Evaluate whether operational improvements are associated with better customer feedback over time.

## 3. Strategic Business Recommendations

Based on the findings, three priorities emerge.

### Priority 1 — Improve Customer Retention

**Opportunity:** Only 3.00% of observed customers made repeat purchases.

**Proposed Actions:**

- Develop customer cohorts based on initial purchase month.
- Identify categories associated with comparatively high repeat purchasing.
- Investigate customer purchasing patterns and intervals between orders.
- Test targeted post-purchase engagement campaigns.

**Success Metrics:** Repeat purchase rate, customer retention by cohort, and repeat order value.

### Priority 2 — Improve Delivery Reliability

**Opportunity:** Late deliveries were associated with lower average customer ratings and substantially higher negative review rates.

**Proposed Actions:**

- Monitor late delivery frequency by seller and region.
- Identify recurring fulfillment and shipping bottlenecks.
- Establish delivery performance reporting across operational segments.
- Investigate whether improvements in delivery reliability correspond with changes in customer satisfaction.

**Success Metrics:** Late delivery rate, average review score, and negative review rate.

### Priority 3 — Optimize Category Performance

**Opportunity:** Certain product categories account for substantial merchandise value.

**Proposed Actions:**

- Review monthly sales trends for leading categories.
- Investigate seasonal fluctuations and changes in purchasing patterns.
- Compare category-level merchandise value, order volume, and average order value.
- Evaluate opportunities for more targeted marketing and inventory planning.

**Success Metrics:** Merchandise value, order volume, and average order value by category.

## 4. Limitations

Several limitations should be considered when interpreting these results.

1. **Historical dataset:** Results describe transactions recorded in the dataset and may not reflect current market conditions.

2. **Order value versus profit:** The monetary figures represent recorded transaction and merchandise values, not verified net revenue or profit.

3. **Customer observation period:** Some customers may have purchased again after the dataset's observation window. Consequently, the observed repeat purchase rate does not represent long-term customer retention.

4. **Customer identity:** Customer-level analysis depends on using the dataset's consistent customer identifier rather than treating each order-specific customer record as a separate person.

5. **Review coverage:** Not every order necessarily has a corresponding customer review. Orders without review scores are excluded from calculations of average review score and negative review rate.

6. **Delivery analysis population:** The delivery analysis includes 96,470 delivered orders with valid delivery dates, compared with 96,478 delivered orders in the overall portfolio. The eight-order difference is consistent with records excluded by the delivery-date requirements, although the individual records have not been separately audited.

7. **Multiple reviews per order:** Reviews were aggregated to the order level to prevent orders with multiple reviews from receiving disproportionate weight. This approach treats each order's average review score as its satisfaction measure.

8. **Correlation versus causation:** Differences in customer review scores between late and on-time deliveries do not establish a causal relationship. Additional analysis would be required to isolate the effects of delivery delays from other factors.

## 5. Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data exploration and preparation |
| Pandas | Data cleaning, transformation, and validation |
| SQLite | Relational database storage |
| DBeaver | SQL query development and execution |
| SQL | Business metric calculations and analysis |
| Tableau Public | Interactive dashboards and visualization |
| Jupyter Notebook | Exploratory analysis and documentation |
| Git & GitHub | Version control and portfolio presentation |

## 6. Conclusion

CommerceIQ demonstrates an end-to-end analytics workflow, transforming raw transactional data into interpretable business metrics and interactive dashboards.

Three findings stand out:

- **Revenue performance:** Product categories differ substantially in merchandise value, providing opportunities for more targeted performance analysis.
- **Customer intelligence:** Only 3.00% of observed customers made repeat purchases, highlighting the value of investigating customer retention through cohort analysis.
- **Delivery satisfaction:** Late deliveries were associated with lower average customer review scores (2.57 versus 4.29) and higher negative review rates (53.99% versus 9.19%).

Together, these findings provide a foundation for more targeted customer retention analysis, improved delivery performance monitoring, and data-informed category planning.

Future improvements could include customer cohort analysis, regional and seller-level delivery segmentation, and controlled experiments to evaluate potential business interventions.

The project demonstrates how Python, SQL, and Tableau can be combined to investigate business performance, communicate findings, and support evidence-based decision-making.
