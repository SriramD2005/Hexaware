use('joinsPractice')
db.employees.insertMany([
    { empId: 1, name: "Rahul", deptId: 10, managerId: null, salary: 60000 },
    { empId: 2, name: "Priya", deptId: 20, managerId: 1, salary: 50000 },
    { empId: 3, name: "Arun", deptId: 10, managerId: 1, salary: 45000 },
    { empId: 4, name: "Divya", deptId: 30, managerId: 2, salary: 55000 },
    { empId: 5, name: "Karthik", deptId: 20, managerId: 2, salary: 40000 },
    { empId: 6, name: "Sneha", deptId: 40, managerId: 1, salary: 35000 }
])

db.departments.insertMany([
    { deptId: 10, deptName: "IT", location: "Chennai" },
    { deptId: 20, deptName: "HR", location: "Bangalore" },
    { deptId: 30, deptName: "Finance", location: "Mumbai" },
    { deptId: 40, deptName: "Marketing", location: "Hyderabad" },
    { deptId: 50, deptName: "Operations", location: "Delhi" }
])

db.projects.insertMany([
    { projectId: 101, empId: 1, projectName: "ERP", budget: 500000 },
    { projectId: 102, empId: 1, projectName: "AI System", budget: 800000 },
    { projectId: 103, empId: 2, projectName: "Recruitment", budget: 200000 },
    { projectId: 104, empId: 3, projectName: "Analytics", budget: 400000 },
    { projectId: 105, empId: 3, projectName: "Dashboard", budget: 300000 },
    { projectId: 106, empId: 4, projectName: "Audit", budget: 250000 },
    { projectId: 107, empId: 5, projectName: "Training", budget: 150000 }
])

db.lesson_content.insertMany([
    { lessonId: 1, courseId: 1, title: "Java Basics", seq: 1 },
    { lessonId: 2, courseId: 1, title: "OOP Concepts", seq: 2 },
    { lessonId: 3, courseId: 1, title: "Collections", seq: 3 },
    { lessonId: 4, courseId: 1, title: "Multithreading", seq: 4 },

    { lessonId: 5, courseId: 2, title: "SQL Basics", seq: 1 },
    { lessonId: 6, courseId: 2, title: "Joins", seq: 2 },
    { lessonId: 7, courseId: 2, title: "Subqueries", seq: 3 },
    { lessonId: 8, courseId: 2, title: "Indexes", seq: 4 },

    { lessonId: 9, courseId: 3, title: "Python Basics", seq: 1 },
    { lessonId: 10, courseId: 3, title: "Lists", seq: 2 },
    { lessonId: 11, courseId: 3, title: "Dictionaries", seq: 3 }
])