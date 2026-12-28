use('learnTrackDB')
const fiveStarStus = db.reviews.distinct('student',{rating: {$gte: 5}})

db.reviews.distinct(student, {student: {$in: fiveStarStus}}) //projection is first arg

db.reviews.aggregate([
    {$group:{
        _id: {
            byStudent: '$student',
            byRating: {$gte: ['$rating', 5]}
        }
    }
    },
    {$match: {
        $expr:{
            $eq:['$_id.byRating', true]
        }
    }},
    {$project: {
      _id: 0, student: '$_id.byStudent'
    }}
])

db.reviews.aggregate([
    {$setWindowFields: {
      output:{avgRating: {$avg: '$rating'}}
    }},
    {$match: {
        $expr:{
            $gte:['$rating', '$avgRating']
        }
    }},
    {$project: {
      _id: 0, student: 1, rating: 1
    }}
])
