db.retail_orders.insertMany([
    {
        _id: 1001,
        customerId: 1,
        city: "Chennai",
        orderDate: ISODate("2026-11-15T00:00:00Z"),
        items: [
            { productId: 1, productName: "Laptop", quantity: 1, unitPrice: 1000 }
        ]
    },
    {
        _id: 1002,
        customerId: 1,
        city: "Chennai",
        orderDate: ISODate("2026-12-01T00:00:00Z"),
        items: [
            { productId: 3, productName: "Chair", quantity: 1, unitPrice: 200 }
        ]
    },
    {
        _id: 1003,
        customerId: 1,
        city: "Chennai",
        orderDate: ISODate("2026-11-20T00:00:00Z"),
        items: [
            { productId: 4, productName: "Book", quantity: 5, unitPrice: 20 }
        ]
    },
    {
        _id: 1004,
        customerId: 1,
        city: "Chennai",
        orderDate: ISODate("2026-12-10T00:00:00Z"),
        items: [
            { productId: 5, productName: "Monitor", quantity: 2, unitPrice: 300 }
        ]
    },
    {
        _id: 1005,
        customerId: 2,
        city: "Chennai",
        orderDate: ISODate("2026-12-02T00:00:00Z"),
        items: [
            { productId: 1, productName: "Laptop", quantity: 1, unitPrice: 1000 }
        ]
    },
    {
        _id: 1006,
        customerId: 2,
        city: "Chennai",
        orderDate: ISODate("2026-11-15T00:00:00Z"),
        items: [
            { productId: 2, productName: "Mouse", quantity: 2, unitPrice: 50 },
            { productId: 4, productName: "Book", quantity: 5, unitPrice: 20 }
        ]
    },
    {
        _id: 1007,
        customerId: 3,
        city: "Mumbai",
        orderDate: ISODate("2026-12-02T00:00:00Z"),
        items: [
            { productId: 3, productName: "Chair", quantity: 2, unitPrice: 200 }
        ]
    }
]);
