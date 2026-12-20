# Telecom Usage and Billing Reporting - Expected Output

## SQL query 1: total call minutes per plan

| plan_name | total_call_minutes |
|---|---:|
| Bronze | 7.00 |
| Gold | 10.00 |
| Silver | 7.00 |

## SQL query 2: subscribers exceeding their data limit

| subscriber_id | subscriber_name | plan_name | total_data_mb | data_limit_mb |
|---:|---|---|---:|---:|
| 101 | Alice | Bronze | 1200 | 1000 |

## SQL query 3: month-wise invoice revenue

| revenue_month | revenue |
|---|---:|
| 2026-11-01 | 80.00 |
| 2026-12-01 | 190.00 |

## SQL query 4: invoices overdue by more than 15 days

| invoice_id | subscriber_id | due_date | days_overdue | amount |
|---:|---:|---|---:|---:|
| 1002 | 102 | 2026-11-17 | 33 | 50.00 |
| 1004 | 104 | 2026-12-01 | 19 | 30.00 |

## SQL query 5: subscribers with no usage

| subscriber_id | subscriber_name |
|---:|---|
| 105 | Eve |

## SQL query 6: ARPU by circle

| circle | arpu |
|---|---:|
| NORTH | 80.00 |
| SOUTH | 55.00 |
| WEST | 0.00 |

## SQL query 7: plan popularity

| plan_name | subscriber_count |
|---|---:|
| Bronze | 2 |
| Silver | 2 |
| Gold | 1 |

## SQL query 8: top data consumers

| subscriber_id | subscriber_name | total_data_mb |
|---:|---|---:|
| 103 | Cara | 2000 |
| 101 | Alice | 1200 |
| 102 | Bob | 1200 |
| 104 | Dev | 400 |
| 105 | Eve | 0 |

## SQL query 9: formatted invoice number and due-date status

| formatted_invoice_number | subscriber_id | due_date_status | due_date | amount |
|---|---:|---|---|---:|
| INV-001001 | 101 | PAID | 2026-11-17 | 30.00 |
| INV-001002 | 102 | OVERDUE 33 DAYS | 2026-11-17 | 50.00 |
| INV-001003 | 103 | NOT DUE | 2026-12-25 | 80.00 |
| INV-001004 | 104 | OVERDUE 19 DAYS | 2026-12-01 | 30.00 |
| INV-001005 | 101 | PAID | 2026-12-17 | 30.00 |
| INV-001006 | 102 | PAID | 2026-12-17 | 50.00 |

## SQL query 10: NULL aggregates

| joined_rows | call_rows | nonnull_usage_rows | total_data_mb | average_data_mb |
|---:|---:|---:|---:|---:|
| 8 | 7 | 6 | 4800 | 800.00 |

## MongoDB pipelines

Hourly usage:

| hour (UTC) | totalDataMb |
|---|---:|
| 2026-12-01 10:00 | 700 |
| 2026-12-01 11:00 | 1200 |
| 2026-12-01 12:00 | 2500 |
| 2026-12-01 13:00 | 400 |

Average session length:

| averageSessionMinutes | sessionCount |
|---:|---:|
| 3.4285714285714284 | 7 |

Busiest cell tower:

| cellTower | sessionCount |
|---|---:|
| T1 | 3 |
