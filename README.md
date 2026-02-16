# Sales Analysis

## Overview
- This analysis evaluates customer value, revenue trends, and retention dynamics to identify growth opportunities and emerging risks.

## Dataset Information
- **Dataset Information:** This analysis is based on the Contoso 100K Dataset provided by Microsoft.
- **Source:** Microsoft Contoso sample database
- **Database Name:** contoso_100k
- **Type:** Retail / Sales transactional database
- **Size:** ~100,000 customers
- **Data Includes:** Customer information, Sales transactions, Product catalog, Order history, Dates and geography

The Contoso dataset simulates a real-world retail business environment and is commonly used for BI and analytics practice.

## Why This Dataset?

The Contoso dataset was selected because it closely resembles a real-world retail environment with transactional granularity, making it suitable for:

- Customer Lifetime Value (LTV) modeling
- Cohort analysis
- Retention and churn analysis
- Revenue segmentation

## Business Questions
1. **Customer Segmentation:** Who are our most valuable customers?
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Retention Analysis:** Who has not purchased recently?

## Analysis Approach

### 1. Customer Segmentation Analysis
- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, Low-value segments,
- Calculated key metrics: total revenue

**Query**: [1_customer_segmentations](/1_customer_seqmentation.sql)

**Visualization:**

![Customer segmentation](/images/total_revenue_distribution.png)

**Key Findings**
- High-value segment (25% of customers) drives 66% of revenue.
- Mid-value segment (50% of customers) generates 32% of revenue
- Low-value segment (25% of customers) accounts for 2% of revenue

**Business Insights**
- High-value: Offer premium membership program to 12 372 Vip customers, as losing one customer significantly impacts revenue
- Mid-value: Create upgrade paths through personalized promotions, with potential revenue opportunity
- Low-value: Design re-engagement campaigns and price-sensitive promotions to increase purchase frequency


### 2. Cohort Analysis
- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention of a cohort level

**Query**: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Visualization:**

![Cohort Analysis](/images/cohort_analysis.png)

**Key Findings**
- Revenue per customer shows an alarming decreasing trend over time
- 2022-2024 cohorts are consistently performing worse than earlier cohorts
- NOTE: Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

**Business Insights**
- Value extracted from customers is decreasing over time and needs futher investigation.
- In 2023 we saw a drop in number of customers acquired, which is concering.
- With both lowering LTV and decreasing customer acquisition, the company is facing a potential revenue decline

### 3. Customer Retention
- Identified customers at risk of churning
- Analyzed last purchase patterns
- Calculated customer-specific metrics

**Query**: [3_customer_retention](/3_retention_analysis.sql)

**Visualization:**

### Churned vs Active - BY COHORT
![churned vs active all years](/images/churn_by_cohort.png)

**Key Findings**
- Cohort churn stabilizes at ~90% after 2-3 years, indicating a predictable long term retention pattern.
- Retention rates are consistently low (8-10%) across all cohorts, suggesting retention issues are systematic rather than specific to certain years.
- Newer cohorts (2022-2023) show similar churn trajectories, signaling that without intervention, future cohorts will follow the same pattern.

**Business Insights**
- Strengthen early engagement strategies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalized.offers to improve long-term retention.
- Re-engage high-value churned customers by focusing on targeted win-back campaigns.
- Predict and preempt churn risk and use customer-specific warning indicators to proactively intervene with at-risk users before they lapse.


## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** DBeaver
- **Visualization:** Gemini