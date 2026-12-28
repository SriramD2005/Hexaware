use('ShopDB');
db.customers.insertMany([
    { _id: 1, name: "Arun", city: "Chennai", age: 22, gender: "M" },
    { _id: 2, name: "Priya", city: "Bangalore", age: 25, gender: "F" },
    { _id: 3, name: "Rahul", city: "Chennai", age: 28, gender: "M" },
    { _id: 4, name: "Sneha", city: "Mumbai", age: 23, gender: "F" },
    { _id: 5, name: "Karthik", city: "Bangalore", age: 30, gender: "M" },
    { _id: 6, name: "Divya", city: "Mumbai", age: 26, gender: "F" },
    { _id: 7, name: "Vijay", city: "Chennai", age: 35, gender: "M" },
    { _id: 8, name: "Anu", city: "Hyderabad", age: 21, gender: "F" }
]);
db.products.insertMany([
    { _id: 101, name: "Laptop", category: "Electronics", price: 60000 },
    { _id: 102, name: "Phone", category: "Electronics", price: 25000 },
    { _id: 103, name: "Headphones", category: "Electronics", price: 2000 },
    { _id: 104, name: "Chair", category: "Furniture", price: 5000 },
    { _id: 105, name: "Table", category: "Furniture", price: 8000 },
    { _id: 106, name: "Shoes", category: "Fashion", price: 3000 },
    { _id: 107, name: "Watch", category: "Fashion", price: 7000 },
    { _id: 108, name: "Bag", category: "Fashion", price: 1500 }
]);
db.orders.insertMany([
    {
        _id: 1001, customerId: 1,
        items: [
            { productId: 101, quantity: 1, price: 60000 },
            { productId: 103, quantity: 2, price: 2000 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-01-10")
    },
    {
        _id: 1002, customerId: 2,
        items: [
            { productId: 102, quantity: 1, price: 25000 },
            { productId: 106, quantity: 1, price: 3000 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-01-12")
    },
    {
        _id: 1003, customerId: 3,
        items: [
            { productId: 104, quantity: 2, price: 5000 }
        ],
        status: "Pending",
        orderDate: ISODate("2026-02-01")
    },
    {
        _id: 1004, customerId: 1,
        items: [
            { productId: 107, quantity: 1, price: 7000 },
            { productId: 108, quantity: 2, price: 1500 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-02-05")
    },
    {
        _id: 1005, customerId: 4,
        items: [
            { productId: 101, quantity: 1, price: 60000 }
        ],
        status: "Cancelled",
        orderDate: ISODate("2026-02-10")
    },
    {
        _id: 1006, customerId: 5,
        items: [
            { productId: 105, quantity: 1, price: 8000 },
            { productId: 106, quantity: 2, price: 3000 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-03-01")
    },
    {
        _id: 1007, customerId: 6,
        items: [
            { productId: 102, quantity: 2, price: 25000 }
        ],
        status: "Pending",
        orderDate: ISODate("2026-03-05")
    },
    {
        _id: 1008, customerId: 7,
        items: [
            { productId: 103, quantity: 3, price: 2000 },
            { productId: 104, quantity: 1, price: 5000 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-03-10")
    },
    {
        _id: 1009, customerId: 8,
        items: [
            { productId: 108, quantity: 3, price: 1500 }
        ],
        status: "Cancelled",
        orderDate: ISODate("2026-03-15")
    },
    {
        _id: 1010, customerId: 2,
        items: [
            { productId: 101, quantity: 1, price: 60000 },
            { productId: 107, quantity: 1, price: 7000 }
        ],
        status: "Delivered",
        orderDate: ISODate("2026-03-20")
    }
]);