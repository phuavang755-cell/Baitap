n = int(input("Nhap mot so nguyen: "))

if n < 2:
    la_so_nguyen_to = False
else:
    la_so_nguyen_to = True
    for i in range(2, int(n ** 0.5) + 1):
        if n % i == 0:
            la_so_nguyen_to = False
            break

if la_so_nguyen_to:
    print(f"{n} la so nguyen to")
else:
    print(f"{n} khong phai la so nguyen to")
