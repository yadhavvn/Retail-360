# Retail 360° — Business Intelligence & Customer Analytics Dashboard

An end-to-end Data Analytics and Business Intelligence project using Python, SQL Server and Power BI to explore retail sales performance, product trends, customer behaviour and geographical sales patterns.

[![Python](https://img.shields.io/badge/Python-Data%20Cleaning-blue)](https://www.python.org/)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-Database-red)](https://www.microsoft.com/en-us/sql-server)
[![Power BI](https://img.shields.io/badge/Power%20BI-Visualization-yellow)](https://powerbi.microsoft.com/)

---

## Project Overview

Retail 360° transforms raw retail transaction data into meaningful business insights through data cleaning, exploratory analysis, SQL querying and interactive Power BI dashboards.

The project follows an end-to-end analytics workflow, starting with Python-based data preprocessing, continuing with SQL Server analysis and ending with an interactive four-page Power BI report.

## Project Objectives

- Analyse overall retail sales performance.
- Identify top-performing products.
- Understand customer purchasing behaviour.
- Explore customer segmentation.
- Analyse country-wise revenue.
- Identify monthly and yearly sales trends.
- Develop interactive dashboards for business reporting.

## Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Jupyter Notebook | Analysis and development |
| SQL Server | Data storage and querying |
| SQL | Data analysis and analytical views |
| Power BI | Interactive dashboards |
| DAX | Measures and calculated columns |

## Dataset

**Online Retail II — UCI Machine Learning Repository**

The dataset contains transactions from a UK-based online retailer between December 2009 and December 2011.

- Original records: 1,067,371
- Original columns: 8
- Format: Excel (.xlsx)
- Source: UCI Machine Learning Repository

### Download the Raw Dataset

**Direct Download:**

[Download Online Retail II Dataset (.zip)](https://archive.ics.uci.edu/static/public/502/online+retail+ii.zip)

**Official Dataset Page:**

https://archive.ics.uci.edu/dataset/502/online+retail+ii

After downloading, extract `online_retail_II.xlsx` and place it in the working directory expected by the Python notebook.

The raw dataset is not included in this repository. Download it directly from UCI.

## Project Workflow

### 1. Data Collection

Obtained the Online Retail II dataset from the UCI Machine Learning Repository.

### 2. Data Cleaning and Preprocessing — Python

Used Python, Pandas and NumPy to:

- Load and combine the two Excel worksheets.
- Inspect missing values and duplicate records.
- Examine negative quantities and invalid prices.
- Identify cancelled invoices and returns.
- Correct column names and data types.
- Create transaction classification flags.
- Calculate revenue-related columns.
- Export the processed dataset for further analysis.

### 3. SQL Server

Imported the processed data into SQL Server and performed:

- Database and table creation.
- Data quality checks.
- Data type validation.
- Transaction and cancellation investigations.
- Monthly sales analysis.
- Product performance analysis.
- Customer sales analysis.
- Country-wise sales analysis.
- Customer segmentation.
- Creation of analytical SQL views.

### 4. Power BI

Connected Power BI to SQL Server and developed an interactive report using:

- DAX measures and calculated columns.
- Data modelling and relationships.
- KPI cards.
- Interactive charts.
- Slicers and filters.
- Page navigation.
- Reset Filters functionality.

## Power BI Dashboard

The report contains four interactive dashboard pages.

### 1. Executive Overview

- Total Revenue
- Total Orders
- Total Customers
- Total Quantity
- Monthly Revenue Trend
- Revenue by Country
- Top 10 Products by Revenue
- Customer Distribution by Segment

### 2. Sales Analysis

- Yearly Revenue
- Orders by Month
- Revenue by Country
- Quantity by Month
- Average Order Value

### 3. Product Analysis

- Top 10 Products by Revenue
- Top 10 Products by Quantity
- Bottom 10 Products by Revenue
- Top 10 Products by Orders
- Product Revenue Distribution

### 4. Customer Analysis

- Total Customers
- Total Orders
- Total Revenue
- Average Order Value
- Customer Distribution by Segment
- Top 10 Customers by Revenue
- Revenue by Customer Segment
- Customers by Country
- Top 10 Customers by Orders

### Interactive Features

- Page navigation.
- Year, month, country and product slicers.
- Synchronized slicers across report pages.
- Reset Filters buttons.
- KPI cards and interactive visualisations.

## Dashboard Screenshots

### Executive Overview

![Executive Overview](Screenshots/Executive_Overview.png)

### Sales Analysis

![Sales Analysis](Screenshots/Sales_Analysis.png)

### Product Analysis

![Product Analysis](Screenshots/Product_Analysis.png)

### Customer Analysis

![Customer Analysis](Screenshots/Customer_Analysis.png)

## SQL Analysis

The `SQL_Queries` folder contains 10 SQL scripts covering the project's database preparation, data validation, transaction investigations and analytical queries.

The analysis covers:

- Data quality and validation.
- Invoice and cancellation investigations.
- Monthly sales performance.
- Country-wise sales performance.
- Product performance.
- Customer sales analysis.
- Customer segmentation.
- Analytical SQL view creation.

## Repository Structure

```text
Retail-360/
│
├── Power_BI/
│   └── Retail_360.pbix
│
├── Python_Notebook/
│   └── retail_data_cleaning.ipynb
│
├── README/
│   └── README.md
│
├── SQL_Queries/
│   ├── SQLQuery1.sql
│   ├── SQLQuery2.sql
│   ├── SQLQuery3.sql
│   ├── SQLQuery4.sql
│   ├── SQLQuery5.sql
│   ├── SQLQuery6.sql
│   ├── SQLQuery7.sql
│   ├── SQLQuery8.sql
│   ├── SQLQuery9.sql
│   └── SQLQuery10.sql
│
└── Screenshots/
    ├── Customer_Analysis.png
    ├── Executive_Overview.png
    ├── Product_Analysis.png
    └── Sales_Analysis.png
```

## How to Run the Project

1. Download or clone this repository.
2. Download the raw Online Retail II dataset from the UCI link above.
3. Extract `online_retail_II.xlsx`.
4. Place the Excel file in the working directory expected by the Python notebook.
5. Open `retail_data_cleaning.ipynb` using Jupyter Notebook.
6. Install the required Python libraries: Pandas, NumPy, Matplotlib and openpyxl.
7. Execute the notebook to clean and preprocess the dataset.
8. Import the processed CSV into SQL Server.
9. Create the `Retail_360` database and execute the SQL scripts.
10. Open `Retail_360.pbix` in Power BI Desktop and configure the SQL Server connection for your environment.

## Data Considerations

- The dataset contains cancelled transactions, returns and missing customer IDs.
- Transaction classification flags were created during preprocessing.
- Cancellation and reversal matching is not fully reconciled. Revenue figures should therefore be treated as provisional rather than fully reconciled net sales.
- Product cost information is unavailable, so profit and profit-margin calculations are not included.
- December 2011 contains data only through December 9.

## Key Skills Demonstrated

- Data Cleaning and Preprocessing
- Exploratory Data Analysis
- Python and Pandas
- SQL Queries and Data Analysis
- SQL Server
- Data Validation
- Data Modelling
- DAX
- Power BI Dashboard Development
- Business Intelligence Reporting
- Customer Analytics

---

**Project:** Retail 360°  
**Domain:** Retail Analytics & Business Intelligence  
**Tools:** Python | SQL Server | Power BI  
**Project Type:** Personal Data Analytics Portfolio Project

**GitHub Repository:** https://github.com/yadhavvn/Retail-360
