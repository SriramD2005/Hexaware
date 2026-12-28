class Programs:
    def program1(self):
        print("Program 1: Hello World")

    def program2(self):
        a, b = 10, 20
        print("Program 2: Sum =", a + b)

    def program3(self):
        n = 7
        print("Program 3:", n, "is", "Even" if n % 2 == 0 else "Odd")

    def program4(self):
        n = 5
        fact = 1
        for i in range(1, n + 1):
            fact *= i
        print("Program 4: Factorial of", n, "=", fact)

    def program5(self):
        text = "madam"
        print("Program 5:", text, "is Palindrome" if text == text[::-1] else "is not Palindrome")


d2 = Programs()
d2.program1()
d2.program2()
d2.program3()
d2.program4()
d2.program5()


# create 5 functions
def function1():
    print("Function 1: Hello from function1")

def function2(a, b):
    print("Function 2: Addition =", a + b)

def function3(n):
    print("Function 3: Square of", n, "=", n * n)

def function4(name):
    print("Function 4: Welcome,", name)

def function5(num):
    print("Function 5: Multiplication table of", num)
    for i in range(1, 6):
        print(num, "x", i, "=", num * i)


function1()
function2(10, 20)
function3(6)
function4("Sriram")
function5(3)