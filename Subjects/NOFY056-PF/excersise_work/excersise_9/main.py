#!/bin/env python3

'''
Polynomická interpolace pro n bodů ve 2D

Chceme interpolační polynom procházející všemi body přesně.
Pro n+1 bodů nám stačí polynom n-tého stupně.

Dostáváme n+1 lineárních rovnic pro n+1 neznámých koeficientů.
'''

# %%

from os import PathLike

import numpy as np

# %%

'''
Loading the input dataset from a file:
'''

def load_input(file: str):
    n = 0
    with open(file) as f:
        for line in f: n+=1
    n -= 1

    x = np.zeros(n+1)
    y = np.zeros(n+1)

    with open(file) as f:
        for i, line in enumerate(f):
            (x[i], y[i]) = line.split(",")

    return x,y

# %%

'''
Load the dataset...
'''

(x,y) = load_input("./input.dat")
print(x)
print(y)

# %%
'''
Run numpy polyfit
'''

p = np.polyfit(x, y, len(x)-1)
print(p)

# %%
'''
Creating some sample values for our polynomial to plot
'''

x_i = np.linspace(x[0], x[-1], len(x)*10)
y_i = np.polyval(p, x_i)


# %%
'''
Plot our data, including the points interpolated by the polynomial.
'''

import matplotlib.pyplot as plt

plt.plot(x, y, 'o', x_i, y_i)
plt.show()
