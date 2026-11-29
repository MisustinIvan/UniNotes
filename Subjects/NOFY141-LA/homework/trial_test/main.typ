#import "@local/mod:0.1.0": *

#show: boilerplate

=
+ Nechť $A, B in RR^(4 times 4)$ jsou dvě regulární matice. Pak
  + $crossmark$ $inv((A + B)) = inv(A) + inv(B)$
    - jelikož $A+B$ nemusí být regulární
  + $crossmark$ $inv((A B)) = inv(A) inv(B)$
    - $inv((A B)) = inv(B) inv(A)$
  + $crossmark$ $A B A B = A^2 B^2$
    - maticové násobení není komutativní
+ Nechť $A in RR^(3 times 5)$, $B in RR^(5 times 4)$. Pak
  + $checkmark$ Posloupnost sloupců matice $A B$ je lineárně závislá.
    - máme $3 times 4$ matici, takže maximální hodnost i počet nezávislých sloupců je $3$
  + $crossmark$ Posloupnost řádků matice $A B$ je lineárně nezávislá.
    - může, ale nemusí být
  + $checkmark$ Hodnost matice $A B$ je nejvýše $3$.
    - jedná se o $3 times 4$ matici, takže ano
+ Nechť $A in RR^(7 times 4)$ a $B$ vznikne z $A$ jednou elementární sloupcovou úpravou. Pak
  + $crossmark$ Jádra matic $A$ a $B$ se rovnají.
    - ESÚ nezachovávají jádro
  + $checkmark$ Sloupcové prostory matic $A$ a $B$ se rovnají.
    - ESÚ zachovávají sloupcový prostor
  + $crossmark$ Řádkové prostory matic $A$ a $B$ se rovnají.
    - ESÚ nezachovávají řádkový prostor
+ Nechť $A in RR^(5 times 2)$, $b in RR^5$ a mezi řešeními soustavy lineárních rovnic $A x = b$ jsou vektory $u = (1, 1)^T$ a $v = (2, 7)^T$. Pak
  + $checkmark$ Vektor $x = (1, 6)^T$ je řešením homogenní soustavy $A x = o$.
    - $A (v-u) = A v - A u = b - b = ar(0)$
  + $crossmark$ Vektor $x = (2, 2)^T$ je řešením soustavy $A x = b$.
  + $checkmark$ Vektor $x = (3, 13)^T$ je řešením soustavy $A x = b$.
    - $A (2v-u) = 2 A v - A u = 2b - b = b$

#pb()
=
Napište přesnou a úplnou definici pojmu podprostor vektorového prostoru. Pro následující podmnožiny v $RR^3$ rozhodněte, zda se jedná o podprostory:

- Podprostor vektorového prostoru $V$ nad $FF$ je $W subset.eq V; sq W != emptyset$ jestliže \ $forall r,s in FF; forall u,v in W : r u + s v in W$, tedy je tato množina uzavřena na lineární kombinace.

+ $(1, 2, 3)^T + span((1, 1, 1)^T, (0, 1, 2)^T)$
  - je podprostorem, jelikož vektor posunutí $(1,2,3)^T$ leží v $span((1, 1, 1)^T, (0, 1, 2)^T)$
+ ${(x, y, z)^T in RR^3 mid(|) x = 2y}$
  - je podprostorem, jedná se o rovinu v $RR^3$ procházející počátkem
+ ${(x, y, z)^T in RR^3 mid(|) x + y - 5z = 1}$
  - není podprostorem, neobsahuje nulový prvek($(x,y,z)^T = (0,0,0)^T$ nesplňuje rovnici)
+ ${(x, y, z)^T in RR^3 mid(|) x >= 0}$
  - není podprostorem, jelikož stačí vzít LK vektoru s nenulovým $x$ kde tento vektor vynásobím $-1$ a není v množině, není tedy uzavřená pro lineární kombinace
#pb()
=
Následující neplatné tvrzení pozměňte a přepište celé znovu tak, aby platilo: „Každou konečnou posloupnost $(u_1, u_2, dots, u_n)$ prvků vektorového prostoru $V$ konečné dimenze lze doplnit na bázi $V$.“ Uveďte konkrétní číselný protipříklad, proč tvrzení neplatí v původním znění.

- přepis: „Každou lineárně nezávislou posloupnost $(u_1, u_2, dots, u_n)$ prvků vektorového prostoru $V$ konečné dimenze lze doplnit na bázi $V$.“

- Původní tvrzení neplatí např. kvůli tomu, že pro prostor $V$ konečné dimenze $dim V$ má báze právě $dim V$ prvků. Tvrzení se nijak nezmiňuje o tom, že by tato posloupnost měla mít $<= dim V$ prvků nebo že by prvky měly být lineárně nezávislé. Další možnou změnou tohoto tvrzení by mohlo být, že jsme takovou posloupnost schopni doplnit na *množinu generátorů*.

např. $((1,1,1)^T, (1,1,1)^T)$ v $RR^3$ nejsme schopni doplnit na bázi, jelikož je tato posloupnost lineárně závislá.

#pb()
=
Formulujte větu o dimenzi jádra a obrazu matice včetně všech předpokladů. Ilustrujte ji na příkladě matice
$
  mat(
    0, 1, 2, 3;
    0, 2, 4, 6
  )
$

Pro matici $A in FF^(m times n)$ reprezentující lineární transformaci mezi prostory konečné dimenze platí: $dim im A + dim ker A = n equiv rank A + "n" A = n$.

matice
$
  mat(
    0, 1, 2, 3;
    0, 2, 4, 6
  )
$
je typu $2 times 4$, tedy $n = 4$

Spočítáme jádro a obraz.

$
  mat(
    0, 1, 2, 3;
    0, 2, 4, 6
  ) ~ mat(
    0, 1, 2, 3;
    0, 0, 0, 0
  ) & => im A = span((1,2)^T) \
    & => dim im A = 1 \
  mat(
    0, 1, 2, 3;
    0, 2, 4, 6
  ) ~ mat(
    0, 1, 2, 3;
    0, 0, 0, 0
  ) & => ker A = span((1, 0, 0 ,0)^T, (0, -2, 1, 0)^T, (0,-3, 0, 1)^T) \
    & => dim ker A = 3
$

a tedy $dim im A + dim ker A = 1 + 3 = 4 = n$


#pb()
=
Najděte nějaké matice $A, B, C in RR^(2 times 2)$, které nejsou diagonální (speciálně tedy žádná z nich není rovna jednotkové nebo nulové matici) a vyhovují následujícím podmínkám:

+ $A^2 = 0$.
  $
      A & = dmat(
            a_11, a_12;
            a_21, a_22
          ) \
    A^2 & = dmat(
            a_11^2 + a_12 a_21, a_11 a_12 + a_12 a_22;
            a_21 a_11 + a_22 a_21, a_22^2 + a_21 a_12
          ) = dmat(0, 0; 0, 0) \
  $
  - např
  $
    A & = mat(
          0, 1;
          0, 0
        )
  $
+ $B^2 = E$ (jednotková matice).
  $
      B & = dmat(
            b_11, b_12;
            b_21, b_22
          ) \
    B^2 & = dmat(
            b_11^2 + b_12 b_21, b_11 b_12 + b_12 b_22;
            b_21 b_11 + b_22 b_21, b_22^2 + b_21 b_12
          ) = dmat(1, 0; 0, 1) \
  $
  tedy např.
  $
    B & = dmat(0, 1; 1, 0)
  $
+ $C^2 = C$.
  - např. matice ortogonální projekce
  $
    C x equiv (u dp x)/abs(u)^2 u = (u u^T)/abs(u)^2 x => C = (u u^T)/abs(u)^2
  $
  např. pro $u = (1,1)^T$
  $
    C = mat(
      1/2, 1/2;
      1/2, 1/2
    )
  $
