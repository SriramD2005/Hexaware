db.return_customers.insertMany([
    { _id: 1, customerName: "Asha Rao" },
    { _id: 2, customerName: "Ben Das" },
    { _id: 3, customerName: "Cia Sen" },
    { _id: 4, customerName: "Dev Roy" },
    { _id: 5, customerName: "Ena Paul" }
]);

db.return_stores.insertMany([
    { _id: 1, storeName: "East Mall", region: "R1" },
    { _id: 2, storeName: "West Mall", region: "R1" },
    { _id: 3, storeName: "North Plaza", region: "R2" },
    { _id: 4, storeName: "South Plaza", region: "R2" }
]);

db.return_refunds.insertMany([
    { _id: 6001, returnId: 501, amount: 100 },
    { _id: 6002, returnId: 503, amount: 80 },
    { _id: 6003, returnId: 504, amount: 50 },
    { _id: 6004, returnId: 505, amount: 20 },
    { _id: 6005, returnId: 506, amount: 50 },
    { _id: 6006, returnId: null, amount: 15 }
]);

db.return_feedback.insertMany([
    { _id: 1, returnId: 501, rating: 2, comment: "Refund took time" },
    { _id: 2, returnId: 502, rating: 1, comment: "Still waiting" },
    { _id: 3, returnId: 503, rating: 5, comment: "Resolved quickly" },
    { _id: 4, returnId: 504, rating: 4, comment: "Good service" },
    { _id: 5, returnId: 505, rating: 3, comment: "Average experience" },
    { _id: 6, returnId: 506, rating: 2, comment: "Needs improvement" }
]);

db.returns.insertMany([
    { _id: 501, returnId: 501, customerId: 1, storeId: 1, productId: 1, quantity: 10, returnDate: ISODate("2026-11-01T00:00:00Z") },
    { _id: 502, returnId: 502, customerId: 1, storeId: 1, productId: 2, quantity: 2, returnDate: ISODate("2026-11-02T00:00:00Z") },
    { _id: 503, returnId: 503, customerId: 2, storeId: 2, productId: 3, quantity: 4, returnDate: ISODate("2026-11-03T00:00:00Z") },
    { _id: 504, returnId: 504, customerId: 3, storeId: 3, productId: 1, quantity: 5, returnDate: ISODate("2026-11-04T00:00:00Z") },
    { _id: 505, returnId: 505, customerId: 2, storeId: 4, productId: 4, quantity: 2, returnDate: ISODate("2026-11-05T00:00:00Z") },
    { _id: 506, returnId: 506, customerId: 4, storeId: 2, productId: 1, quantity: 5, returnDate: ISODate("2026-11-06T00:00:00Z") }
]);
