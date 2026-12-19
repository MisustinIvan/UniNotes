#import "@local/mod:0.1.0": *
#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 11.")

*Zadání*

Určete dimenzi $V, W, V inter W, V + W <= RR^5$ v závislosi na $lambda in RR$:

$
  V & = span(mat(1, 2, 1, 0, 1), mat(2, 1, 2, 3, -1), mat(1, 1, 1, 1, lambda)) \
  W & = span(mat(1, 3, 1, -1, 1), mat(2, 6, 2, -2, 0))
$


*Řešení*

Nejprve určíme dimenze $V,W$ jako hodnost matic s vektory v řádcích:

$
  dim W = rank mat(
    1, 3, 1, -1, 1;
    2, 6, 2, -2, 0
  ) = rank mat(1, 3, 1, -1, 1; 0, 0, 0, 0, -2) = 2
$

a

$
   dim V & = rank mat(
             1, 2, 1, 0, 1;
             2, 1, 2, 3, -1;
             1, 1, 1, 1, lambda
           ) = rank mat(
             1, 2, 1, 0, 1;
             0, -3, 0, 3, -3;
             0, -1, 0, 1, lambda-1
           ) = rank mat(
             1, 2, 1, 0, 1;
             0, -3, 0, 3, -3;
             0, 0, 0, 0, lambda
           ) \
  lambda & = 0 => dim V = 2 \
  lambda & != 0 => dim V = 3 \
$

A dále určíme $dim V+W$ v závislosti na $lambda$, pak podle věty o dimenzi součtu a průniku dvojice podprostorů určíme $dim V inter W$

$
  dim V+W & = rank mat(
              1, 3, 1, -1, 1;
              2, 6, 2, -2, 0;
              1, 2, 1, 0, 1;
              2, 1, 2, 3, -1;
              1, 1, 1, 1, lambda
            ) = rank mat(
              1, 3, 1, -1, 1;
              0, 0, 0, 0, -2;
              0, -1, 0, 1, 0;
              0, -5, 0, 5, -3;
              0, -2, 0, 2, lambda -1;
            ) = rank mat(
              1, 3, 1, -1, 1;
              0, 0, 0, 0, -2;
              0, -1, 0, 1, 0;
              0, 0, 0, 0, 0;
              0, 0, 0, 0, lambda-1;
            ) \
          & = rank mat(
              1, 3, 1, -1, 1;
              0, -1, 0, 1, 0;
              0, 0, 0, 0, -2;
              0, 0, 0, 0, 0;
              0, 0, 0, 0, 0;
            ) = 3
$

A tedy podle věty o dimenzi součtu a průniku dvojice podprostorů:
- pro $lambda = 0$ $ dim V+W + dim V inter W & = dim V + dim W \
        3 + dim V inter W & = 2 + 2 \
            dim V inter W & = 1 \ $
- pro $lambda != 0$ $ dim V+W + dim V inter W & = dim V + dim W \
        3 + dim V inter W & = 3 + 2 \
            dim V inter W & = 2 \ $
