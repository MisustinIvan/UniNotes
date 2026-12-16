#import "@local/mod:0.1.0": *
#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 9.")

*Zadání*
Pro matici

$
  A = mat(
    0, 1, 1, dots, 1;
    1, 0, 1, dots, 1;
    1, , dots.down, , 1;
    dots.v, , , dots.down, 1;
    1, 1, dots, 1, 0;
  )
$

určete element její inverzní matice $inv(A)$ na pozici $1n$.

*Řešení*

Víme, že $inv(A)_(i,j) = 1/(det A) adj A_(i,j) = 1/(det A) (-1)^(i+j) det A_(j,i)$, tedy náš hledaný element je:

$inv(A)_(1n) = 1/det(A) (-1)^(n+1) det A_(n 1)$

Musíme tedy spočítat determinant $A$.

Na matici $A$ můžeme provést následující úpravy(přičtení všech řádků k prvnímu, vytknutí $n-1$ a odečtení prvního řádku od všech ostatních):

$
  det A = det mat(
    0, 1, 1, dots, 1;
    1, 0, 1, dots, 1;
    1, , dots.down, , 1;
    dots.v, , , dots.down, 1;
    1, 1, dots, 1, 0;
  ) & = det mat(
        n-1, n-1, n-1, dots, n-1;
        1, 0, 1, dots, 1;
        1, , dots.down, , 1;
        dots.v, , , dots.down, 1;
        1, 1, dots, 1, 0;
      ) \
  = (n-1) det mat(
    1, 1, 1, dots, 1;
    1, 0, 1, dots, 1;
    1, , dots.down, , 1;
    dots.v, , , dots.down, 1;
    1, 1, dots, 1, 0;
  ) & = (n-1) det mat(
        1, 1, 1, dots, 1;
        0, -1, 0, dots, 0;
        0, , dots.down, , 0;
        dots.v, , , dots.down, 0;
        0, 0, dots, 0, -1;
      )
$

A determinant horní trojúhelníkové matice:

$
  det A = (n-1) (-1)^(n-1)
$


Pro prvek $inv(A)$ na pozici $1n$ máme tedy:

$
  inv(A)_(1n) & = 1/det(A)(-1)^(n+1) det A_(n 1) \
              & = 1/((n-1)(-1)^(n-1))(-1)^(n+1) det A_(n 1) \
              & = ((-1)^(n+1))/((n-1)(-1)^(n-1)) det A_(n 1) \
              & = (-1)^2/(n-1) det A_(n 1) \
              & = 1/(n-1) det A_(n 1) \
$

Ještě tedy musíme spočítat $det A_(n 1)$, což je pro nějakou matici po úpravě na následující tvar a rozvoji podle posledního sloupce např.

$
  det mat(
    1, 1, 1, 1;
    0, 1, 1, 1;
    1, 0, 1, 1;
    1, 1, 0, 1;
  ) = det mat(
    1, 1, 1, 1;
    -1, 0, 0, 0;
    0, -1, 0, 0;
    0, 0, -1, 0;
  ) = (-1)^(3) dp (-1)^(1 + 4) = 1
$

tedy obecně je

$
  det A_(n 1) = (-1)^(n-2) dp (-1)^(1+n-1) = (-1)^(2 n -2) = 1
$

A tedy pro prvek (samozřejmě musí platit $n>=2$)

$
  inv(A)_(1n) & = 1/(n-1) det A_(n 1) \
              & = 1/(n-1) 1 \
              & = 1/(n-1) \
$
