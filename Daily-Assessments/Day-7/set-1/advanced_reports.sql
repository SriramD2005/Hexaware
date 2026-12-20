USE LogisticsShipmentDB;
GO

-- 1. Shipments delayed by more than two days
SELECT
    s.shipment_id,
    c.carrier_name,
    s.promised_date,
    s.delivered_at,
    DATEDIFF(DAY, s.promised_date, s.delivered_at) AS days_late
FROM Shipment s
INNER JOIN Carrier c ON c.carrier_id = s.carrier_id
WHERE s.delivered_at IS NOT NULL
  AND DATEDIFF(DAY, s.promised_date, s.delivered_at) > 2
ORDER BY s.shipment_id;

-- 2. Hubs with no outbound shipments
SELECT h.hub_id, h.hub_name
FROM Hub h
LEFT JOIN Shipment s ON s.origin_hub_id = h.hub_id
WHERE s.shipment_id IS NULL
ORDER BY h.hub_id;

-- 3. Employees and their supervisors
SELECT
    e.employee_name,
    h.hub_name,
    supervisor.employee_name AS supervisor_name
FROM Employee e
JOIN Hub h ON h.hub_id = e.hub_id
LEFT JOIN Employee supervisor ON supervisor.employee_id = e.supervisor_id
ORDER BY e.employee_id;

-- 4. Shipments with customer and carrier names
SELECT s.shipment_id, c.customer_name, ca.carrier_name, s.shipping_cost
FROM Shipment s
INNER JOIN Customer c ON c.customer_id = s.customer_id
INNER JOIN Carrier ca ON ca.carrier_id = s.carrier_id
ORDER BY s.shipment_id;

-- 5. Carriers and shipments, including carriers without shipments
SELECT ca.carrier_name, s.shipment_id, s.shipping_cost
FROM Carrier ca
FULL OUTER JOIN Shipment s ON s.carrier_id = ca.carrier_id
ORDER BY ca.carrier_name, s.shipment_id;

-- 6. Customers who shipped to every hub (IN and ALL)
SELECT c.customer_id, c.customer_name
FROM Customer c
WHERE c.customer_id IN (
    SELECT s.customer_id
    FROM Shipment s
    GROUP BY s.customer_id
    HAVING COUNT(DISTINCT s.destination_hub_id) >= ALL (
        SELECT COUNT(*) FROM Hub
    )
)
ORDER BY c.customer_id;

-- 7. Customers with at least one delivered shipment (EXISTS)
SELECT c.customer_id, c.customer_name
FROM Customer c
WHERE EXISTS (
    SELECT 1
    FROM Shipment s
    WHERE s.customer_id = c.customer_id
      AND s.delivered_at IS NOT NULL
)
ORDER BY c.customer_id;

-- 8. Carriers whose average delay is above the overall average (ANY)
SELECT ca.carrier_id, ca.carrier_name,
       CAST(AVG(CAST(DATEDIFF(DAY, s.promised_date, s.delivered_at) AS DECIMAL(8, 2)))
           AS DECIMAL(6, 2)) AS average_delay_days
FROM Carrier ca
JOIN Shipment s ON s.carrier_id = ca.carrier_id
WHERE s.delivered_at IS NOT NULL
GROUP BY ca.carrier_id, ca.carrier_name
HAVING AVG(CAST(DATEDIFF(DAY, s.promised_date, s.delivered_at) AS DECIMAL(8, 2)))
    > ANY (
        SELECT AVG(CAST(DATEDIFF(DAY, promised_date, delivered_at) AS DECIMAL(8, 2)))
        FROM Shipment
        WHERE delivered_at IS NOT NULL
    )
ORDER BY ca.carrier_id;

-- 9. Shipment counts per customer, including customers with none
SELECT c.customer_id, c.customer_name, COUNT(s.shipment_id) AS shipment_count
FROM Customer c
LEFT JOIN Shipment s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;

-- 10. Event counts for all shipments
SELECT s.shipment_id, COUNT(e.event_id) AS event_count
FROM Shipment s
LEFT JOIN DeliveryEvent e ON e.shipment_id = s.shipment_id
GROUP BY s.shipment_id
ORDER BY s.shipment_id;

-- 11. JOIN rewrite of query 6
SELECT c.customer_id, c.customer_name
FROM Customer c
JOIN Hub all_hubs ON 1 = 1
LEFT JOIN Shipment s
    ON s.customer_id = c.customer_id
   AND s.destination_hub_id = all_hubs.hub_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT s.destination_hub_id) = COUNT(DISTINCT all_hubs.hub_id)
ORDER BY c.customer_id;

-- 12. JOIN rewrite of query 7
SELECT DISTINCT c.customer_id, c.customer_name
FROM Customer c
JOIN Shipment s ON s.customer_id = c.customer_id
WHERE s.delivered_at IS NOT NULL
ORDER BY c.customer_id;

-- 13. Nested query: second-highest shipping cost per origin hub
SELECT
    h.hub_id,
    h.hub_name,
    (
        SELECT MAX(s1.shipping_cost)
        FROM Shipment s1
        WHERE s1.origin_hub_id = h.hub_id
          AND s1.shipping_cost < (
              SELECT MAX(s2.shipping_cost)
              FROM Shipment s2
              WHERE s2.origin_hub_id = h.hub_id
          )
    ) AS second_highest_shipping_cost
FROM Hub h
ORDER BY h.hub_id;
GO
