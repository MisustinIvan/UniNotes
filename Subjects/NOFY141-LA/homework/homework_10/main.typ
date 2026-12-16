#import "@local/mod:0.1.0": *
#show: boilerplate

#align(right)[Ivan Mišustin]
#title("Domácí úkol 10.")

*Zadání*

Reálná $5 times 5$ matice $A$ má spektrum $sigma = {1,2,3,4,5}$. Určete spektrum matice $adj A$.

*Řešení*

Pro $adj(A)$ platí následující vztah:
$
   inv(A) & = 1/(det A) adj(A) \
  I det A & = adj(A) A \
   adj(A) & = det A space inv(A) \
$

Z invariantnosti determinantu podobných matic plyne:

$
  det A = det diag(1, 2, 3, 4, 5) = 120
$

A tedy:

$
  adj(A) & = 120 space inv(A) \
$

Pro spektrum $inv(A)$ pak platí:

$
  sigma(inv(A)) = {1/1, 1/2, 1/3, 1/4, 1/5}
$

a tedy spektrum $adj(A)$ bude:

$
  sigma(adj(A)) = {120, 120/2, 120/3, 120/4, 120/5} = {120, 60, 40, 30, 24}
$
