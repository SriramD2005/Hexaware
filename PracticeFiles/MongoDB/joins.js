use('joinsPractice')
db.employees.aggregate([
    {$lookup: {
        from: 'departments',
        localField: 'deptId',
        foreignField: 'deptId',
        as: 'dept'
    }},
    {$project: {
      _id: 0,
      name: 1,  salary: 1, 
      deptName: {$first: '$dept.deptName'}, 
      location: {$first: '$dept.location'}
    }}
])

db.lesson_content.aggregate([
    {$match: {courseId: 2}},
    {$lookup: {
        from: 'lesson_content',
        let:{
            n: {$add: ['$seq', 1]}, c: '$courseId'
        },
        pipeline:[
            {$match:{
                $expr: {
                    $and:[
                        {$eq: ['$seq', '$$n']},
                        {$eq: ['$courseId', '$$c']}
                    ]
                }
            }}
        ],
        as: 'nextLesson'
    }},
    {$unwind: '$nextLesson'},
    {$project:
        {_id: 0, title: 1, next: '$nextLesson.title'}
    }
])

db.lesson_content.aggregate([
    {$match: {courseId: 2}},
    {$lookup: {
        from: 'lesson_content',
        let:
            {n: {$add: ['$seq', 1]}
        },
        pipeline:[
            {$match:{
                $expr: {
                    $eq: ['$seq', '$$n']
                }
            }}
        ],
        as: 'nextLesson'
    }},
    {$project:
        {_id: 0, title: 1, next: {$first: '$nextLesson.title'}}
    }
])