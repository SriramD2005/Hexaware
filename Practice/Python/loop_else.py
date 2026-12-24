emp_ids = [1,3,10,2,4]
req_id = 9
for id in emp_ids:
    if (id == req_id):
        print("found")
        break
else:
    print("not found")