# NovaTrust Bank | End-to-End Banking Data Analysis

Project Overview

This project presents an end-to-end banking data analysis undertaken to evaluate the operational and financial performance of NovaTrust Bank. The analysis focuses on transforming raw banking data into meaningful business insights that can support management decision-making, improve operational efficiency, and provide a clearer understanding of customer and transaction performance.

The project combines Power Query, MySQL, SQL and Power BI to demonstrate the complete analytical process, from data preparation and exploratory analysis to data validation and interactive reporting.

Rather than focusing solely on presenting figures, the analysis explores important business questions relating to branch revenue performance, customer segmentation, banking product performance, monthly revenue trends, transaction outcomes, customer satisfaction and the financial implications of fee waivers.

Business Problem
Management lacks sufficient visibility into the factors influencing branch performance, customer profitability, product adoption, and overall revenue growth.
To identify the possible causes of these performance variations and recommend improvement opportunities, the Business Analyst must answer the following questions using the available data.


Project Objectives

The primary objectives of this project were to:

- Evaluate revenue contributions across the bank's branches.
- Identify customer segments contributing to overall revenue.
- Examine the performance of banking products using transaction data.
- Analyse monthly revenue patterns and identify changes over time.
- Investigate the relationship between fee waivers, transaction revenue and fees collected.
- Monitor transaction success rates and transaction status distribution.
- Assess average customer satisfaction.
- Develop an interactive Power BI dashboard to communicate key performance indicators and business insights.

Tools and Technologies

Tool| Application
Microsoft Excel| Initial dataset storage and inspection
Power Query| Data cleaning, preparation and transformation
MySQL Workbench| Exploratory Data Analysis and business querying
SQL| Data aggregation, filtering, JOINs, grouping and validation
Power BI| Interactive dashboard development and data visualization

Project Workflow

1. Data Understanding and Preparation

The project began with an examination of the raw banking dataset to understand its structure, available variables and suitability for analysis.

The dataset was prepared using Power Query, where the initial cleaning and transformation process was carried out.

Key activities included:

- Inspecting the available tables and their structures.
- Identifying data inconsistencies and formatting issues.
- Reviewing and correcting data types.
- Cleaning and transforming the raw records.
- Preparing the datasets for subsequent SQL analysis.

The objective of this stage was to establish a consistent and analysis-ready dataset before proceeding to exploratory analysis.

2. Exploratory Data Analysis Using MySQL

After data preparation, MySQL Workbench was used to perform Exploratory Data Analysis (EDA).

The analysis was structured around four major data areas:

- Customer Data: Used to investigate customer segments and their revenue contributions.
- Branch Data: Used to assess branch-level revenue performance.
- Product Data: Used to examine banking product performance.
- Transaction Data: Used to analyse revenue, transaction status, monthly trends, fees and customer satisfaction.

SQL was used to explore relationships between these tables and answer the business questions defined for the project.

3. SQL Business Analysis

The following business questions guided the SQL analysis.

Question 1: Branch Revenue Performance

Which branch generates the highest revenue, and how does branch performance compare across the bank?

The analysis involved joining branch and transaction records, aggregating transaction amounts by branch, and ranking branches according to their total revenue.

SQL concepts applied:

- INNER JOIN
- SUM()
- GROUP BY
- ORDER BY

Question 2: Customer Segment Contribution

Which customer segment contributes the most revenue, and which segments contribute the least?

Customer and transaction records were connected to investigate revenue contributions across customer segments.

SQL concepts applied:

- INNER JOIN
- SUM()
- GROUP BY
- ORDER BY

Question 3: Banking Product Performance

Which banking product records the highest transaction volume?

Product and transaction records were examined to understand product-level performance and identify the leading product.

SQL concepts applied:

- INNER JOIN
- SUM()
- GROUP BY
- ORDER BY
- LIMIT

Question 4: Monthly Revenue Trends

Is monthly revenue growing, stable or declining over time?

Transaction records were aggregated by month to examine revenue patterns and understand how the bank's revenue changes over the reporting period.

SQL concepts applied:

- SUM()
- AVG()
- GROUP BY
- ORDER BY

Question 5: Fee Waiver and Profitability Analysis

How do fee waivers affect profitability?

Transactions were grouped according to fee waiver status to examine transaction counts, transaction revenue and fees collected.

The analysis provides a basis for understanding how fee waiver practices relate to the bank's revenue and fee collection performance.

SQL concepts applied:

- COUNT()
- SUM()
- GROUP BY
- ORDER BY

4. Key Performance Indicator (KPI) Analysis

Beyond the five major business questions, additional SQL queries were developed to calculate and verify important banking performance indicators.

The KPIs included:

KPI| Purpose
Total Customers| Measures the number of customers represented in the dataset.
Total Revenue| Measures the total transaction amount recorded.
Transaction Success Rate| Measures the percentage of transactions completed successfully.
Transaction Status Distribution| Examines the proportion of successful and unsuccessful transaction outcomes by status.
Average Customer Satisfaction| Measures the average recorded customer satisfaction score.

These indicators provide a high-level view of customer activity, revenue performance, transaction outcomes and customer experience.

5. SQL Validation and Verification

Data validation was an important part of the analytical process.

After obtaining the SQL results, additional queries were executed to verify key performance indicators and check the consistency of the analytical outputs.

This stage focused on:

- Checking customer counts.
- Verifying total transaction revenue.
- Recalculating transaction success rates.
- Reviewing transaction status distributions.
- Validating average customer satisfaction scores.

The purpose was to improve confidence in the analytical results before moving into the visualization stage.

6. Power BI Dashboard Development

Following the SQL analysis and verification process, Power BI was used to develop an interactive dashboard for presenting the bank's performance.

The dashboard translates the analytical results into visual reports that allow users to examine different aspects of the bank's operations.

The dashboard covers:

Overall Performance

- Total Customers
- Total Revenue
- Transaction Success Rate
- Average Customer Satisfaction

Revenue Analysis

- Monthly Revenue Trends
- Revenue by Customer Segment
- Revenue by Banking Product
- Revenue by Branch

Operational Performance

- Profit and Fee Performance by Transaction Type
- Transaction Performance
- Branch-Level Performance

The dashboard provides a consolidated view of the bank's performance and makes it easier to explore the analytical results.

Key Business Areas Explored

The project provides an analytical framework for investigating the following areas:

1. Revenue Performance: Understanding how revenue is distributed across branches, customer segments and banking products.
2. Customer Analysis: Identifying the contribution of different customer segments to the bank's revenue.
3. Product Performance: Examining the performance of banking products through transaction records.
4. Revenue Trends: Understanding changes in monthly revenue over time.
5. Fee Management: Investigating fee waiver practices and their relationship with fee collection.
6. Transaction Efficiency: Monitoring successful and unsuccessful transaction outcomes.
7. Customer Experience: Examining customer satisfaction scores as an indicator of service experience.

Business Value and Recommendations

The analysis provides a foundation for management to make more informed decisions in the following areas:

- Branch Performance Management: Use branch-level revenue comparisons to identify high-performing branches and investigate opportunities for improving weaker-performing branches.
- Customer Relationship Management: Use customer segment analysis to understand revenue contributions and develop more targeted customer engagement strategies.
- Product Strategy: Evaluate product-level transaction performance to support product improvement and business development decisions.
- Revenue Monitoring: Monitor monthly revenue trends to identify significant changes and support financial planning.
- Fee Management: Review fee waiver practices alongside fee collection and transaction activity to assess their financial implications.
- Service Improvement: Use transaction success rates and customer satisfaction indicators to identify areas requiring operational attention.

These recommendations represent potential management actions informed by the analytical questions explored in the project. Specific policy decisions should be based on the verified results.

Project Files

The repository contains the following project materials:

File| Description
"NovaTrust_Bank_Dataset.xlsx"| Banking dataset used for the analysis.
"NOVA Analysis.sql"| SQL queries covering business analysis and KPI verification.
"NovaTrust_Bank_Presentation.pptx"| Project presentation and summary.
"Screenshot (26)_010759.png"| Project dashboard/visual reference.

Skills Demonstrated

Through this project, I demonstrated practical application of:

- Data cleaning and transformation.
- Exploratory Data Analysis (EDA).
- Relational data analysis.
- SQL querying and data aggregation.
- Data validation and KPI verification.
- Business problem-solving.
- Data visualization and dashboard development.
- Translating analytical results into business recommendations.

Conclusion

The NovaTrust Bank Performance Analysis project demonstrates how multiple data analytics tools can be integrated into a structured analytical workflow.

By combining Power Query for data preparation, MySQL for exploratory analysis and business querying, and Power BI for visualization, the project illustrates how raw banking records can be transformed into structured information for evaluating business performance.

The experience reinforced the importance of approaching data analysis from a business perspective: understanding the problem, preparing the data, asking relevant questions, validating results and communicating findings in a way that supports decision-making.

Project Focus: Banking Analytics | Business Intelligence | Data Analysis

Repository: "NovaTrust Bank Performance Analysis" (https://github.com/Gab-bit-ops/Novabank-Analysis-)
