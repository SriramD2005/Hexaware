const productId = 1;
const quantity = 2;

if (quantity <= 0) {
    throw new Error("Quantity must be positive");
}

const updatedProduct = db.inventory_products.findOneAndUpdate(
    {
        _id: productId,
        stock: { $gte: quantity }
    },
    {
        $inc: { stock: -quantity },
        $set: { updatedAt: new Date() }
    },
    { returnDocument: "after" }
);

if (updatedProduct === null) {
    throw new Error("Product is missing or stock is insufficient");
}

printjson(updatedProduct);
