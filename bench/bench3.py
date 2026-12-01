"""Батл №3: ещё 10 базовых задач Python. Запуск: python bench3.py <тест> <размер>"""

import sys
import time


def run(name, limit):
    if name == "upper":
        result = 0
        for _ in range(limit):
            result += len("ABCDEFGH".lower())
        return result
    if name == "find":
        haystack = "abcdefghij" * 100
        result = 0
        for _ in range(limit):
            result += haystack.find("jkl") + 1
        return result
    if name == "slice":
        text = "abcdefghij" * 100
        result = 0
        for _ in range(limit):
            result += len(text[0:5])
        return result
    if name == "insert_front":
        values = []
        for index in range(limit):
            values.insert(0, index)
        return len(values)
    if name == "remove_mid":
        values = list(range(limit))
        for _ in range(limit):
            values.pop(0)
        return len(values)
    if name == "dict_remove":
        data = {}
        for index in range(limit):
            data[str(index)] = index
        for index in range(limit):
            del data[str(index)]
        return len(data)
    if name == "sum_squares":
        total = 0
        for index in range(limit):
            total += index * index
        return total
    if name == "to_str":
        result = 0
        for index in range(limit):
            result += len(str(index))
        return result
    if name == "sort_sorted":
        values = list(range(limit))
        values.sort()
        return values[limit // 2]
    if name == "nested3":
        total = 0
        for a in range(limit):
            for b in range(limit):
                for c in range(limit):
                    total += (a + b + c) % 7
        return total
    raise SystemExit("неизвестный тест: " + name)


def main():
    name = sys.argv[1]
    limit = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    started = time.perf_counter()
    result = run(name, limit)
    elapsed = int((time.perf_counter() - started) * 1_000_000)
    print(f"{name}\t{elapsed}\t{result}")


if __name__ == "__main__":
    main()
