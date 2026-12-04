#!/bin/env python3
from numba import njit
import numpy as np
import matplotlib.pylab as plt
'''
Kreslení aproximačních polynomů...

Pro n+1 bodů vypočítat koeficienty aproximačních polynomů řádu 0...n a vykreslit je.
'''

@njit
def polyfit(x, y, deg):
    assert 0 <= deg <= x.size, 'polyfit: Invalid polynomial degree'

    m = deg
    n = x.size - 1

    sum_y = np.empty(m + 1)
    sum_x = np.empty(m*2 + 1)
    x_c = np.ones(n + 1)

    for i in range(m*2 + 1):
        sum_x[i] = x_c.sum()
        if i <= m:
            sum_y[i] = (y*x_c).sum()
            x_c *= x


    # construct Gram matrix
    G = np.empty((m + 1, m + 1))
    for i in range(m + 1):
        for j in range(m + 1):
            G[i,j] = sum_x[i+j]

    c = np.linalg.solve(G, sum_y)
    return c[::-1]

def random_values(n, max):
    y = [(np.random.random() *2* max)-max for _ in range(n)]
    x = [*range(n)]
    return np.asarray(x),np.asarray(y)

def main():
    n = 5
    y_max = 8

    x,y = random_values(n+1, y_max)

    p = polyfit(x,y,n)

    print(p)


    pass

if __name__ == "__main__":
    main()
