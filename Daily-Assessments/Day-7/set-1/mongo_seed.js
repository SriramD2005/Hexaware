db.logistics_customers.insertMany([
    { _id: 1, customerName: "Asha Rao" },
    { _id: 2, customerName: "Ben Das" },
    { _id: 3, customerName: "Cia Sen" }
]);

db.logistics_carriers.insertMany([
    { _id: 1, carrierName: "FastWay" },
    { _id: 2, carrierName: "CargoJet" },
    { _id: 3, carrierName: "LocalEx" }
]);

db.delivery_events.insertMany([
    { _id: 1, shipmentId: 1001, eventType: "Picked up", eventAt: ISODate("2026-12-01T08:00:00Z") },
    { _id: 2, shipmentId: 1001, eventType: "Delivered", eventAt: ISODate("2026-12-04T10:00:00Z") },
    { _id: 3, shipmentId: 1002, eventType: "Delivered", eventAt: ISODate("2026-12-02T13:00:00Z") },
    { _id: 4, shipmentId: 1003, eventType: "In transit", eventAt: ISODate("2026-12-06T09:00:00Z") },
    { _id: 5, shipmentId: 1003, eventType: "Delivered", eventAt: ISODate("2026-12-08T11:00:00Z") },
    { _id: 6, shipmentId: 1005, eventType: "Delivered", eventAt: ISODate("2026-12-09T15:00:00Z") }
]);

db.logistics_shipments.insertMany([
    { _id: 1001, customerId: 1, carrierId: 1, originHub: "Central", destinationHub: "North", promisedDate: ISODate("2026-12-01T00:00:00Z"), deliveredAt: ISODate("2026-12-04T00:00:00Z"), shippingCost: 40 },
    { _id: 1002, customerId: 1, carrierId: 1, originHub: "North", destinationHub: "East", promisedDate: ISODate("2026-12-02T00:00:00Z"), deliveredAt: ISODate("2026-12-02T00:00:00Z"), shippingCost: 35 },
    { _id: 1003, customerId: 1, carrierId: 2, originHub: "East", destinationHub: "South", promisedDate: ISODate("2026-12-03T00:00:00Z"), deliveredAt: ISODate("2026-12-08T00:00:00Z"), shippingCost: 80 },
    { _id: 1004, customerId: 1, carrierId: 2, originHub: "South", destinationHub: "Central", promisedDate: ISODate("2026-12-04T00:00:00Z"), deliveredAt: ISODate("2026-12-07T00:00:00Z"), shippingCost: 50 },
    { _id: 1005, customerId: 2, carrierId: 1, originHub: "Central", destinationHub: "East", promisedDate: ISODate("2026-12-05T00:00:00Z"), deliveredAt: ISODate("2026-12-09T00:00:00Z"), shippingCost: 60 },
    { _id: 1006, customerId: 2, carrierId: 2, originHub: "North", destinationHub: "South", promisedDate: ISODate("2026-12-06T00:00:00Z"), deliveredAt: ISODate("2026-12-06T00:00:00Z"), shippingCost: 70 },
    { _id: 1007, customerId: 2, carrierId: 1, originHub: "East", destinationHub: "North", promisedDate: ISODate("2026-12-07T00:00:00Z"), deliveredAt: null, shippingCost: 25 },
    { _id: 1008, customerId: 1, carrierId: 2, originHub: "Central", destinationHub: "West", promisedDate: ISODate("2026-12-08T00:00:00Z"), deliveredAt: ISODate("2026-12-08T00:00:00Z"), shippingCost: 30 }
]);
