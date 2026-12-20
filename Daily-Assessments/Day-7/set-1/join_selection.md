# Logistics Shipment Analysis - Join Selection

| Report | Join |
|---|---|
| Delayed shipments and carrier | INNER |
| Hubs with no outbound shipment | LEFT |
| Employee and supervisor | LEFT self join |
| Shipment with customer and carrier | INNER |
| Carriers including those without shipments | FULL OUTER |
| Shipment counts by customer | LEFT |
| Shipment events | LEFT |
| Shipment origin and destination | INNER twice |
| Customers shipped to every hub rewrite | CROSS + LEFT |
| Shipments and event counts | LEFT |

| Subquery rewrite | Join form |
|---|---|
| Customers shipped to every hub | JOIN + GROUP BY + HAVING |
| Customers with a delivered shipment | INNER JOIN + DISTINCT |

EXISTS is shorter when only existence matters; the JOIN form is easier to extend when columns from both sides are needed.

Use an embedded event array for a small, bounded event history read with each shipment. Use `$lookup` when events grow independently or need separate filtering and aggregation.
