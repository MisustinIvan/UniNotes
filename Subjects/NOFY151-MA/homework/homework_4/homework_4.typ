#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 4.")

= Zadání:
Nalezněte obecné řešení rovnice:

$
  y'' - y = (e^x - e^(-x))/(e^x + e^(-x)) + x
$

= Řešení:

$
  y'' - y & = (e^x - e^(-x))/(e^x + e^(-x)) + x \
  y'' - y & = tanh(x) + x \
$

je definována na $RR$.

Začneme řešením homogenní rovnice

$
       y'' - y & = 0 \
  lambda^2 - 1 & = 0 \
        lambda & = pm 1 \
             K & = {-1; 1} \
$

Fundamentální systém je:

$
  "FS" & = {e^(-x); e^x} \
$

A tedy

$
  y_h (x) & = A e^x + B e^(-x) sq A,B in RR; sq x in RR
$

Partikulární řešení vypočítáme variací konstant:

$
  C_1 ' e^x + C_2 ' e^(-x) & = 0 \
  C_1 ' e^x - C_2 ' e^(-x) & = tanh(x) + x \
                           \
  dmat(
    e^x, e^(-x), |, 0;
    e^x, -e^(-x), |, tanh(x) + x
  ) ~ dmat(
    e^x, e^(-x), |, 0;
    0, -2e^(-x), |, tanh(x) + x
  ) \
  ~ dmat(
    e^x, 0, |, (tanh(x) + x)/2;
    0, -2e^(-x), |, tanh(x) + x
  )
  ~ dmat(
    1, 0, |, (tanh(x) + x)/(2 e^x);
    0, 1, |, (tanh(x) + x)/(-2e^(-x))
  ) \
$

z toho dostávám derivace:
$
  C_1 ' & = (tanh(x) + x)/(2 e^x) \
  C_2 ' & = (tanh(x) + x)/(-2 e^(-x)) \
$

#pb()

integruji:
$
    C_1 & = integral (tanh(x) + x)/(2 e^x) dif x \
        & =1/2 integral tanh(x)/e^x + x/e^x dif x \
        & =1/2 integral tanh(x)/e^x dif x + 1/2 integral x/e^x dif x \
        & =1/2 integral e^(-x) (e^x - e^(-x))/(e^x + e^(-x)) dif x + 1/2 integral x e^(-x) dif x \
        & =1/2 integral e^(-x) (1 - e^(-2x))/(1 + e^(-2x)) dif x + 1/2 integral x e^(-x) dif x \
        \
        & "substituce" \
      t & = e^(-x) \
  dif t & = - e^(-x) dif x \
  dif x & = - e^(x) dif t \
        \
        & = - 1/2 integral (1 - t^2)/(1 + t^2) dif t + 1/2 integral x e^(-x) dif x \
        & = - 1/2 integral -1 + 2/(1+t^2) dif t + 1/2 integral x e^(-x) dif x \
        & = - 1/2 (-t + 2arctan(t)) + 1/2 integral x e^(-x) dif x \
        & = t/2 - arctan(t) + 1/2 integral x e^(-x) dif x \
        & = e^(-x)/2 - arctan(e^(-x)) + 1/2 integral x e^(-x) dif x \
        \
        & "per partes" \
     f' & = e^(-x) \
      f & = - e^(-x) \
      g & = x \
     g' & = 1 \
        \
        & = e^(-x)/2 - arctan(e^(-x)) - 1/2 x e^(-x) + 1/2 integral e^(-x) dif x \
        & = e^(-x)/2 - arctan(e^(-x)) - 1/2 x e^(-x) - 1/2 e^(-x) \
        & = - arctan(e^(-x)) - 1/2 x e^(-x) \
$

#pb()
$
        C_2 & = integral (tanh(x) + x)/(-2 e^(-x)) dif x \
            & = -1/2 integral e^x (tanh(x) + x) dif x \
            & = -1/2 integral (e^x tanh(x) + x e^x) dif x \
            & = -1/2 integral e^x tanh(x) dif x -1/2 integral x e^x dif x \
            & = -1/2 integral e^x tanh(x) dif x - 1/2 (x e^x - e^x) \
            & = -1/2 integral e^x (e^(2x) -1)/(e^(2x) + 1) dif x - 1/2 (x e^x - e^x) \
            \
            & "substituce" \
        e^x & = t \
  e^x dif x & = dif t \
      dif x & = e^(-x) dif t \
            \
            & = -1/2 integral (t^2 -1)/(t^2 + 1) dif t - 1/2 (x e^x - e^x) \
            & = -1/2 integral (1 - 2/(t^2 + 1)) dif t - 1/2 (x e^x - e^x) \
            & = -1/2 (t - 2 arctan(t)) - 1/2 (x e^x - e^x) \
            & = -1/2 e^x + arctan(e^x) - 1/2 (x e^x - e^x) \
            & = arctan(e^x) - 1/2 x e^x \
$

nakonec dosadíme:

$
  y(x) & = y_p (x) + y_h (x) \
  y(x) & = C_1 e^x + C_2 e^(-x) + A e^x + B e^(-x) \
  y(x) & = (- arctan(e^(-x)) - 1/2 x e^(-x)) e^x + (arctan(e^x) - 1/2 x e^x) e^(-x) + A e^x + B e^(-x) \
  y(x) & = - e^x arctan(e^(-x)) - 1/2 x + e^(-x) arctan(e^x) - 1/2 x + A e^x + B e^(-x) \
  y(x) & = - e^x arctan(e^(-x)) + e^(-x) arctan(e^x) - x + A e^x + B e^(-x) \
  y(x) & = e^(-x) arctan(e^x) - e^x arctan(e^(-x)) - x + A e^x + B e^(-x); sq A,B in RR, x in RR \
$
