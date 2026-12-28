use('EmployeeDB')
/*
db.employee.insertMany(
    [{eid: 1, name: 'sriram', age:21},
     {eid: 2, name: 'arjun', age: 30}]
)
     */
db.employee.find()
db.employee.deleteOne(
    {eid:1}
)
db.employee.find()
const cursor = db.employee.find({}, {eid:1, name:1})
/*
while (cursor.hasNext()){
    const e = cursor.next()
    print(`hello ${e.name}`)
}
    */
db.employee.find()

db.employee.insertMany([{eid: 3, name: 'raj', age: 32, spec: 'java'}])
db.employee.find().forEach(
    emp => print(`${emp.eid} name: ${emp.name} spec: ${emp.spec}`)
)

