const stream = db.fraud_alerts.watch([
    { $match: { operationType: "insert" } }
]);

stream.on("change", change => {
    printjson(change.fullDocument);
});
