
# Week 3 — Customers Without Purchases

## My Role
Role B — Identifying lost customers.

## Objective
Identify registered customers who have never made a purchase, analyse their geographic distribution and registration dates, and provide actionable marketing recommendations for Anna.

## Key Findings

- 599 customer records without any purchases were identified.
- These customers are distributed across all 12 cities.
- Registration dates range from 2020-01-02 to 2025-02-27.

### Top 3 Cities

| City | Customers without purchases |
|---|---:|
| Tallinn | 231 |
| Tartu | 133 |
| Pärnu | 70 |

### Registration Trends

| Month | Customers without purchases |
|---|---:|
| December 2024 | 53 |
| January 2025 | 53 |
| February 2025 | 47 |

These three months account for 25.5% of all identified records.

## Business Conclusion

We might want to consider the possibility that the most recent customers have not had enough time to make their first purchase, as these are the final three months of the dataset. Therefore, the observed increase does not necessarily indicate poor marketing performance.

To evaluate campaign effectiveness more accurately, UrbanStyle should compare first-purchase conversion rates within 30 days of registration, using customers with a complete observation period.

## Data Quality

150 duplicate customer records were previously identified among these customers. Excluding them would reduce the estimated number of customers without purchases to 449.

The geographic distribution and registration trends should be recalculated after deduplication.

## Recommendations

- Launch a targeted first-purchase email campaign.
- Offer first-purchase discounts and personalized product recommendations.
- Prioritize Tallinn, Tartu, and Pärnu, subject to validation after deduplication.
- Monitor first-purchase conversion rates.

## SQL Techniques

- LEFT JOIN
- NULL filtering
- COUNT and COUNT DISTINCT
- GROUP BY
- CASE WHEN
- Date-based aggregation

## Deliverables

- [SQL queries](https://github.com/andri-klymchuk/daca-portfolio/blob/main/portfolio/week-3/team/week3_role_b_lost_customers.sql)
- Results screenshots
- Business findings and recommendations
