# Retail Inventory Reservation

`reservation.sql` commits the stock decrement and order rows together. Its insufficient-stock and simulated-payment-failure calls roll back stock and order records.

Use a MongoDB multi-document transaction when stock changes, order documents, and order-line documents must all succeed or fail together. A single-document update is enough when only one product's stock field changes atomically.

`stock_update.js` uses a conditional `$inc` for that single-document case.
