while True:
    a = int(input("a: "))
    b = int(input("b: "))
    op = input("operation: ")
    match op:
        case "+":
            print(a + b)
        case "-":
            print(a - b)
        case "*":
            print(a * b)
        case "/":
            print (a / b)