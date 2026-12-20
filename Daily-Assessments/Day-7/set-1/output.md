# Logistics Shipment Analysis - Expected Output

## SQL query 1: delayed shipments

| shipment_id | carrier_name | promised_date | delivered_at | days_late |
|---:|---|---|---|---:|
| 1001 | FastWay | 2026-12-01 | 2026-12-04 | 3 |
| 1003 | CargoJet | 2026-12-03 | 2026-12-08 | 5 |
| 1004 | CargoJet | 2026-12-04 | 2026-12-07 | 3 |
| 1005 | FastWay | 2026-12-05 | 2026-12-09 | 4 |

## SQL query 2: hubs without outbound shipments

| hub_id | hub_name |
|---:|---|
| 5 | West |

## SQL query 3: employees and supervisors

| employee_name | hub_name | supervisor_name |
|---|---|---|
| Mohan Iyer | Central | NULL |
| Nila Roy | North | Mohan Iyer |
| Om Shah | East | Mohan Iyer |
| Pia Das | South | Nila Roy |

## SQL query 4: shipments with customer and carrier

| shipment_id | customer_name | carrier_name | shipping_cost |
|---:|---|---|---:|
| 1001 | Asha Rao | FastWay | 40.00 |
| 1002 | Asha Rao | FastWay | 35.00 |
| 1003 | Asha Rao | CargoJet | 80.00 |
| 1004 | Asha Rao | CargoJet | 50.00 |
| 1005 | Ben Das | FastWay | 60.00 |
| 1006 | Ben Das | CargoJet | 70.00 |
| 1007 | Ben Das | FastWay | 25.00 |
| 1008 | Asha Rao | CargoJet | 30.00 |

## SQL query 5: FULL OUTER JOIN

| carrier_name | shipment_id | shipping_cost |
|---|---:|---:|
| CargoJet | 1003 | 80.00 |
| CargoJet | 1004 | 50.00 |
| CargoJet | 1006 | 70.00 |
| CargoJet | 1008 | 30.00 |
| FastWay | 1001 | 40.00 |
| FastWay | 1002 | 35.00 |
| FastWay | 1005 | 60.00 |
| FastWay | 1007 | 25.00 |
| LocalEx | NULL | NULL |

## SQL query 6: customers shipped to every hub

| customer_id | customer_name |
|---:|---|
| 1 | Asha Rao |

## SQL query 7: customers with delivered shipments

| customer_id | customer_name |
|---:|---|
| 1 | Asha Rao |
| 2 | Ben Das |

## SQL query 8: carrier average delay above overall average

| carrier_id | carrier_name | average_delay_days |
|---:|---|---:|
| 1 | FastWay | 2.33 |

## SQL query 9: shipment counts per customer

| customer_id | customer_name | shipment_count |
|---:|---|---:|
| 1 | Asha Rao | 5 |
| 2 | Ben Das | 3 |
| 3 | Cia Sen | 0 |

## SQL query 10: delivery event counts

| shipment_id | event_count |
|---:|---:|
| 1001 | 2 |
| 1002 | 1 |
| 1003 | 2 |
| 1004 | 0 |
| 1005 | 1 |
| 1006 | 0 |
| 1007 | 0 |
| 1008 | 0 |

## SQL queries 11-12: JOIN rewrites

Query 11 returns customer 1, Asha Rao. Query 12 returns customers 1 and 2, Asha Rao and Ben Das.

## SQL query 13: second-highest shipping cost per origin hub

| hub_id | hub_name | second_highest_shipping_cost |
|---:|---|---:|
| 1 | Central | 40.00 |
| 2 | North | 35.00 |
| 3 | East | 25.00 |
| 4 | South | NULL |
| 5 | West | NULL |

## MongoDB pipelines

Shipments with events: shipment IDs 1001-1008; event counts are 2, 1, 2, 0, 1, 0, 0, 0 respectively.

Customers with shipments:

| customerId | customerName | shipmentCount | shipmentIds |
|---:|---|---:|---|
| 1 | Asha Rao | 5 | [1001, 1002, 1003, 1004, 1008] |
| 2 | Ben Das | 3 | [1005, 1006, 1007] |
| 3 | Cia Sen | 0 | [] |

Carrier delay statistics:

| carrierId | carrierName | shipmentCount | averageDelayDays |
|---:|---|---:|---:|
| 1 | FastWay | 3 | 2.3333 |
| 2 | CargoJet | 4 | 2.0000 |
| 3 | LocalEx | 0 | NULL |
