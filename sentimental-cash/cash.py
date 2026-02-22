from cs50 import get_float


n = -1
while n < 0:
    n = get_float("Change owed: ")
    n = n * 100


quarters = n // 25
n = n % 25


dimes = n // 10
n = n % 10


nickels = n // 5
n = n % 5


pennies = n // 1
n = n % 1

coins_used = quarters + dimes + nickels + pennies
print(f"{coins_used}")
