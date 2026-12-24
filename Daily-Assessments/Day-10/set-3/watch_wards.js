const stream = db.ward_alerts.watch([
    {
        $match: {
            operationType: "insert",
            "fullDocument.severity": "critical"
        }
    }
]);

stream.on("change", change => {
    printjson({
        ward: change.fullDocument.ward,
        time: change.fullDocument.time
    });
});
