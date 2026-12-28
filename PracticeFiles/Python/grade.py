marks = int(input("Marks: "))
match marks:
    case n if 90 <= n <= 100:
        print("A")
    case n if 75 <= n < 90:
        print("B")
    case n if 60 <= n < 75:
        print("C")
    case n if 40 <= n < 60:
        print("D")
    case n if n < 40:
        print("Fail")