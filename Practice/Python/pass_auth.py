user_name = "abc"
password = "123"
user_in = input("username: ")
password_in = input("password: ")
if (user_in == user_name):
    if (password == password_in):
        print("autheniticated")
    else:
        print("wrong password")
else:
    print("No such username exists")
