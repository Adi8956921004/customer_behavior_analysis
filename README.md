# Customer Shopping Behavior Analysis

An end-to-end data analytics project that explores customer shopping patterns using **Python, Pandas, PostgreSQL, SQL, and Power BI**. The project focuses on data cleaning, exploratory data analysis, advanced SQL-based business analysis, and interactive dashboard development to identify purchasing patterns and generate actionable business insights.

## Project Overview

Understanding customer purchasing behavior helps businesses make better decisions about product strategy, customer engagement, discount campaigns, and sales planning.

In this project, I analyzed a customer shopping behavior dataset containing **3,900 records and 18 original attributes**. I performed data cleaning and exploratory analysis using Python, stored the processed data in PostgreSQL, conducted business-oriented and advanced SQL analysis, and developed an interactive Power BI dashboard.

The objective was to transform raw customer data into meaningful insights that can support data-driven business decisions.

## Tech Stack

| Technology | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical operations |
| Matplotlib / Seaborn | Exploratory data visualization |
| PostgreSQL | Relational database management |
| SQL | Business analysis and data querying |
| Power BI | Interactive dashboard and visualization |
| SQLAlchemy | Database connectivity |
| Psycopg2 | PostgreSQL connection from Python |

## Project Workflow

1. **Data Understanding:** Examined the dataset structure, attributes, data types, and data quality.
2. **Data Cleaning:** Handled missing values, checked duplicates, and standardized column names.
3. **Feature Engineering:** Created age groups and approximate purchase frequency intervals.
4. **Exploratory Data Analysis:** Analyzed customer demographics, product categories, purchase amounts, discounts, and shopping patterns.
5. **Database Integration:** Connected Python with PostgreSQL and imported the cleaned dataset.
6. **SQL Analysis:** Wrote business-focused SQL queries, including advanced analysis using CTEs, subqueries, aggregations, and window functions.
7. **Dashboard Development:** Built an interactive Power BI dashboard to present key findings.

## Dataset Description

The dataset contains **3,900 customer records** with information about:

- Customer demographics: Age and Gender
- Purchase details: Item Purchased, Category, Purchase Amount
- Shopping preferences: Size, Color, Season
- Customer feedback: Review Rating
- Customer engagement: Subscription Status, Previous Purchases
- Purchase preferences: Shipping Type, Payment Method, Frequency of Purchases
- Promotional information: Discount Applied and Promo Code Used

### Data Cleaning and Preprocessing

The following operations were performed:

- Checked the dataset for missing values and duplicate records.
- Identified 37 missing values in the `Review Rating` column.
- Imputed missing review ratings using the median rating of the corresponding product category.
- Renamed columns using consistent `snake_case` naming conventions.
- Created customer age groups using quantile-based binning.
- Converted purchase frequency categories into approximate day intervals.
- Removed the `promo_code_used` column from the final cleaned dataset.

**Final cleaned dataset:** 3,900 records and 19 columns.

## Exploratory Data Analysis

Exploratory analysis was performed to understand customer demographics, purchase patterns, product category performance, and discount behavior.

### Key Findings

**1. Overall Purchase Analysis**

- Total recorded purchase amount: **$233,081**
- Average purchase amount: **$59.76**
- Median purchase amount: **$60**

**2. Category Analysis**

| Category | Records | Recorded Purchase Amount |
|---|---:|---:|
| Clothing | 1,737 | $104,264 |
| Accessories | 1,240 | $74,200 |
| Footwear | 599 | $36,093 |
| Outerwear | 324 | $18,524 |

Clothing represents the largest share of recorded purchase amounts, followed by Accessories.

**3. Discount Analysis**

- Records without discounts: 2,223
- Records with discounts: 1,677
- Average purchase amount without discounts: $60.13
- Average purchase amount with discounts: $59.28

The average purchase amount was slightly higher among records without discounts. This is an observed association and does not establish that discounts caused lower spending.

**4. Seasonal Analysis**

Clothing purchase records were relatively consistent across Fall, Spring, Summer, and Winter, suggesting no major seasonal concentration in this dataset.

**5. Customer Demographics**

Analyzed customer age groups and gender-based purchasing patterns to understand differences in recorded purchase amounts and product preferences.

## PostgreSQL Database Integration

The cleaned dataset was imported into PostgreSQL using Python and SQLAlchemy.

**Database:** `customer_behavior`  
**Table:** `customer`

Example database connection and data loading:

```python
from sqlalchemy import create_engine

engine = create_engine(
    "postgresql+psycopg2://username:password@localhost:5432/customer_behavior"
)

df_clean.to_sql(
    name="customer",
    con=engine,
    if_exists="replace",
    index=False
)
```

The imported data was validated using SQL queries to verify the record count and inspect the table contents.

## SQL Business Analysis

SQL was used to answer business-oriented questions and investigate customer shopping behavior.

### Business Questions

1. What is the total recorded purchase amount generated by male and female customers?
2. Which customers used a discount but still spent more than the overall average purchase amount?
3. Which five products have the highest average review ratings?
4. How do average purchase amounts compare between Standard and Express shipping?
5. Do subscribed customers have higher average spending and total recorded purchase amounts?
6. Which five products have the highest percentage of records with discounts?
7. How can customers be segmented into New, Returning, and Loyal groups based on previous purchases?
8. What are the top three most frequently recorded products within each category?
9. How does subscription status compare between repeat buyers and non-repeat buyers?
10. What is the recorded purchase amount across different customer age groups?

### Advanced SQL Analysis

Beyond the primary business questions, additional SQL analysis was performed to explore customer behavior in greater depth.

SQL concepts and techniques used include:

- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`
- Conditional logic: `CASE WHEN`
- Common Table Expressions (CTEs)
- Subqueries
- Window functions
- `ROW_NUMBER()`
- `PARTITION BY`
- Grouping and filtering
- Percentage-based calculations
- Category-wise and customer-segment comparisons

These techniques helped investigate patterns across product categories, customer demographics, discount usage, and purchasing behavior.

## Power BI Dashboard

An interactive Power BI dashboard was developed to communicate the analysis results.

### Dashboard Highlights

- Customer distribution by subscription status
- Recorded purchase amount by product category
- Sales distribution across product categories
- Recorded purchase amount by customer age group
- Sales distribution across customer age groups

### Interactive Filters

Users can explore the dashboard using the following slicers:

- Subscription Status
- Gender
- Category
- Shipping Type

The dashboard provides an interactive way to explore customer segments and compare purchasing patterns.

## Business Recommendations

Based on the observed patterns, the following recommendations can be considered:

1. **Focus on Clothing and Accessories:** These categories account for the largest portions of recorded purchase amounts and may deserve closer attention in product planning.
2. **Evaluate Discount Effectiveness:** Compare discounted and non-discounted customer segments before expanding promotional campaigns.
3. **Understand Customer Segments:** Use previous purchase behavior to develop different engagement strategies for new, returning, and loyal customers.
4. **Review Subscription Engagement:** Investigate differences between subscribed and non-subscribed customer segments to identify opportunities for improving subscription adoption.
5. **Analyze Seasonal Preferences:** Examine category-level seasonal patterns to support inventory and promotional planning.
6. **Improve Customer Experience:** Use review ratings and purchasing patterns to identify products or customer segments that may need further investigation.

These are data-driven recommendations for further investigation, not proof of causal relationships.

## Project Structure

```text
customer-shopping-behavior-analysis/
│
├── data/
│   └── customer_shopping_behavior.csv
│
├── notebooks/
│   └── customer_behavior_analysis.ipynb
│
├── sql/
│   └── customer_behavior_sql_queries.sql
│
├── dashboard/
│   └── Customer behavior dashboard.pbix
│
├── reports/
│   └── Customer_Shopping_Behavior_Analysis_Report.docx
│
└── README.md
```

*Note: Adjust folder and file names to match the actual files in your GitHub repository.*

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/customer-shopping-behavior-analysis.git
```

```bash
cd customer-shopping-behavior-analysis
```

### 2. Install Required Python Libraries

```bash
pip install pandas numpy matplotlib seaborn sqlalchemy psycopg2-binary jupyter
```

### 3. Run the Jupyter Notebook

```bash
jupyter notebook
```

Open the analysis notebook and execute the cells to perform data cleaning and exploratory data analysis.

### 4. Configure PostgreSQL

- Install and start PostgreSQL.
- Create a database named `customer_behavior`.
- Update the database connection string with your PostgreSQL credentials.
- Execute the notebook's database integration section to import the cleaned data.

### 5. Execute SQL Queries

Open the SQL file in PostgreSQL using pgAdmin or another SQL client and execute the queries against the `customer` table.

### 6. Open the Power BI Dashboard

Open the `.pbix` file using Power BI Desktop to explore the interactive dashboard.

## Project Limitations

- The dataset contains one record per customer rather than transaction-level purchase history.
- No transaction date or order ID is available.
- Purchase frequency intervals are approximate mappings based on categorical values.
- Recorded purchase amounts should not be interpreted as verified business revenue.
- The analysis identifies associations and patterns but does not establish causation.
- Inventory levels, customer acquisition costs, and profit margins are not available.

These limitations are important when interpreting the findings and making business recommendations.

## Key Learnings

Through this project, I gained practical experience in:

- Cleaning and preparing real-world structured datasets.
- Performing exploratory data analysis using Python.
- Handling missing values using category-wise statistical imputation.
- Connecting Python applications with PostgreSQL.
- Writing business-oriented SQL queries.
- Applying CTEs, subqueries, and window functions.
- Building interactive dashboards in Power BI.
- Translating analytical findings into business recommendations.
- Documenting an end-to-end data analytics workflow.

## Author

**Aditya Shendge**  
Computer Engineering Student | Aspiring Data Analyst

- GitHub: [Your GitHub Profile](https://github.com/your-username)
- LinkedIn: [Your LinkedIn Profile](https://www.linkedin.com/)

---

If you find this project useful, feel free to explore the repository and share your feedback.

**Tools:** Python | Pandas | PostgreSQL | SQL | Power BI
<img width="464" height="249" alt="Dashboard" src="https://github.com/user-attachments/assets/ec65ce2f-f01d-4654-8316-a983deca87a4" />
