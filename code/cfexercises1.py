
def foo_1(x):
    """Return the square root of a non-negative number x."""
    return x ** 0.5


def foo_2(x, y):
    """Return the larger of the two numbers x and y."""
    if x > y:
        return x
    return y


def foo_3(x, y, z):
    """Return the three numbers x, y and z in ascending order as a list."""
    if x > y:
        x, y = y, x
    if x > z:
        x, z = z, x
    if y > z:
        y, z = z, y
    return [x, y, z]


def foo_4(x):
    """Return the factorial of a non-negative integer x using a for loop."""
    result = 1
    for i in range(1, x + 1):
        result = result * i
    return result


def foo_5(x):
    """Return the factorial of a non-negative integer x using recursion."""
    if x == 0 or x == 1: #change this cause the old code cannot handle with 0!=1
        return 1
    return x * foo_5(x - 1)


def foo_6(x):
    """Return the factorial of a non-negative integer x using a while loop."""
    facto = 1
    while x >= 1:
        facto = facto * x
        x = x - 1
    return facto


if __name__ == "__main__":
    print(foo_1(9))
    print(foo_2(3, 5))
    print(foo_3(3, 1, 2))

    print(foo_4(5))
    print(foo_5(5))
    print(foo_6(5))

    print(foo_4(0))
    print(foo_5(0))
    print(foo_6(0))

    print(foo_4(1))
    print(foo_5(1))
    print(foo_6(1))


