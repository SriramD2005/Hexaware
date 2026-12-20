db.createCollection("reviews", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: [
                "sku",
                "customerId",
                "rating",
                "reviewText",
                "createdAt"
            ],
            properties: {
                sku: {
                    bsonType: "string",
                    description: "Product SKU is required"
                },
                customerId: {
                    bsonType: "int",
                    description: "Customer ID must be an integer"
                },
                rating: {
                    bsonType: "int",
                    minimum: 1,
                    maximum: 5
                },
                reviewText: {
                    bsonType: "string",
                    minLength: 1
                },
                createdAt: {
                    bsonType: "date"
                }
            }
        }
    },
    validationLevel: "strict",
    validationAction: "error"
});

db.reviews.insertMany([
    {
        sku: "SKU001",
        customerId: 101,
        rating: 5,
        reviewText: "Excellent laptop. Very fast performance.",
        createdAt: new Date("2026-12-18T10:30:00Z")
    },
    {
        sku: "SKU002",
        customerId: 102,
        rating: 4,
        reviewText: "Good quality and comfortable.",
        createdAt: new Date("2026-12-18T11:00:00Z")
    },
    {
        sku: "SKU003",
        customerId: 103,
        rating: 2,
        reviewText: "The product quality was disappointing.",
        createdAt: new Date("2026-12-18T12:00:00Z")
    },
    {
        sku: "SKU001",
        customerId: 104,
        rating: 4,
        reviewText: "Good laptop for everyday work.",
        createdAt: new Date("2026-12-19T09:00:00Z")
    },
    {
        sku: "SKU004",
        customerId: 105,
        rating: 5,
        reviewText: "Very comfortable chair.",
        createdAt: new Date("2026-12-19T10:00:00Z")
    }
]);

db.reviews.find({
    sku: "SKU001"
});

db.reviews.find({
    rating: { $gte: 4 }
});

db.reviews.updateOne(
    {
        sku: "SKU003",
        customerId: 103
    },
    {
        $set: {
            rating: 3,
            reviewText: "The product is average."
        }
    }
);

db.reviews.deleteOne({
    sku: "SKU002",
    customerId: 102
});