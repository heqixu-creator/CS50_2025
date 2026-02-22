from cs50 import get_int


def main():
    n = get_positive_int()
    for k in range(n):
        print_space(n - k - 1)
        print_hash(k + 1)


def get_positive_int():
    while True:
        n = get_int("Height:")
        if n > 0 and n <= 8:
            return n


def print_space(count):
    for i in range(count):
        print(" ", end="")


def print_hash(count):
    for j in range(count):
        print("#", end="")
    print()


main()
