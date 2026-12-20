# Retail Sales Reporting - Expected Output

## SQL query 1: top products

| product_id | product_name | revenue |
|---:|---|---:|
| 1 | Laptop | 2000.00 |
| 3 | Chair | 600.00 |
| 5 | Monitor | 600.00 |
| 4 | Book | 200.00 |
| 2 | Mouse | 100.00 |

## SQL query 2: month-wise sales

| sales_month | sales |
|---|---:|
| 2026-11-01 | 1300.00 |
| 2026-12-01 | 2200.00 |

## SQL query 3: customers with more than three orders

| customer_id | customer_name | order_count |
|---:|---|---:|
| 1 | Alice Smith | 4 |

## SQL query 4: average basket by city

| city | average_basket |
|---|---:|
| Chennai | 516.67 |
| Mumbai | 400.00 |

## SQL query 5: orders without payment

| order_id | customer_id | order_date |
|---:|---:|---|
| 1002 | 1 | 2026-12-01 |

## SQL query 6: customers with no orders

| customer_id | customer_name | city |
|---:|---|---|
| 4 | Dan Kumar | Pune |

## SQL query 7: category revenue share

| category | revenue | revenue_share_percent |
|---|---:|---:|
| Books | 200.00 | 5.71 |
| Electronics | 2700.00 | 77.14 |
| Home | 600.00 | 17.14 |

## SQL query 8: highest-sales day

| order_date | sales |
|---|---:|
| 2026-12-02 | 1400.00 |

## SQL query 9: customer-friendly output

| customer_output | days_since_signup |
|---|---:|
| ALICE SMITH \| 15 Nov 2026 \| $1,000.00 | 669 |

## SQL query 10: NULL aggregates by city

| city | joined_rows | order_count | payment_count | nonnull_payment_amounts | average_payment |
|---|---:|---:|---:|---:|---:|
| Chennai | 6 | 6 | 5 | 5 | 580.00 |
| Mumbai | 1 | 1 | 1 | 1 | 400.00 |
| Pune | 1 | 0 | 0 | 0 | NULL |

## MongoDB pipelines

Month-wise sales:

| month | sales |
|---|---:|
| 2026-11 | 1300 |
| 2026-12 | 2200 |

Top products:

| productId | productName | revenue |
|---:|---|---:|
| 1 | Laptop | 2000 |
| 3 | Chair | 600 |
| 5 | Monitor | 600 |
| 4 | Book | 200 |
| 2 | Mouse | 100 |

Average basket by city:

| city | averageBasket |
|---|---:|
| Chennai | 516.6666666666666 |
| Mumbai | 400 |
