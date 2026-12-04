#!/bin/env python3

from functools import cache

def fib_simp(n):
    if n == 0: return 1
    if n == 1: return 1

    return fib_simp(n-1) + fib_simp(n-2)

@cache
def fib_cache(n):
    if n == 0: return 1
    if n == 1: return 1

    return fib_cache(n-1) + fib_cache(n-2)

print(fib_cache(66))
