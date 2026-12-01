import sys, time

def bench_sum(limit, cell):
    total = 0
    for index in range(limit):
        total += index + cell[0]
    return total

def bench_fib_rec(n):
    if n < 2:
        return n
    return bench_fib_rec(n - 1) + bench_fib_rec(n - 2)

def bench_nested(limit):
    total = 0
    for row in range(limit):
        for column in range(limit):
            total += (row * column) % 7
    return total

name = sys.argv[1]
start = time.perf_counter()
if name == "sum":
    result = bench_sum(30_000_000, [0])
elif name == "fib_rec":
    result = bench_fib_rec(30)
else:
    result = bench_nested(1500)
print(f"{name}\t{int((time.perf_counter() - start) * 1_000_000)}\t{result}")
