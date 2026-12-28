use('ShopDB')
db.customers.aggregate([
    {$group:{
        _id:'$city',
        avgAge: {$avg: '$age'}
    }},
    {$project:{
        city:1, avgAge:1
    }},
    {$sort: {avgAge: -1}}
])

use('ShopDB')
db.products.aggregate([
    {$match: {price: {$gte: 3000}}},
    {$group:{
        _id:'$category',
        minPrice: {$min: '$price'},
        maxPrice: {$max: '$price'}
    }},
    {$project:{
        _id: 0, category: '$_id', minPrice: 1, maxPrice: 1
    }}
])
use('ShopDB')

db.orders.aggregate([
    {$unwind:'$items'},
    {$group:{
        _id:{
            year: {$year: '$orderDate'},
            month: {$month: '$orderDate'}
        },
        totalRev: {$sum: {$multiply: ['$items.quantity', '$items.price']}}
    }},
    {$project:{
        _id: 0, year: '$_id.year', month: '$_id.month', totalRev:'$totalRev'
    }},
    {$sort: {totalRev: -1}}
])

db.orders.aggregate([
    {$unwind: '$items'},
    {$group:{
        _id: '$status',
        total: {$sum: '$items.quantity'}
    }},
    {$match: {
        total: {$gt: 2}
    }},
    {$project:{
        status: '$_id', total: 1
    }}
])