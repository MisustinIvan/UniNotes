#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 5.")

= Zadání:
Uvažujme elipsu $x^2 + 4y^2 = 1$. Jaká je největší plocha obdélníku se stranami rovnoběžnými s osami ležícího uvnitř této elipsy?

= Řešení:
Vyjádříme $y$ v závislosti na $x in [-1,1]$:

$
  x^2 + 4y^2 & = 1 \
        4y^2 & = 1 - x^2 \
           y & = sqrt((1 - x^2)/4) \
$

dále vyjádříme plochu tohoto obdélníku

$
  S(x) = 4 x sqrt((1 - x^2)/4) = 2 x sqrt(1-x^2) = sqrt(4x^2 - 4x^4)\
$

Nalezneme body podezřelé z extrémů vypočítáním nulových bodů první derivace:

$
                               S'(x) & = 1/2 1/sqrt(4x^2 - 4x^4) (8x - 16 x^3) = (8x - 16x^3)/(2 sqrt(4x^2 - 4x^4)) \
                               S'(x) & = 0 \
  (8x - 16x^3)/(2 sqrt(4x^2 - 4x^4)) & = 0 \
                          8x - 16x^3 & = 0 \
                        x(8 - 16x^2) & = 0 \
                                 x_1 & = 0 " - pro tuto hodnotu ale není výraz definován, plocha bude 0" \
                          8 - 16 x^2 & = 0 \
                                   x & = pm 1/sqrt(2) " - ze symetrie obdélníku stejné" \
$

jediný bod, který nás zajímá je tedy $x = 1/sqrt(2)$

Pro lokální maximum potřebujeme konkávnost v tomto bodě, spočítáme tedy druhou derivaci a dosadíme:

$
  S''(x) & = ((8 - 48x^2)(2 sqrt(4x^2 - 4x^4)) - (8x - 16x^3)(1/sqrt(4x^2 - 4x^4))(8x - 16x^3))/(4 sqrt(4x^2 - 4x^4)^2) \
  & = ((8 - 48x^2)(2 sqrt(4x^2 - 4x^4)) - ((8x - 16x^3)^2 sqrt(4x^2 - 4x^4))/(4x^2 - 4x^4))/(4 sqrt(4x^2 - 4x^4)^2)\
  & = ((16 - 96x^2) - ((8x - 16x^3)^2)/(4x^2 - 4x^4))/(4 sqrt(4x^2 - 4x^4))\
$

$
  S''(1/sqrt(2)) & = (16 - 48 - ((8/sqrt(2) - 16/(2 sqrt(2)))^2)/(4 dp 1/2 - 4 dp 1/4))/(4 sqrt(4 dp 1/2 - 4 dp 1/4)) \
  S''(1/sqrt(2)) & = (16 - 48)/(4 sqrt(2 - 1)) \
  S''(1/sqrt(2)) & = -32/4 \
  S''(1/sqrt(2)) & = -8 \
$

Druhá derivace nabývá záporných hodnot v bodě $x=1/sqrt(2)$, zkoumaná funkce plochy je tedy v tomto bodě konkávní a nabývá v tomto bodě lokálního maxima.

Plocha bude:

$
  S(1/sqrt(2)) = sqrt(4 dp 1/2 - 4 dp 1/4) = sqrt(2 - 1) = underline(underline(1))\
$
