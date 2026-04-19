
# Retail Customer Analytics: Segmentation, Retention & Revenue Forecasting

![Python](https://img.shields.io/badge/Python-3.9-blue)
![SQL](https://img.shields.io/badge/PostgreSQL-Analytics-blue)
![Power BI](https://img.shields.io/badge/PowerBI-Dashboard-yellow)
![License](https://img.shields.io/badge/License-MIT-green)

End-to-end **customer analytics project** analyzing 540K+ retail transactions using PostgreSQL, Python, SQL, and Power BI.  
The analysis focuses on **customer segmentation, retention behavior, revenue trends, and forecasting future revenue patterns**.

---

##  Project Overview

This project builds a complete analytics pipeline from raw transactional data to an executive business dashboard.

The goal is to answer key business questions:

- Who are the most valuable customers?
- What is the customer retention behavior over time?
- How is revenue trending month to month?
- What revenue can we expect in the near future?

###  Key Highlights

-  **Analyzed 540,909 transactions** across 4,339 customers (Dec 2010 - Dec 2011)
-  **Identified £500K+ revenue opportunity** through improved retention strategies
-  **Discovered 22% of customers drive 54% of revenue** using RFM segmentation
-  **Found 70% customer drop-off** after first purchase, stabilizing at 23% for repeat buyers
-  **Built 3-month revenue forecast** accounting for seasonal patterns (Q4 peak)

The analysis combines **data engineering, statistical analysis, and business intelligence visualization**.

---

# Project Architecture

The project follows an end-to-end analytics workflow:

CSV Dataset  
↓  
PostgreSQL (Data ingestion & validation)                                            
↓  
Python Notebooks (Data cleaning & feature engineering)  
↓  
PostgreSQL Tables (retail_clean, customer_rfm, monthly_revenue)  
↓  
SQL Analysis (RFM, cohort, revenue trends)  
↓  
Power BI Dashboard (KPIs, segmentation, retention, forecasting)

---

# Repository Structure
```
retail-customer-analytics/
│
├── notebooks/
│   ├── 01_data_preparation.ipynb        # Data cleaning & quality assessment
│   ├── 02_customer_analysis.ipynb       # Geographic Purchasing Behavior, RFM segmentation
│   ├── 03_cohort_analysis.ipynb         # Retention cohort analysis
│   └── 04_forecasting.ipynb             # Revenue forecasting (MA & ARIMA)
│
├── sql/                     
│   ├── data_quality_checks.sql          # Data validation checks
│   ├── rfm_analysis.sql                 # RFM generation query
│   ├── monthly_revenue.sql              # Monthly revenue aggregation query
│   └── cohort_analysis.sql              # Cohort generation query
│
├── data/
│   ├── online_retail.csv               # Original dataset
│   └── retail_clean.csv                # Processed/Cleaned dataset

│
├── powerbi/
│   └── retail_customer_analytics.pbix  # Power BI file
│
├── screenshots/                        # Power BI dashboard images
│   ├── executive.png
│   ├── segmentation.png
│   ├── retention.png
│   └── forecast.png
│
├── requirements.txt
└── README.md
```

---

## Technologies & Tools

| Category | Tools |
|----------|-------|
| **Programming** | Python 3.8+ (Pandas, NumPy, Matplotlib, Seaborn) |
| **Data Analysis** | SQL, Jupyter Notebook, Statistical Analysis |
| **Visualization** | Power BI (DAX, Data Modeling), Plotly |
| **Forecasting** | ARIMA, Moving Averages, Time Series Analysis |

---

## Dataset Overview

Dataset used: **Online Retail Dataset (UCI Machine Learning Repository)**

The dataset contains transactional data for a UK-based online retailer from **2010–2011**, including:

- Invoice numbers
- Product quantities
- Unit prices
- Customer IDs
- Transaction timestamps
- Country information

| Metric | Count |
|--------|-------|
| **Total Transactions** | 540,909 |
| **Valid Transactions (After Cleaning)** | 524,878 |
| **Unique Customers** | 4,339 |
| **Unique Products** | 3,957 |
| **Total Revenue** | £10.6M |
| **Countries** | 38 |

### Data Quality Assessment

**Issues Identified & Resolved:**
- ❌ 135,080 records with missing Customer IDs (24.93% - categorized as guest checkouts)
- ❌ 10,624 negative quantities (returns/refunds)
- ❌ 9,288 cancelled transactions
- ❌ 5,429 duplicate entries
- ❌ 2,517 invalid unit prices

**Cleaning Approach:**
- Systematic data quality audit with risk categorization (High/Low)
- Separate handling for guest transactions (analyzed separately from customer analytics)
- Created dual analytical tables: transaction-level and order-level aggregations
- Validated all cleaning steps with before/after checks

---

## Methodology & Analysis Pipeline

### Phase 1: Data Preparation (Notebook 01)

**Objective:** Transform raw data into analysis-ready datasets with validated quality.

**Key Steps:**
1. **Data Loading & Initial Exploration**
   - Loaded 540K+ raw transactions
   - Assessed data completeness, validity, and consistency

2. **Quality Assessment**
   - Identified 5 major data quality issues
   - Categorized by business impact (High Risk / Low Risk)
   - Quantified affected records and revenue impact

3. **Data Cleaning**
   - Handled missing Customer IDs (guest checkouts)
   - Removed cancelled transactions and duplicates
   - Filtered negative quantities (returns) for separate analysis
   - Validated unit prices and revenue calculations

4. **Data Modeling**
   - Created `retail_clean`: Transaction-level data for product analysis
   - Created `retail_orders`: Order-level data for customer analysis
   - Aggregated metrics: Total revenue, order count, unique customers

**Output:** Clean, validated datasets ready for segmentation and retention analysis.

---

### Phase 2: Customer Segmentation (Notebook 02)

**Objective:** Identify high-value customer segments using RFM methodology.

#### RFM Segmentation Analysis

**What is RFM?**
- **Recency (R):** Days since last purchase (1 = most recent, 5 = least recent)
- **Frequency (F):** Number of orders (1 = infrequent, 5 = very frequent)
- **Monetary (M):** Total revenue (1 = low spender, 5 = high spender)

**Segmentation Logic:**
```python
# Champions: R=5, F=5, M=5 (best customers)
# Loyal: R=4-5, F=3-5 (consistent buyers)
# Potential: R=3-4, F=1-2 (room to grow)
# At Risk: R=2-3, F=3-4 (declining engagement)
# Lost: R=1, F=1-2 (inactive, low value)
```

#### Key Findings

| Segment | Customer Count | % of Total | Total Revenue | % of Revenue | Avg Revenue/Customer |
|---------|---------------|------------|---------------|--------------|---------------------|
| **Champions** | 957 | 22% | **£5.8M** | **54%** | **£6,052** |
| **Loyal Customers** | 1,003 | 23% | £1.5M | 14% | £1,468 |
| **At Risk** | 643 | 15% | £0.8M | 8% | £1,241 |
| **Lost** | 1,065 | 25% | £0.5M | 5% | £487 |
| **Potential** | 670 | 15% | £0.3M | 3% | £457 |

#### Critical Business Insights

1. **Revenue Concentration:**
   - Top 22% of customers (Champions) generate 54% of total revenue
   - Average Champion spends **12x more** than Lost customers (£6,052 vs £487)
   - Classic 80/20 rule evident: Top 45% of customers drive 68% of revenue

2. **At-Risk Customers:**
   - 643 customers generating £800K are showing declining engagement
   - Represent significant revenue at risk if they churn completely

3. **Repeat Purchase Behavior:**
   - 65.6% of orders from repeat customers (strong loyalty once converted)
   - Average customer places 4.6 orders annually
   - Average order value: £533

### Geographic Purchasing Behavior

Revenue is highly concentrated in the United Kingdom.

Key observations:

- UK accounts for **~85% of total revenue**
- International markets represent **high-value but lower-frequency purchases**
- Countries like **Singapore and Netherlands show significantly higher average order values**

This suggests two revenue patterns:

- High-volume domestic retail
- High-value international wholesale orders

---

### Phase 3: Cohort Retention Analysis (Notebook 03)

**Objective:** Understand customer retention patterns and identify churn drivers.

#### What is Cohort Analysis?

Cohort analysis tracks groups of customers who made their first purchase in the same month, measuring how many return in subsequent months.

**Methodology:**
```python
# Cohort Month = Month of first purchase
# Cohort Index = Months since first purchase (0, 1, 2, 3...)
# Retention Rate = (Customers returning in Month N / Total cohort size) × 100%
```

#### Retention Findings

**Cohort Retention Matrix:**
| Cohort Month | Month 1 | Month 2 | Month 3 | Month 4 | Month 6 | Month 12 |
|--------------|---------|---------|---------|---------|---------|----------|
| **January** | 100% | 22% | 27% | 23% | 29% | 12% |
| **February** | 100% | 19% | 19% | 28% | 25% | - |
| **March** | 100% | 15% | 25% | 20% | 17% | - |
| **April** | 100% | 21% | 20% | 21% | 23% | - |
| **December** | 100% | **35%** | **31%** | **37%** | **38%** | **48%** |
| **Average** | 100% | ~20-23% | ~23-25% | ~24-26% | ~25-28% | ~30% |

#### Critical Retention Insights

1. **Massive Month 1 to Month 2 Drop-off:**
   - **77-80% of customers never return** after first purchase
   - This represents the biggest retention challenge
   - Only 20-23% make a second purchase (Month 2 retention)

2. **Stabilization After Month 2:**
   - Customers who return in Month 2 show **stable 23-25% retention**
   - Retention stabilizes around 23% and remains consistent
   - December 2010 cohort is notable outlier (35% → 48% over 12 months)

3. **Revenue Impact:**
   - If Month 2 retention improved by just **10%** (from 20% to 30%):
   - Additional **~400 customers retained** annually
   - Potential **£500K+ additional revenue** (at £1,200 avg LTV)

4. **Cohort Behavior Patterns:**
   - December cohort shows significantly better retention (35% vs 20% average)
   - Holiday shoppers may be higher-quality customers
   - Customers who survive Month 2 tend to remain active long-term
   - Retention curve follows typical e-commerce pattern (steep initial drop, then stabilization)

---

### Phase 4: Revenue Forecasting (Notebook 04)

**Objective:** Build predictive models for revenue trend analysis.

#### Forecasting Approaches

**1. 3-Month Moving Average**
- Smooths short-term volatility
- Highlights underlying trend
- Useful for identifying seasonality

**2. ARIMA Model (AutoRegressive Integrated Moving Average)**
- Accounts for seasonality and trends
- Provides confidence intervals
- Validated on holdout data (December 2011)

#### Revenue Trends & Forecast

**Historical Performance (Jan - Nov 2011):**
- Starting MRR (Jan): £0.8M
- Peak MRR (Nov): £1.5M
- **Growth: +87% over 11 months**
- Clear Q4 seasonality (October-November spike)

**Seasonal Pattern:**
- Q1-Q3: £0.6M - £0.8M monthly (baseline)
- Q4: £1.0M - £1.5M monthly (holiday surge)
- December drop: -57.6% MoM (expected post-holiday normalization)

**3-Month Forecast (Jan - Mar 2012):**
| Month | Predicted Revenue | Expected Range |
|-------|------------------|----------------|
| Jan 2012 | £850K | £750K - £950K |
| Feb 2012 | £900K | £800K - £1.0M |
| Mar 2012 | £950K | £850K - £1.05M |

**Forecast Insights:**
- Expected stabilization around £850K-£950K monthly
- Moderate growth trajectory (5-7% MoM)
- Revenue should recover from December dip within 1-2 months

---

## 📊 Power BI Dashboard

### Dashboard Overview

**4-Page Interactive Dashboard with drill-through capabilities and dynamic filtering.**

#### Page 1: Executive KPI Overview

![Executive Dashboard](screenshots/executive.png)

**Key Metrics:**
-  Total Revenue: £10.6M
-  Total Customers: 4,339
-  Repeat Rate: 65.6%
-  Average Order Value: £533
-  Total Orders: 20K

**Visualizations:**
- Monthly revenue trend (seasonality visible)
- Revenue by country (UK dominates at 85%)
- Revenue distribution insights

---

#### Page 2: Customer Segmentation (RFM)

![RFM Segmentation](screenshots/segmentation.png)

**Visualizations:**

- Customer distribution by segment
- Revenue contribution by segment
- Average revenue per segment

**Key Insight Box:**
> "Revenue is highly concentrated among Champion customers, indicating strong high-value customer dependency. Top 22% drive 54% of revenue at £6K per customer."

---

#### Page 3: Cohort Retention Analysis

![Cohort Retention](screenshots/retention.png)


**Visualizations:**

- Cohort Retention Matrix - Heatmap showing retention % over 13 months
- Retention Trend Line - Visual showing stabilization around 23%
- Color-coded cells (blue gradient: darker = higher retention)

**Key Insight Box:**
> "Retention stabilizes around 23% after Month 2, reflecting consistent repeat purchasing behavior. 70% of customers don't return after first purchase - biggest improvement opportunity."

---

#### Page 4: Revenue Forecast & Trend Analysis

![Forecast Analysis](screenshots/forecast.png)

**Visualizations:**
- **Revenue Forecast (Next 3 Months):** With confidence interval
- **Actual vs 3-Month Moving Average:** Trend smoothing
- Month‑over‑month growth KPI

**Key Metrics:**
- Last Month Revenue Growth: **-57.6%** MoM (seasonal normalization)
- 3-Month Moving Average: £1.1M (underlying trend)

**Key Insight Box:**
> "Revenue demonstrates strong Q4 seasonality with significant November peak. The 3-month moving average confirms underlying upward momentum. Forecast indicates stabilization following December dip, with moderate growth expected in next quarter."

---

# Key Business Insights

- Revenue peaked in **November**, indicating strong seasonal demand.
- **Champion customers contribute the majority of revenue**.
- Customer retention stabilizes around **23% after the second month**.
- Forecast suggests **short‑term stabilization following December's revenue drop**.

---

## Business Recommendations

### Immediate Actions (Month 1-3)

#### 1. Prioritize Champion Retention
**Objective:** Protect the 54% revenue base from 957 Champions

**Actions:**
- Implement VIP loyalty program (early access, exclusive discounts)
- Assign dedicated account managers for top 100 Champions (£25K+ LTV)
- Quarterly business reviews with top 50 accounts
- Create Champion-only product launches

**Expected Impact:** Reduce Champion churn from 5% to 3% → **£250K annual revenue protected**

---

#### 2. Win-Back At-Risk Customers
**Objective:** Re-engage 643 At-Risk customers (£800K at risk)

**Actions:**
- Trigger win-back email campaign within 14 days of declining activity
- Offer 15-20% "We Miss You" discount
- Personalized product recommendations based on past purchases
- Survey to understand declining engagement reasons

**Expected Impact:** Recover 30% of At-Risk customers → **£240K additional revenue**

---

#### 3. Improve First-to-Second Purchase Conversion
**Objective:** Reduce 70% Month 1 churn to 60%

**Actions:**
- **Day 1:** Thank you email with order confirmation
- **Day 3:** Product care tips / usage guide
- **Day 7:** "Complete Your Collection" with 10% discount
- **Day 14:** Customer satisfaction survey + incentive for next purchase
- **Day 21:** Abandoned browse reminder (if no second purchase)

**Expected Impact:** +10% Month 2 retention → **£500K+ additional annual revenue**

---

### Medium-Term Initiatives (Month 4-12)

#### 4. Segment-Specific Marketing

| Segment | Strategy | Budget Allocation |
|---------|----------|------------------|
| **Champions** | VIP Program, Referral Incentives | 40% |
| **Loyal** | Loyalty Rewards, Cross-sell | 30% |
| **At Risk** | Win-back Campaigns | 20% |
| **Potential** | Frequency Boosters, Education | 10% |
| **Lost** | Minimal Investment | 0% |

---

#### 5. International Expansion
**Current State:** 85% revenue from UK, 15% from 37 countries

**Opportunity:**
- Test markets: Germany, France, Netherlands (high GDP, cultural fit)
- Localize website and payment methods
- Partner with local influencers for market entry

**Expected Impact:** Grow international revenue from 15% to 25% → **£1M+ incremental revenue**

---

### Challenges & Solutions
❌ **Challenge:** 24% missing Customer IDs  
✅ **Solution:** Categorized as guest checkouts, analyzed separately  

❌ **Challenge:** Negative quantities and cancellations  
✅ **Solution:** Created filtered views for clean transactional analysis  

❌ **Challenge:** Seasonality impacting forecasts  
✅ **Solution:** Used moving averages and ARIMA to account for patterns  

---
# Author

**Tejasvi Bhavsar**  
Data Analyst | Python | SQL | Power BI  

🔗 GitHub: https://github.com/tejasvi-insights  
🔗 LinkedIn: http://linkedin.com/in/tejasvi-bhavsar-57429b135

---

*Last Updated: March 2026*
