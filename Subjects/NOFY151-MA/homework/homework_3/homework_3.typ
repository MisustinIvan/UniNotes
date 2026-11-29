#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 3.")

= Zadání:
Spočtěte
$
  integral (1 + abs(x))sqrt(9 + x^2) dif x\
$

na maximálních možných intervalech a tyto intervaly určete.

= Řešení:
Poznatek: zkoumaná funkce je definována a spojitá na $RR$, jen v $0$ nemá derivaci.

$
  integral (1 + abs(x))sqrt(9 + x^2) dif x & = integral sqrt(9 + x^2) dif x + integral abs(x) sqrt(9 + x^2) dif x \
$

Výsledek bude součtem těchto dílčích integrálů, spočítám si je tedy nejprve zvlášť.

#pb()
== 1. integrál

$
        & integral sqrt(9 + x^2) dif x \
        \
        & "substituce:" \
      x & = 3 sinh t \
      t & = arcsinh(x/3) \
  dif x & = 3 cosh t dif t \
        \
        & = integral sqrt(9 + 9 sinh^2 t) space 3 cosh t dif t \
        & = integral 3 sqrt(1 + sinh^2 t) space 3 cosh t dif t \
        & = 9 integral sqrt(cosh^2 t) space cosh t dif t \
        & = 9 integral cosh^2 t dif t \
        \
        & "per partes:" \
      f & = cosh t \
     f' & = sinh t \
     g' & = cosh t \
      g & = sinh t \
        \
        & = 9 sinh t cosh t - 9 integral sinh^2 t dif t \
        & = 9 sinh t cosh t - 9 integral (cosh^2 t - 1) dif t \
        & = 9 sinh t cosh t - 9 integral cosh^2 t dif t + 9 integral 1 dif t \
        & = 9 sinh t cosh t - 9 integral cosh^2 t dif t + 9 t \
$

tedy:
$
   9 integral cosh^2 t dif t & = 9 sinh t cosh t - 9 integral cosh^2 t dif t + 9 t \
  18 integral cosh^2 t dif t & = 9 sinh t cosh t + 9 t \
     integral cosh^2 t dif t & = 1/2 sinh t cosh t + 1/2 t \
$

#pb()
dosadíme:
$
  integral sqrt(9 + x^2) dif x & = 9 integral cosh^2 t dif t = 9/2 sinh t cosh t + 9/2 t \
                               & = 9/2 sinh(arcsinh(x/3)) cosh (arcsinh(x/3)) + 9/2 arcsinh(x/3) \
                               & = 9/2 x/3 cosh (arcsinh(x/3)) + 9/2 arcsinh(x/3) \
                               & = 3/2 x sqrt(1 + sinh(arcsinh(x/3))^2) + 9/2 arcsinh(x/3) \
                               & = 3/2 x sqrt(1 + x^2/9) + 9/2 arcsinh(x/3) \
                               & = x/2 sqrt(9 + x^2) + 9/2 arcsinh(x/3) + C \
$

#pb()
== 2. integrál

$
        & integral abs(x) sqrt(9 + x^2) dif x \
        \
        & "substituce" \
      t & = 9 + x^2 \
  dif t & = 2 x dif x \
  dif x & = 1/(2x) dif t \
        \
        & = integral abs(x) sqrt(t) 1/(2x) dif t \
        & = 1/2 integral sgn(x) sqrt(t) dif t \
$

=== pro $x < 0$
$
  & integral abs(x) sqrt(9 + x^2) dif x \
  & = - 1/2 integral sqrt(t) dif t \
  & = - 1/2 integral t^(1/2) dif t \
  & = - 1/2 t^(3/2)/(3/2) \
  & = - 1/3 t^(3/2) \
  & = - 1/3 (9 + x^2)^(3/2) + C_1 \
$
=== pro $x > 0$
$
  & integral abs(x) sqrt(9 + x^2) dif x \
  & = 1/2 integral sqrt(t) dif t \
  & = 1/2 integral t^(1/2) dif t \
  & = 1/2 t^(3/2)/(3/2) \
  & = 1/3 (9 + x^2)^(3/2) + C_2 \
$

#pb()
Slepíme v $x = 0$

$
  - 1/3 9^(3/2) + C_1 & = 1/3 9^(3/2) + C_2 \
            - 9 + C_1 & = 9 + C_2 \
            C_1 - C_2 & = 18 \
$

takže tedy např.

$
  integral abs(x) sqrt(9 + x^2) dif x & = sgn(x) (1/3 (9 + x^2)^(3/2) - 9) + C
$

Nakonec sečteme dílčí integrály:

$
  F(x) & = integral sqrt(9 + x^2) dif x + integral abs(x) sqrt(9 + x^2) dif x \
       & = underline(underline(x/2 sqrt(9 + x^2) + 9/2 arcsinh(x/3) + sgn(x) (1/3 (9 + x^2)^(3/2) - 9) + C)) \
$

na maximálním intervalu $RR$
