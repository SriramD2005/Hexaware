class Employee:
    def __init__(self, id, name, age, salary, status):
        self.id = id
        self.name = name
        self.age = age
        self.salary = salary
        self.status = status

    def __str__(self):
        return f"id: {self.id} name: {self.name} age: {self.age} salary: {self.salary} status: {self.status}"


employee = Employee(1, 'abc', 25, 50000, 'active')
print(employee)

###########################

