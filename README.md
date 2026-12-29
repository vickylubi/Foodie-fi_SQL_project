# Foodie-Fi: Subscription Analysis with SQL

How do customers of a subscription service move from free trial to paid plan, upgrade or cancel? I used PostgreSQL to answer nine business questions about Foodie-Fi, a fictional food streaming service with 1,000 customers.

The data and questions come from [Case Study #3 of the 8 Week SQL Challenge](https://8weeksqlchallenge.com/case-study-3/) by Danny Ma. The queries are my own.

## Key findings

- **Most customers stay after the free trial.** 90.8% moved to a paid plan, and 9% cancelled right after the trial.
- **Many cancel later.** In total, 30.7% of customers churned, so about 70% of cancellations happened after customers had started paying.
- **Annual upgrades take time.** Customers who chose the annual plan did so about 105 days after joining, on average.

## Results

| Question | Answer |
|---|---|
| Total customers | 1,000 |
| New trials per month (2020) | 68 (February) to 94 (March) |
| Customers who churned | 307 (30.7%) |
| Churned straight after the trial | 92 (9%) |
| Continued to a paid plan after the trial | 908 (90.8%) |
| Upgraded to an annual plan in 2020 | 195 |
| Average time to an annual plan | 104.62 days |

**Customers by plan on December 31, 2020**

| Plan | Customers | Share |
|---|---|---|
| Pro monthly | 326 | 32.6% |
| Churned | 236 | 23.6% |
| Basic monthly | 224 | 22.4% |
| Pro annual | 195 | 19.5% |
| Trial | 19 | 1.9% |

**Plan changes after 2020**

| Plan | Events |
|---|---|
| Churn | 71 |
| Pro annual | 63 |
| Pro monthly | 60 |
| Basic monthly | 8 |

## SQL skills used

- CTEs
- Window functions: `ROW_NUMBER`, `LEAD`, `SUM() OVER`
- Joins and aggregations
- Date functions and date filtering

## Files

| File | Contents |
|---|---|
| [foodie-fi.sql](foodie-fi.sql) | All the queries, with each question above its query |
| [foodie-fi_schema.rtf](foodie-fi_schema.rtf) | Code that creates the tables and adds the data |

## How to run

1. Open `foodie-fi_schema.rtf` in a text editor, copy the code and run it in PostgreSQL
2. Run the queries in `foodie-fi.sql`
