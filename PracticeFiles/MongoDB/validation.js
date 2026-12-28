// show dbs (in mongosh
use ('learnTrackDB')
db.createCollection('students', 
    {
        validator:{
            $jsonSchema:{
                bsonType: 'object',
                required: ['name', 'age', 'department'],
                properties:{
                    name: {bsonType: 'string'},
                    age: {bsonType: 'int', minimum: 18},
                    department: {bsonType: 'string'}
                }
            }
        },
        validationAction: 'error'
    }
)

db.createCollection('log', 
    {
        capped: true,
        size: 1024 * 100, // in bytes
        max: 10  // no of documents
    }
)