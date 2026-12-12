# Week 2: Sales Data Quality & Cleaning

## Project Overview

As part of the Data Analyst Career Accelerator (DACA), our team conducted a data quality assessment of UrbanStyle's database, focusing on sales, customers, products, and cross-table validation.

## My Role

**Role A — Sales Data Quality & Cleaning**

My responsibility was to identify, assess, and resolve data quality issues within the sales table and explain their potential impact on business metrics.

## My Contribution

- Created a separate test table to perform data cleaning without modifying the original dataset.
- Identified duplicate invoice IDs and calculated the number of duplicate rows.
- Checked critical fields for missing values and validated transaction dates.
- Distinguished potential data quality errors from legitimate business cases, such as guest purchases.
- Removed duplicate invoice records while retaining one record per invoice ID.
- Validated the results by comparing row counts before and after cleaning.
- Presented the findings, their business implications, and recommendations.

## Findings and Recommendations

| Metric | Result |
|---|---:|
| Original rows | 15,234 |
| Invoice IDs with duplicates | 4,013 |
| Duplicate rows removed | 5,116 |
| Duplicate row percentage | 33.6% |
| Missing customer IDs | 1,487 |
| Missing sale dates | 0 |
| Missing total prices | 0 |
| Invalid dates | 0 |
| Rows after cleaning | 10,118 |

The main recommendation was to prioritise invoice deduplication, as duplicate records represented more than a third of the original dataset and could significantly inflate revenue, order volume, and other business metrics.

Missing customer IDs were interpreted as guest purchases and should not be automatically treated as data errors.

## My SQL Script

[View my sales data validation and cleaning script](https://github.com/andri-klymchuk/daca-portfolio/blob/main/portfolio/week-2/team/week2_sales_cleaning.sql)

## Team's Shared Work

[View the complete team analysis](https://github.com/martin-chizhov/urbanstyle-marketing-data/tree/main/portfolio/week-2)
