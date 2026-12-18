# 🧸 Maven Fuzzy Factory | End-to-End E-Commerce Analytics Project

## 📌 Project Overview

This project is an end-to-end **E-Commerce Analytics** solution built for **Maven Fuzzy Factory**, an online toy store where customers browse and buy products through the company website. It was developed using **Excel, SQL, Python, and Power BI**, and demonstrates the complete data analytics lifecycle: from raw CSV inspection and SQL-based analysis to Python data cleaning, exploratory data analysis (EDA), and an interactive Power BI dashboard.

The objective is to analyze website traffic, sales performance, customer behavior, and product performance to generate actionable business insights that support data-driven decision-making.

---

# 🎯 Business Objectives

This project aims to answer the following business questions:

- How much revenue and profit does the business generate?
- How have sessions, orders, and revenue grown over time?
- Which traffic sources and marketing campaigns drive the most sales?
- Which products perform the best, and which have the highest refund rates?
- How do desktop and mobile users compare in conversion rate?
- Which website pages lose the most customers in the buying journey?
- How many customers are repeat visitors and repeat buyers?

---

# 🛠️ Tools & Technologies

| Tool | Purpose |
|------|----------|
| Excel | Initial Data Inspection & Missing Value Checks |
| Postgresql | Data Validation & Business Analysis |
| Python (Pandas) | Data Cleaning & Feature Engineering |
| Matplotlib | Exploratory Data Analysis |
| Seaborn | Statistical Visualization |
| Power BI | Interactive Dashboard & Reporting |

---

# 📂 Dataset Information

The dataset contains the website and order data of the Maven Fuzzy Factory toy store, provided as multiple CSV files.

### Dataset includes

- Website Sessions
- Website Pageviews
- Orders
- Order Items
- Order Item Refunds
- Products

### Tables

| Table | Description |
|-------|-------------|
| website_sessions | Every website visit, with traffic source, campaign, device type, and repeat-session flag |
| website_pageviews | Pages viewed within each session |
| orders | Customer orders with items purchased, price, and cost |
| order_items | Individual products within each order |
| order_item_refunds | Refunded order items and refund amounts |
| products | Product catalog |

### Important Columns

- website_session_id
- created_at
- user_id
- is_repeat_session
- utm_source
- utm_campaign
- device_type
- pageview_url
- order_id
- primary_product_id
- items_purchased
- price_usd
- cogs_usd
- refund_amount_usd

> 📎 Source: Maven Analytics, Fuzzy Factory dataset.

---

# 🚀 Project Workflow

```
Raw CSV Files
        │
        ▼
Data Inspection (Excel)
        │
        ▼
SQL Data Validation & Business Analysis
        │
        ▼
Python Data Cleaning 
        │
        ▼
Exploratory Data Analysis (EDA)
        │
        ▼
Power BI Dashboard
        │
        ▼
Business Insights
```

---

# 📊 Excel Data Inspection

Before any analysis, each CSV file was opened in **Excel** to understand the structure of the data and check its quality.

## Excel Tasks Performed

- Reviewed columns, data types, and table structure
- Identified relationships between tables (sessions → pageviews → orders → items → refunds)
- Checked for missing values and blank cells
- Looked for inconsistent or unusual values
---

# 🗄️ SQL Data Analysis

The  CSV files were imported into **Postgresql**, where data validation and business analysis were performed.

## SQL Tasks Performed

### Data Validation

- Imported all tables into Postgresql
- Verified data types
- Converted created_at to DATE/DATETIME format
- Checked duplicate records
- Validated NULL values
- Verified relationships between tables using keys

### Business Analysis

### Sales Analysis

- Total Revenue
- Total Profit
- Total Orders
- Monthly Revenue
- Monthly Profit
- Yearly Revenue
- Average Order Value

### Traffic & Marketing Analysis

- Sessions by Traffic Source
- Sessions by Campaign
- Conversion Rate by Channel
- Conversion Rate by Device Type
- Repeat vs New Sessions

### Product Analysis

- Revenue by Product
- Profit by Product
- Product Sales Trend
- Cross-sell Analysis
- Refund Rate by Product

### Website Funnel Analysis

- Pageview Analysis
- Landing Page Performance
- Conversion Funnel Drop-off

---

# 📚 SQL Concepts Used

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- JOINS
- Aggregate Functions
- CASE WHEN
- CTEs
- Subqueries
- Window Functions
- Views

---

# 🧹 Python Data Cleaning

After SQL analysis, the data was imported into Python for cleaning and deeper exploration.

## Cleaning Tasks

- Removed duplicate records
- Checked and handled missing values
- Corrected data types
- Feature Engineering
- Extracted Month, Quarter & Year
- Created Profit and Profit Margin
- Created Conversion Rate fields
- Data validation

---

# 📈 Exploratory Data Analysis (EDA)

Performed EDA using **Matplotlib** and **Seaborn**.

## Visualizations

- Monthly Sessions Trend
- Monthly Orders Trend
- Monthly Revenue Trend
- Monthly Profit Trend
- Sessions by Traffic Source
- Conversion Rate by Device Type
- Revenue by Product
- Profit by Product
- Refund Rate by Product
- Scatter Plot

---

# 📐 Power BI Data Modeling & DAX

After importing the data into Power BI, a data model was created to build interactive dashboards and business KPIs.

## Data Modeling

- Imported cleaned data into Power BI
- Created relationships between tables
- Validated data types
- Configured column formatting
- Created calculated measures using DAX

---

## DAX Measures Created

### Sales Metrics

- Total Revenue
- Total Profit
- Total Orders
- Total Items Sold
- Average Order Value
- Average Profit per Order

### Traffic Metrics

- Total Sessions
- Conversion Rate
- Repeat Session Rate
- Orders per Session
- Revenue per Session

### Product Metrics

- Revenue by Product
- Profit by Product
- Total Refunds
- Refund Rate

### Business Calculations

- Revenue by Year
- Revenue by Month
- Monthly Profit
- Revenue by Traffic Source
- Revenue by Device Type

---

## Power BI Features Used

- DAX Measures
- Calculated Columns
- KPI Cards
- Slicers
- Line Charts
- Bar Charts
- Column Charts
- Donut Charts
- Matrix/Table Visual
- Navigation Buttons
- Reset Filter Button
- Custom Theme & Formatting

---

## Dashboard Pages

### Executive Summary

Provides an overview of business performance through KPIs and high-level trends.

### Traffic & Marketing Analysis

Analyzes sessions, conversion rates, and revenue across traffic sources, campaigns, and device types.

### Product Analysis

Evaluates product performance using revenue, profit, items sold, and refund rates.

### Customer Analysis

Examines customer journey through website pages and identifies where users drop off.

---

# 💡 Key Business Insights

- Total revenue reached 1.94 Million
- Revenue grew by 163% from 2012 to 2015
- gsearch is the highest-performing traffic source
- Desktop Sessions convert from 69.8% compared to 30.2% on mobile
- The orginal mr.fuzzy toy generates the highest revenue
- The orginal mr.fuzzy toy has the highest refund 
- 3.74% orders placed by repeated Customers
- Total Refund rate is 4%


---

# 📸 Dashboard Preview

## Executive Summary

![Executive Summary](Dashboard_Images/executive_summary.png)

## Traffic & Marketing Analysis

![Marketing Analysis](Dashboard_Images/Marketing_analysis.png)

## Product Analysis

![Product Analysis](Dashboard_Images/product_analysis.png)

## Website Funnel Analysis

![Customer Analysis](Dashboard_Images/customer_analysis.png)

---

# 📁 Project Structure

```
Maven-Fuzzy-Factory/
│
├── Dataset/
│   ├── website_sessions.csv
│   ├── website_pageviews.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── order_item_refunds.csv
│   └── products.csv
│
├── SQL/
│   └── Queries.sql
    └──Modify_Tables.sql
    └──Tables.sql
│
├── Python/
│   └── Maven.ipynb

│
├── PowerBI/
│   ├── Maven.pbix
│   └── Maven.pdf
│
├── Dashboard_Images/
│   ├── executive_summary.png
│   ├── Marketing_analysis.png
│   ├── product_analysis.png
│   └── customer_analysis.png
│
├── README.md


```

---

# 🎯 Skills Demonstrated

### Excel

- Data Inspection
- Missing Value Checks
- Understanding Data Structure

### SQL

- Data Validation
- Business Analysis
- Joins & CTEs
- Views
- Window Functions
- Aggregate Functions

### Python

- Pandas
- Data Cleaning
- Feature Engineering
- Exploratory Data Analysis

### Power BI

- Data Modeling
- DAX Measures
- Interactive Dashboards
- KPI Cards
- Slicers
- Navigation Buttons
- Business Insights

---


# 👨‍💻 Author

Awet Brhane Alemayohu

### Connect with me

- LinkedIn: https://www.linkedin.com/in/awet-alemayohu
- GitHub: https://github.com/AwetBrzaf

---

⭐ If you found this project useful, feel free to star the repository!
