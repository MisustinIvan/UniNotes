#import "@local/mod:0.1.0": *
#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 8.")

*Zadání*

Uvažujme matici $A in RR^(n times n)$, v níž je obsažená $k times l$ podmatice, která je nulová. Ukažte, že pokud $k + l > n$, musí být determinant matice $A$ roven nule.

*Řešení*

Pro triviální případy kdy $k = n$ nebo $l = n$ je důsledek zřejmý (máme nulový sloupec nebo řádek). Zaměříme se tedy na netriviální případy, kde $k,l < n$.

Představme si libovolnou takovou matici, např.

$
  A = mat(
    a, b, c, d, e;
    f, 0, 0, 0, g;
    h, 0, 0, 0, i;
    j, 0, 0, 0, k;
    l, m, n, o, p;
  )
$

Tuto nulovou podmatici si mohu libovolně přesunout (samozřejmě s tím že přesouvám celé řádky a sloupce) třeba do jednoho rohu matice, jelikož prohození řádku nebo sloupce jen mění znaménko determinantu.

$
  A => mat(
    a, e, b, c, d;
    l, p, m, n, o;
    f, g, 0, 0, 0;
    h, i, 0, 0, 0;
    j, k, 0, 0, 0;
  )
$

Uvědomíme si, že pro to abych měl v tomto případě nějaký prvek determinantu nenulový, musí platit následující podmínky:

Představíme-li si podmatice nalevo a nad naší nulovou podmaticí, musí mít následující rozměry:
- Pro levou podmatici o rozměrech $k times (n - l)$ potřebujeme, aby měla minimálně $k$ sloupců, tedy $k <= n-l$ (jinak bychom museli vzít nějaký prvek z nulové podmatice).
- Analogicky pro horní podmatici o rozměrech $(n - k) times l$ potřebujeme, aby měla minimálně $l$ řádků, tedy $l <= n-k$.

Sečtením obou nerovností dostáváme podmínku pro možnost nenulového determinantu:

$
    k + l & <= 2n - l - k \
  2k + 2l & <= 2n \
    k + l & <= n \
$
A tedy podmínka pro nulový determinant:
$
  k + l > n \
$
