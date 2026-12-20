# Retail Inventory Reservation - Expected Output

## Reservation results

| Test | Widget stock | Cable stock | Order rows retained |
|---|---:|---:|---:|
| Before insufficient-stock request | 10 | 5 | 4 paid |
| After insufficient-stock rollback | 10 | 5 | 4 paid |
| After payment-failure rollback | 10 | 5 | 4 paid |
| After successful reservation | 8 | 4 | 5 total (4 paid, 1 reserved) |

## Correlated subquery: stock below category average

| product_id | product_name | category | stock | category_average_stock |
|---:|---|---|---:|---:|
| 1 | Widget | Electronics | 8 | 10.67 |
| 2 | Cable | Electronics | 4 | 10.67 |
| 5 | Lamp | Home | 7 | 12.00 |
| 6 | Rug | Home | 9 | 12.00 |

## Top three products by sales in each category

| category | category_rank | product_id | product_name | sales_revenue |
|---|---:|---:|---|---:|
| Electronics | 1 | 1 | Widget | 150.00 |
| Electronics | 2 | 3 | Headphones | 120.00 |
| Electronics | 3 | 2 | Cable | 40.00 |
| Home | 1 | 4 | Chair | 320.00 |
| Home | 2 | 6 | Rug | 120.00 |
| Home | 3 | 5 | Lamp | 60.00 |

## Month-on-month product sales

| product_id | product_name | month_start | previous_month_sales | month_sales | month_change | next_month_sales |
|---:|---|---|---:|---:|---:|---:|
| 1 | Widget | 2026-10-01 | NULL | 50.00 | NULL | 100.00 |
| 1 | Widget | 2026-11-01 | 50.00 | 100.00 | 50.00 | 0.00 |
| 1 | Widget | 2026-12-01 | 100.00 | 0.00 | -100.00 | NULL |
| 2 | Cable | 2026-10-01 | NULL | 30.00 | NULL | 10.00 |
| 2 | Cable | 2026-11-01 | 30.00 | 10.00 | -20.00 | 0.00 |
| 2 | Cable | 2026-12-01 | 10.00 | 0.00 | -10.00 | NULL |
| 3 | Headphones | 2026-10-01 | NULL | 0.00 | NULL | 80.00 |
| 3 | Headphones | 2026-11-01 | 0.00 | 80.00 | 80.00 | 40.00 |
| 3 | Headphones | 2026-12-01 | 80.00 | 40.00 | -40.00 | NULL |
| 4 | Chair | 2026-10-01 | NULL | 80.00 | NULL | 80.00 |
| 4 | Chair | 2026-11-01 | 80.00 | 80.00 | 0.00 | 160.00 |
| 4 | Chair | 2026-12-01 | 80.00 | 160.00 | 80.00 | NULL |
| 5 | Lamp | 2026-10-01 | NULL | 40.00 | NULL | 20.00 |
| 5 | Lamp | 2026-11-01 | 40.00 | 20.00 | -20.00 | 0.00 |
| 5 | Lamp | 2026-12-01 | 20.00 | 0.00 | -20.00 | NULL |
| 6 | Rug | 2026-10-01 | NULL | 0.00 | NULL | 60.00 |
| 6 | Rug | 2026-11-01 | 0.00 | 60.00 | 60.00 | 60.00 |
| 6 | Rug | 2026-12-01 | 60.00 | 60.00 | 0.00 | NULL |
| 7 | Vase | 2026-10-01 | NULL | 0.00 | NULL | 30.00 |
| 7 | Vase | 2026-11-01 | 0.00 | 30.00 | 30.00 | 0.00 |
| 7 | Vase | 2026-12-01 | 30.00 | 0.00 | -30.00 | NULL |
