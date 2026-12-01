"""Батл №2: 20 тестов Python. Запуск: python bench2.py <тест> <размер>"""

import json
import os
import sys
import time


def is_prime(value):
    prime = True
    if value < 2:
        prime = False
    divisor = 2
    while divisor * divisor <= value:
        if value % divisor == 0:
            prime = False
        divisor += 1
    return prime


def fib_iter(n):
    a, b = 0, 1
    for _ in range(n):
        a, b = b, a + b
    return a


def fib_rec(n):
    if n < 2:
        return n
    return fib_rec(n - 1) + fib_rec(n - 2)


def gcd(left, right):
    while right != 0:
        left, right = right, left % right
    return left


def rec_sum(values, index):
    if index == 0:
        return values[0]
    return values[index] + rec_sum(values, index - 1)


class Point:
    __slots__ = ("x", "y")

    def __init__(self, x, y):
        self.x = x
        self.y = y


def run(name, limit):
    if name == "sum":
        total = 0
        for index in range(limit):
            total += index
        return total
    if name == "primes":
        count = 0
        for value in range(2, limit + 1):
            if is_prime(value):
                count += 1
        return count
    if name == "fib_iter":
        return fib_iter(limit)
    if name == "fib_rec":
        return fib_rec(limit)
    if name == "sort_num":
        values = []
        seed = 42
        for _ in range(limit):
            seed = (seed * 1103515245 + 12345) % 2147483648
            values.append(seed)
        values.sort()
        return values[limit // 2]
    if name == "list_append":
        values = []
        for index in range(limit):
            values.append(index)
        return len(values)
    if name == "list_pop":
        values = list(range(limit))
        total = 0
        while values:
            total += values.pop()
        return total
    if name == "dict":
        data = {}
        for index in range(limit):
            data[str(index)] = index
        total = 0
        for index in range(limit):
            total += data[str(index)]
        return total
    if name == "concat":
        text = ""
        for _ in range(limit):
            text += "x"
        return len(text)

    if name == "sort_str":
        parts = []
        seed = 7
        for _ in range(limit):
            seed = (seed * 1103515245 + 12345) % 2147483648
            parts.append("k" + str(seed))
        parts.sort()
        return len(parts[limit // 2])
    if name == "split":
        big = ",".join(["chunk"] * 1000)
        total = 0
        for _ in range(limit):
            total += len(big.split(","))
        return total
    if name == "nested":
        total = 0
        for row in range(limit):
            for column in range(limit):
                total += (row * column) % 7
        return total
    if name == "gcd":
        total = 0
        for index in range(1, limit + 1):
            total += gcd(index, 7919)
        return total
    if name == "structs":
        total = 0
        for index in range(limit):
            point = Point(index, index * 2)
            total += point.x + point.y
        return total
    if name == "file":
        chunk = "0123456789" * 10000
        with open("bench_tmp.txt", "w", encoding="utf-8") as handle:
            handle.write(chunk)
        with open("bench_tmp.txt", "r", encoding="utf-8") as handle:
            text = handle.read()
        total = 0
        for _ in range(limit):
            total += len(text)
        os.remove("bench_tmp.txt")
        return total
    if name == "recursion":
        values = list(range(limit))
        return rec_sum(values, limit - 1)
    if name == "find":
        haystack = "abcdefghij" * 100
        total = 0
        for _ in range(limit):
            total += haystack.find("jkl")
            total += 1
        return total
    if name == "json":
        total = 0
        for index in range(limit):
            encoded = json.dumps({"k": str(index)})
            parsed = json.loads(encoded)
            total += len(parsed["k"])
        return total
    raise SystemExit("неизвестный тест: " + name)


def main():
    name = sys.argv[1]
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    if name == "join":
        parts = []
        for _ in range(limit):
            parts.append("item")
        started = time.perf_counter()
        result = len(",".join(parts))
    else:
        started = time.perf_counter()
        result = run(name, limit)
    elapsed = int((time.perf_counter() - started) * 1_000_000)
    print(f"{name}\t{elapsed}\t{result}")


if __name__ == "__main__":
    main()
