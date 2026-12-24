var = 5
def func():
    var = 7
    global var2
    var2 = 10
    print(var, var2)
func()
