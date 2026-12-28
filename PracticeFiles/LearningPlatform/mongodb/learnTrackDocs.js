use('learnTrackDB')
db.lesson_content.drop();
db.feedback.drop();
db.activity_log.drop();
db.lesson_content.insertOne({
    lessonId: 1, courseId: 1, title: "Variables",
    blocks: [{type: 'video', url: '....'},
        {type: 'text', url: '....'}
    ]
})

db.feedback.insertOne(
    { studentId: 1, courseId: 1, rating: 5,
  comment: "Great labs", tags: ["labs"] }

)

db.activity_Log.insertOne(
    { studentId: 1, event: "ENROLLED", courseId: 1,
  at: ISODate("2026-07-01T04:00:00Z") }

)

db.lesson_content.insertOne({ lessonId: 1, courseId: 1,
  title: "Variables", blocks: [ { type: "text", body: "..." } ] })
db.feedback.insertOne({ studentId: 1, courseId: 1, rating: 5,
  comment: "Great labs" })
db.activity_log.insertOne({ studentId: 1, event: "ENROLLED",
  courseId: 1, at: new Date() })
 
db.feedback.find({ courseId: 1 }, { _id: 0, rating: 1, comment: 1 })
db.activity_log.countDocuments()
