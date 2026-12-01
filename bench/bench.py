"""10 бенчмарков Python — те же задачи и размеры, что в bench.kor.

Запуск: python bench.py <имя теста>
Печатает: имя, миллисекунды, контрольный результат.
"""

import sys
import time


def bench_sum():
    total = 0
    for index in range(30_000_000):
        total += index
    return total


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


def bench_primes():
    count = 0
    for value in range(2, 30001):
        if is_prime(value):
            count += 1
    return count


def bench_fib():
    a, b = 0, 1
    for _ in range(35):
        a, b = b, a + b
    return a


def bench_sort():
    values = []
    seed = 42
    for _ in range(100_000):
        seed = (seed * 1103515245 + 12345) % 2147483648
        values.append(seed)
    values.sort()
    return values[50_000]


def bench_strings():
    text = ""
    for _ in range(20_000):
        text += "x"
    return len(text)


def bench_list():
    values = []
    for index in range(500_000):
        values.append(index)
    return len(values)


def bench_dict():
    data = {}
    for index in range(200_000):
        data[str(index)] = index
    total = 0
    for index in range(200_000):
        total += data[str(index)]
    return total


def bench_matrix():
    total = 0
    for row in range(1500):
        for column in range(1500):
            total += (row * column) % 7
    return total


def gcd(left, right):
    while right != 0:
        left, right = right, left % right
    return left


def bench_gcd():
    total = 0
    for index in range(1, 1_000_001):
        total += gcd(index, 7919)
    return total


BENCHMARKS = {
    "sum": bench_sum,
    "primes": bench_primes,
    "fib": bench_fib,
    "sort": bench_sort,
    "strings": bench_strings,
    "list": bench_list,
    "dict": bench_dict,
    "matrix": bench_matrix,
    "gcd": bench_gcd,
}


def main():
    if len(sys.argv) < 2:
        print("укажи тест: " + ", ".join(BENCHMARKS))
        return

    name = sys.argv[1]
    benchmark = BENCHMARKS.get(name)
    if benchmark is None:
        print("неизвестный тест: " + name)
        return

    started = time.perf_counter()
    result = benchmark()
    elapsed = (time.perf_counter() - started) * 1000000.0
    print(f"{name}\t{elapsed:.0f}\t{result}")


if __name__ == "__main__":
    main()
