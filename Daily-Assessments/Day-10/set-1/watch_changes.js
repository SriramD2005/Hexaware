const stream = db.products.watch([
    { $match: { operationType: "update" } }
]);

stream.on("change", change => {
    const updated = change.updateDescription.updatedFields;
    if (updated.price !== undefined) {
        printjson({
            productId: change.documentKey._id,
            newPrice: updated.price,
            changedAt: new Date()
        });
    }
});
