# Бенчмарк Python: сумма i % 7 для i от 1 до n.
# Парная программа — bench/bench.kor, алгоритм один и тот же.
n = 20000000
total = 0
i = 1

while i <= n:
    total += i % 7
    i += 1

print(total)
