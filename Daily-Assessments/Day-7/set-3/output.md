# Retail Returns and Refunds - Expected Output

## SQL query 1: products with return rate above 10 percent

| product_id | product_name | units_sold | units_returned | return_rate_percent |
|---:|---|---:|---:|---:|
| 1 | Kettle | 100 | 20 | 20.00 |
| 3 | Lamp | 20 | 4 | 20.00 |

## SQL query 2: customers with an unrefunded return

| customer_id | customer_name |
|---:|---|
| 1 | Asha Rao |

## SQL query 3: stores ordered by refund value

| store_id | store_name | refund_total |
|---:|---|---:|
| 2 | West Mall | 130.00 |
| 1 | East Mall | 100.00 |
| 3 | North Plaza | 50.00 |
| 4 | South Plaza | 20.00 |

## SQL query 4: employees and managers

| employee_name | store_name | manager_name |
|---|---|---|
| Mira Shah | East Mall | NULL |
| Noah Patel | East Mall | Mira Shah |
| Omar Reed | West Mall | Mira Shah |
| Pia Cole | North Plaza | Omar Reed |

## SQL query 5: return records with customer and store

| return_id | customer_name | store_name | return_date |
|---:|---|---|---|
| 501 | Asha Rao | East Mall | 2026-11-01 |
| 502 | Asha Rao | East Mall | 2026-11-02 |
| 503 | Ben Das | West Mall | 2026-11-03 |
| 504 | Cia Sen | North Plaza | 2026-11-04 |
| 505 | Ben Das | South Plaza | 2026-11-05 |
| 506 | Dev Roy | West Mall | 2026-11-06 |

## SQL query 6: return rate by product

| product_id | product_name | return_rate_percent |
|---:|---|---:|
| 1 | Kettle | 20.00 |
| 2 | Mug | 4.00 |
| 3 | Lamp | 20.00 |
| 4 | Book | 2.00 |
| 5 | Cable | 0.00 |

## SQL query 7: refund totals per store

| store_id | store_name | refund_total |
|---:|---|---:|
| 1 | East Mall | 100.00 |
| 2 | West Mall | 130.00 |
| 3 | North Plaza | 50.00 |
| 4 | South Plaza | 20.00 |

## SQL query 8: return and refund status

| return_id | customer_name | refund_amount |
|---:|---|---:|
| 501 | Asha Rao | 100.00 |
| 502 | Asha Rao | NULL |
| 503 | Ben Das | 80.00 |
| 504 | Cia Sen | 50.00 |
| 505 | Ben Das | 20.00 |
| 506 | Dev Roy | 50.00 |

## SQL query 9: products with no returns

| product_id | product_name |
|---:|---|
| 5 | Cable |

## SQL query 10: return counts by customer

| customer_id | customer_name | return_count |
|---:|---|---:|
| 1 | Asha Rao | 2 |
| 2 | Ben Das | 2 |
| 3 | Cia Sen | 1 |
| 4 | Dev Roy | 1 |
| 5 | Ena Paul | 0 |

## SQL query 11: NOT IN with NULL

| return_id |
|---|
| No rows |

## SQL query 12: NOT EXISTS correction

| return_id |
|---:|
| 502 |

## SQL query 13: store comparisons within region

| store_id | store_name | region | refund_total | greater_than_any_peer | greater_than_all_peers |
|---:|---|---|---:|---|---|
| 1 | East Mall | R1 | 100.00 | NO | NO |
| 2 | West Mall | R1 | 130.00 | YES | YES |
| 3 | North Plaza | R2 | 50.00 | YES | YES |
| 4 | South Plaza | R2 | 20.00 | NO | NO |

## SQL query 14: products above average product return rate

| product_id | product_name | return_rate_percent |
|---:|---|---:|
| 1 | Kettle | 20.00 |
| 3 | Lamp | 20.00 |

## SQL query 15: customers above average customer refunds

| customer_id | customer_name | refund_total |
|---:|---|---:|
| 1 | Asha Rao | 100.00 |
| 2 | Ben Das | 100.00 |

## SQL query 16: products with returns using IN

| product_id | product_name |
|---:|---|
| 1 | Kettle |
| 2 | Mug |
| 3 | Lamp |
| 4 | Book |

## MongoDB pipelines

Returns with feedback:

| returnId | customerName | feedbackRating |
|---:|---|---:|
| 501 | Asha Rao | 2 |
| 502 | Asha Rao | 1 |
| 503 | Ben Das | 5 |
| 504 | Cia Sen | 4 |
| 505 | Ben Das | 3 |
| 506 | Dev Roy | 2 |

Customers with return-feedback records: Asha Rao 2, Ben Das 2, Cia Sen 1, Dev Roy 1, Ena Paul 0.

Store totals:

| storeId | storeName | returnCount | refundTotal | averageRating |
|---:|---|---:|---:|---:|
| 1 | East Mall | 2 | 100 | 1.5 |
| 2 | West Mall | 2 | 130 | 3.5 |
| 3 | North Plaza | 1 | 50 | 4 |
| 4 | South Plaza | 1 | 20 | 3 |
