# Retail Returns and Refunds - Join Selection

| Report | Join |
|---|---|
| Product return rate | LEFT JOIN |
| Customer return without refund | INNER JOIN + NOT EXISTS |
| Store refund totals | LEFT JOIN |
| Employee and manager | LEFT self join |
| Return with customer and store | INNER |
| Refund status per return | LEFT |
| Products without returns | NOT EXISTS |
| Customer return counts | LEFT |

| Subquery form | Use |
|---|---|
| IN | Membership in a returned-product/customer result |
| NOT IN | NULL pitfall demonstration |
| NOT EXISTS | Correct anti-match for missing refunds |
| ANY / ALL | Store refund total compared with other stores in its region |

SQL joins return relational rows; `$lookup` adds related documents as arrays and can run a nested pipeline for each matched key.
