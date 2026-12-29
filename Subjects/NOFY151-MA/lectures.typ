#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

#title[Matematická analýza - přednáška - Dušan Pokorný]
= Informace o předmětu
- informace v MS Teams
  - chat, nahrávky, skripta, materiály asi?

- motivační citát:
"Matematika je nejednodušší věda - zvládne ji každý analfabet." - Roger Bacon

#pb()
= Výroky
#definition(title: "Výrok")[
  *výrok*: tvrzení, u kterého můžeme určit pravidvostní hodnotu $in {0,1}$
]

- jsou li $A$ a $B$ výroky, můžeme pomocí tzv. *logickýckých spojek* vytvořit nové výroky

#table(
  columns: 14,
  inset: 3pt,
  align: center,
  table.header(
    [A],
    [B],
    [$not A$],
    [$not(not A)$],
    [$A and B$],
    [$A or B$],
    [$A => B$],
    [$A <=> B$],
    [$not A or B$],
    [$not(A or B)$],
    [$(not A) and (not B)$],
    [$not A => not B$],
    [$not (A => B)$],
    [$A and (not B)$],
  ),
  [1], [1], [0], [1], [1], [1], [1], [1], [1], [0], [0], [1], [0], [0],
  [1], [0], [0], [1], [0], [1], [0], [0], [1], [0], [0], [0], [1], [1],
  [0], [1], [1], [0], [0], [1], [1], [0], [1], [0], [0], [1], [0], [0],
  [0], [0], [1], [0], [0], [0], [1], [1], [0], [1], [1], [1], [0], [0],
)

== Příklad 1.
pokud $x + y > 2$ potom $x > 1$ nebo $y > 1$ pro $x,y in RR$

$
  x+y > 2 & => x>1 or y>1 \
$

=== Přímý důkaz (asi výčtem možností)
$
  A & => B "(předpokládám A = 1, odvodím B)" \
$

2 možnosti pro $x$
$
  x & > 1 => x>1 or y>1 \
  x & <= 1 \
    & => 2 < x + y <= 1 + y => 2 < 1 + y => 1 < y => B \
$

=== Nepřímý důkaz $not B => not A$

$
  not A & = x + y <= 2 \
  not B & = not(x>1 or y>1) = not(x>1) and not(y>1)) \
        & = x<=1 and y<=1 \
$
sečtu nerovnosti $x<=1; y<=1$
$
  x+y <= 2\
$
a mám
$
  x + y <= 2 & => x+y <= 2 space checkmark \
$

#pb()
=== Důkaz sporem
obecná struktura
$not Q => (P and (not P)) => Q$

chceme dokázat $A => B$, budeme předpokládat $not (A => B)$ a najdeme spor

$
  not (A => B) <=> A and (not B)
$

$
  x + y > 2 & and (x <= 1 and y <= 1) \
$

sečtu nerovnosti:
$
  x <= 1 and y <= 1 & => x + y <= 2 \
         x + y <= 2 & = not(x + y > 2) \
$
takže mám:
$
  x + y > 2 and not(x + y > 2)\
$

== Výroky s parametrem

např.
$
  x+y > 2 & => x>1 or y>1 \
$

$x,y$ jsou parametry, na definičním oboru paremetrů(množině) závisí výsledek

tedy:

$
  forall x,y & in RR \
     x+y > 2 & => x>1 or y>1 \
$

== Kvantifikátory
- $forall$ - obecný kvantifikátor - "pro všechna"
- $exists$ - existenční kvantifikátor - "existuje"
- $exists'$ - kvantifikátor jednoznačné existence - "existuje *právě* jeden"

tedy:
$
  forall y in RR: A(x,y)
$

je výrok již parametrizovaný $y$ a závislý na $x$

Výrokům s kvantifikátory budeme(ne nebudeme) říkat *výrokové formule*.

=== Negace výrokových formulí
$
                       not(exists x in XX: phi(x)) & <=> forall x in XX: not phi(x) \
                      not (forall x in XX: phi(x)) & <=> exists x in XX: not phi(x) \
  not(forall x in RR space exists n in NN : n > x) & <=> not forall x in RR : psi(x) <=> exists x in RR : not psi(x) \
                                                   & <=> exists x in RR space forall n in NN : n <= x \
$

#pb()
== Výrokové formule na přirozených číslech a matematická indukce

máme formuli:
$
  n in NN; space A(n)\
$

např.
$
  & n > 7 \
  & n^2 "je prvočíslo"
$

Chceme dokázat platnost $A(n)$ pro $n in NN$ nebo $n in NN and n >= n_0$

#definition(title: "Princip matematické indukce")[
  $(A(n_0) and (forall n in NN: n >= n_0 => (A(n) => A(n+1)))) => (forall n in NN: n >= n_0 => A(n))$
]

=== Příklad 1.
$
  A: forall n & in NN: 6 | 7^n -1 \
$

pro $n = 1$

$
  6 | 7 - 1 space checkmark
$

předpokládám $A(n)$, dokazuji $A(n+1)$

$
  forall (n+1) & in NN: 6 | 7^(n+1) -1 \
  forall (n+1) & in NN: 6 | 7 dot.op 7^n -1 \
  forall (n+1) & in NN: 6 | (6 + 1) dot.op 7^n -1 \
  forall (n+1) & in NN: bold(6) | bold(6) dot.op 7^n + bold(7^n - 1) \
               & space checkmark
$

první část násobím $6$, druhá platí podle předpokladu, výrok tedy platí

#pb()
= Reálná čísla
== Věta o existenci reálných čísel

#theorem[
  Existuje *úplné* *uspořádané* *těleso*. Každá dvě úplná uspořádaná tělesa jsou *isomorfní*.
]

== Operace s reálnými čísly a jejich uspořádání
operace - sčítání a násobení
$
  & a + b \
  & + (a,b) -> c \
  \
  & a dot.op b \
  & dot.op (a,b) -> c \
$

uspořádání
$
  a < b
$

=== Co je to *Těleso*?
Intuitivně - Těleso je "číselný obor kde násobím a sčítám jak jsem zvyklý"?

==== Chtěné vlastnosti

komutativita násobení a sčítání
$
  x + y <=> y + x\
  x dot.op y <=> y dot.op x\
$

asociativita sčítání a násobení
$
  x + (y + z) <=> (y + x) + z\
  x dot.op (y dot.op z) <=> (y dot.op x) dot.op z\
$

distributivita
$
  x(y + z) <=> x y + x z\
$

neutrální prvky pro operace
$
  x + 0 = x\
  x dot.op 1 = x\
$

inverzní prvky
$
  & exists -x in TT: x + (-x) = 0 \
  & exists inv(y) in TT without {0}: y dot.op inv(y) = 1 \
$

#pb()
==== Formální definice Tělesa
#definition[
  - 9 axiomů

  Tělesem nazýváme uspořádanou pětici objektů
  #important[ $(TT, +, dot.op, 0, 1)$ ]
  kde:

  $TT$ je množina

  $+, dot.op$ jsou operacena $TT$

  $0, 1$ jsou prvky $TT$, přičemž $0!=1$

  navíc $forall x,y,z in TT$ jsou splněny následující axiomy

  + komutativita sčítání
    $ x + y = y + x $
  + komutativita násobení
    $ x dot.op y = y dot.op x $
  + asociativita sčítání
    $ x + (y + z) = (y + x) + z $
  + asociativita násobení
    $ x dot.op (y dot.op z) = (y dot.op x) dot.op z $
  + distributivita násobení
    $ x(y + z) = x y + x z $
  + existence identitního prvku pro sčítání
    $ x + 0 = x \ $
  + existence identitního prvku pro násobení
    $ x dot.op 1 = x $
  + existence inverzního prvku pro sčítání
    $ exists -x in TT: x + (-x) = 0 $
  + existence inverzního prvku pro násobení
    $ exists inv(y) in TT without {0}: y dot.op inv(y) = 1 $
]

tuto definici splňuje např. množina $ZZ_2$ s prvky $0,1$ - sčítání a násobení $mod(2)$

definici nesplňují např. $NN$ a $ZZ$

definici splňují $QQ, RR, CC$

=== Co znamená uspořádání?
Intuitivně: "Uspořádané těleso je těleso kde mohu upravovat nerovnosti tak jak jsem zvyklý"

*Tranzitivita* je důležitá chtěná vlastnost

$
  a < b and b < c => a < c;
$

*Linearita*(také úplnost) - mohu porovnat libovolné dva prvky

==== Formální definice uspořádání(úplné, lineární):

#definition[
  Relaci $<$ na množině $M$ nazveme (úplné, lineární) uspořádání, pokud splňuje následující axiomy:
  $
    & forall a,b,c in M: \
    & (1) : space (a<b) or (b<a) or (a=b) bold("(linearita)") \
    & (2) : space ((a<b)and(b<c)) => (a<c) bold("(tranzitivita)") \
    & (3) : space not(a < a) bold("(antireflexivita)") \
  $
]

#pb()
==== Formální definice uspořádaného tělesa
#definition[
  Mějme těleso $(T, +, dot.op, 0, 1)$, pak $(T, +, dot.op, 0, 1, <)$ nazveme uspořádaným tělesem jestliže relace $<$ je uspořádání(úplné, lineární) splňuje na množině $T$ následující axiomy:

  $
    & forall x,y,z in T: \
    & (1): space (a<b) => (a+b < b+c) \
    & (2): space ((c > 0) and (a<b)) => (a dot.op c < b dot.op c) \
  $
]

$CC$ není uspořádané těleso

#proof(title: [sporem])[
  $
    i & < 0 \
    i & > 0 \
  $

  - v každém uspořádaném tělese platí: $0 < 1$

  $
    0 & = 1+(-1) \/ dot.op (-1) \
    0 & = -1 + (-1)^2 \
    1 & = (-1)^2 \
  $

  - to by mělo platit pro libovolné $x$

  $
     0 & = 1+(-1) \/ dot.op x \
    -x & = -1 dot.op x \
  $

  - pokud

  $
    1 < 0 & => (-1)^2 < 0 \
     -1>0 & => (-1)(-1) > 0 "   spor" \
  $

  - zpět nahoru

  $
    i & < 0 => -1 = i^2 => 1<0 \
    i & > 0 => -i > 0 => (-i)^2 > 0 => (-1)^2 i^2 > 0 => 1 dot.op (-1) > 0 => -1 > 0 "   spor" \
  $
]


#pb()
=== Definice úplnosti(supremum, infimum)
#definition[
  Nechť $(T, +, dot.op, 0, 1, <)$ je uspořádané těleso a $M subset.eq T$.

  Říkáme že $a in T$ je:
  - *horní mez(závora)* množiny $M$, pokud $(x in M) => x <= a$
  - *dolní mez(závora)* množiny $M$, pokud $(x in M) => x >= a$
  - *supremum* množiny $M$, pokud $a,b$ jsou horní meze $M$ potom $b >= a$
  - *infimum* množiny $M$, pokud $a,b$ jsou dolní meze $M$ potom $b <= a$

  Říkáme že množina $M$ je:
  - *omezená shora*, pokud má horní mez
  - *omezená zdola*, pokud má dolní mez
  - *omezená*, pokud je omezená shora i zdola

  Uspořádané těleso $(T, +, dot.op, 0, 1, <)$ nazveme *úplné*, pokud každá shora omezená množina $M subset.eq T$ má v supremum $a in T$.
]

== Reálná čísla
Reálná čísla(značíme $RR$) jsou jediné(izomorfismus) úplné uspořádané těleso.
=== Klíčové vlastnosti $RR$
==== Archimédova vlastnost
$
  forall x in RR sq exists n in NN: n > x
$

#proof(title: [sporem])[
  nechť
  $exists x in RR sq forall n in NN: n <= x$

  položme
  $s = sup NN$ -> $s-1$ není horní mez $NN$, tedy existuje $n in NN$, že $s-1<n$ -> $s < n+1 in NN$ -> s není horní mez
]

==== Hustota $QQ$ v $RR$
$
  x,y in RR sq x < y => exists q in QQ: x < q < y
$
==== Vlastnost infima
Každá zdola omezená množina $A subset.eq RR$ má infimum kde:
$
  inf A = - (sup (-A))
$

kde $-A$ je množina $A$ překlopená kolem $0$, resp $f(x) = -x => -A = f(A)$

#pb()
=== Definice $n$-té odmocniny v $RR$
#definition[
  - v $RR$ můžeme definovat $n$-tou odmocninu z $x >= 0 in RR$ -> $root(n, x)$

  $
    root(n, x) = sup {y| y^n < x}
  $
]

např.

$
  sqrt(3) & = sup {y|y^2 < 3} \
$

#proof(title: [sporem])[
  $
    sqrt(3)^2 < 3 => sqrt(3)^2 = 3-epsilon; sq epsilon > 0 in RR\
  $
  uvažujeme $delta in (0,1)$, potom
  $
    (sqrt(3) + delta)^2 & = sqrt(3)^2 + 2 sqrt(3) delta + delta^2 \
                        & = 3-epsilon + 2 sqrt(3) delta + delta^2 \
                        & <= 3-epsilon + 2 sqrt(3) delta + delta \
                        & = 3-epsilon + delta(2 sqrt(3) + 1) \
  $
  volím $delta$ tak, aby $delta(2 sqrt(3) + 1) < epsilon$ např. $delta = epsilon/(2(2sqrt(3) + 1))$

  tedy

  $
    & <= 3 - epsilon + epsilon/(2(2sqrt(3) + 1)) (2(2sqrt(3) + 1)) \
    & => 3 - epsilon/2 < 3 \
  $

  tedy $sqrt(3)$ nemůže být supremum - spor
]

#pb()
=== Definice $e$ pomocí suprema a důkaz že je iracionální
#definition[
  - $e$ = eulerovo číslo

  klasika:
  $
    e = 1/0! + 1/1! + 1/2! + 1/3! + ...
  $

  definujme $e = sup {2 + 1/2! + 1/3! + ... + 1/k!| k in NN} = {x(k)|k in NN}$

  a tedy $x(k+1) = x(k) + 1/(k+1)!$
]

chceme dokázat že $e in RR without QQ$

#proof(title: [sporem])[
  - předpokládám $e = m/n; sq m,n in NN$ BÚNO $n > 1$

  Volme $l in NN$
  $
    x(n+l) & = x(n) + 1/(n+1)! + 1/(n+2)! + 1/(n+3)! + ... + 1/(n+l)! \
    x(n+l) & = 1/n!(n! dot.op x(n) + 1/(n+1) + 1/((n+1)(n+2)) + ... + 1/((n+1) ... (n+l))) \
           & "odhad zezhora:" \
           & <= 1/n!(N + 1/(n+1) + 1/(n+1)^2 + ... + 1/(n+1)^l) \
           & = 1/n!(N + 1/(n+1) dot.op (1- 1/(n+1)^l)/(1- 1/(n+1))) \
           & = 1/n!(N + 1/(n+1) dot.op (1- 1/(n+1)^l)/n) \
           & "odhad zezhora:" \
           & <= 1/n!(N + 1/n) \
  $

  tedy:
  $
           x(n+l) & <= e <= 1/n!(N + 1/n) \
    x(n) < x(n+l) & <= e <= 1/n!(N + 1/n) \
             N/n! & <= e <= 1/n!(N + 1/n) \/ dot.op n! \
               N! & < m/n n! <= N + 1/n \
               N! & < m (n-1)! <= N + 1/n \
          m(n-1)! & in (N, N+1/n chevron.r subset (N, N+1) sq "spor!"
  $

  a tedy $e in RR without QQ$
]

#pb()
== Množiny a zobrazení
- (pro nás) jsou množiny
  + definované výčtem - ${1,2,3,"letadlo"}$
  + definované formulí - ${x in X: phi(x)}$
    - např. $(0,1) = {x in RR: x > 0 and x < 1}$

- zároveň akceptujeme že $NN, ZZ, QQ, RR, CC$ jsou množiny(bez hlubší definice)

- (ne pro nás) jsou množiny jinak standardně definovány/vymezeny pomocí systemů axiomů -> popeláři matematiky
  - základní teze - *všechno*(asi úplně všechno) jsou množiny
    - např. těleso - $(T, +, dot.op, 0,1, <)$ koncept uspořádané šestice
    - např. uspořádaná dvojice ${a,b}$ -> ${{a},{a,b}} -> (a,b)$
  - jednoduchý příklad na $NN, +, dot.op, <$
    - $0 = emptyset$
    - $1 = {emptyset}$
    - $n + 1 = n union {n}$
    - $2 = 1+1 = 1 union {1} = {emptyset, {emptyset}}$
    - $3 = {emptyset, {emptyset}, {emptyset, {emptyset }}}$
    - velice podobné Church encodingu v lambda kalkulu

=== Zobrazení(funkce)
- intuitivně to je přiřazení prvků jedné množiny prvkům druhé - mapping
$
     f & : X->Y \
  f(x) & =y \
$

- v rámci teorie množin nejdřív definuji kartézský součin - $X times Y$ - množina všech uspořádaných dvojic těchto množin $(x,y); sq x in X and y in Y$
  - funkci/zobrazení dále definuji jako podmnožinu kartézského součinu, identifikuji s jejím grafem $"graf"(f)$
  - platí výrok: $forall x in X forall y,z in Y: (x,y) in "graf"(f) and (x,z) in "graf"(f) => y = z$
  - pak píšeme $f(x) = y$ místo $(x,y) in "graf"(f)$
  - obdobně prostou funkci, inverzní funkci atd...

#figure(
  cetz.canvas({
    import cetz.draw: *

    // Množina X (definiční obor)
    circle((0, 0), radius: (1.3, 1.9), fill: rgb("#eef4ff"), stroke: 1.3pt + rgb("#2563eb"))
    content((0, 2.2), anchor: "south", text(1.2em, weight: "bold", fill: rgb("#1d4ed8"))[$X$])

    // Množina Y (obor hodnot / cílová množina)
    circle((4.8, 0), radius: (1.3, 1.9), fill: rgb("#faf5ff"), stroke: 1.3pt + rgb("#9333ea"))
    content((4.8, 2.2), anchor: "south", text(1.2em, weight: "bold", fill: rgb("#7e22ce"))[$Y$])

    // Prvky v množině X
    circle((0.2, 0.7), radius: 0.07, fill: black, stroke: none)
    content((0.05, 0.7), anchor: "east", [$x$])

    circle((-0.1, -0.5), radius: 0.07, fill: black, stroke: none)
    content((-0.25, -0.5), anchor: "east", [$x'$])

    // Prvky v množině Y
    circle((4.4, 0.7), radius: 0.07, fill: black, stroke: none)
    content((4.6, 0.7), anchor: "west", [$y = f(x)$])

    circle((4.2, -0.5), radius: 0.07, fill: black, stroke: none)
    content((4.4, -0.5), anchor: "west", [$f(x')$])

    circle((4.6, -1.1), radius: 0.06, fill: rgb("#6b7280"), stroke: none)
    content((4.75, -1.1), anchor: "west", text(fill: rgb("#6b7280"))[$z$])

    // Šipky přiřazení (funkce f)
    bezier(
      (0.3, 0.75),
      (4.25, 0.75),
      (1.6, 1.7),
      (3.0, 1.7),
      stroke: 1.2pt + rgb("#1e293b"),
      mark: (end: ">", fill: rgb("#1e293b"), size: 0.25),
    )
    content((2.3, 1.55), anchor: "south", text(1.15em, style: "italic")[$f$])

    bezier(
      (0.0, -0.45),
      (4.05, -0.45),
      (1.5, 0.1),
      (2.8, 0.1),
      stroke: (dash: "dashed", paint: rgb("#64748b"), thickness: 1pt),
      mark: (end: ">", fill: rgb("#64748b"), size: 0.22),
    )
  }),
  caption: [Zobrazení $f: X arrow Y$ jako přiřazení prvků mezi množinami],
)


#pb()
==== Definiční obor
$
  f: RR->RR\
  D(f) = {x in RR | exists y in RR: f(x) = y}
$

==== Obor hodnot
$
  f: RR->RR\
  H(f) = {y in RR | exists x in D(f): f(x) = y}
$

==== Dvě konvence pro zápis typu funkce
specifikuji jen typ argumentu, ne definiční obor, tj. $D(f) subset.eq RR$
$
  f: RR-> RR
$

specifikuji definiční obor přímo, tj. $D(f) = (0,1)$
$
  f: (0,1) -> RR
$

==== Reálné funkce
- reálná funkce jedné reálné proměnné
$
  f:RR ->RR "  kde" D(f) subset.eq RR
$

==== Operátory na množinách
$
  A union B = {x:(x in A) or (x in B)}\
  A inter B = {x:(x in A) and (x in B)}\
  A without B = {x:(x in A) and (x in.not B)}\
$

velké operátory asi, proindexované
$
  {M_alpha: alpha in A} -> union.big_(alpha in A) M_alpha = {x: exists alpha in A: x in M_alpha}
$

#pb()
== Spojitost a limita reálných funkcí
- intuice vs přesnost

- intuice:
  - něco jako nekonečná řada... $1/0! + 1/1! + 1/2! + ...$
  - supremum tak trochu odpovídá limitě

#figure(
  cetz.canvas({
    import cetz.draw: *

    // Coordinate scaling factors
    let sx = 1.3
    let sy = 1.4

    // Values of partial sums s_n = sum_{k=0}^n 1/k!
    let data = (
      (0, 1.0, [$s_0 = 1$]),
      (1, 2.0, [$s_1 = 2$]),
      (2, 2.5, [$s_2 = 2.5$]),
      (3, 2.667, [$s_3 approx 2.67$]),
      (4, 2.708, []),
      (5, 2.717, []),
    )
    let e-val = 2.71828

    // Grid / Axes
    line((-0.4, 0), (5.8 * sx, 0), mark: (end: ">"), stroke: 0.8pt)
    content((5.8 * sx, -0.3), anchor: "north", [$n$])

    line((0, -0.3), (0, 3.3 * sy), mark: (end: ">"), stroke: 0.8pt)
    content((-0.3, 3.3 * sy), anchor: "east", [$s_n$])

    // Asymptote / Supremum line
    line(
      (-0.3, e-val * sy),
      (5.5 * sx, e-val * sy),
      stroke: (paint: rgb("c0392b"), dash: "dashed", thickness: 1pt),
    )
    content(
      (5.5 * sx + 0.15, e-val * sy),
      anchor: "west",
      text(fill: rgb("c0392b"), weight: "bold")[$sup = lim_(n -> oo) s_n = e approx 2.718$],
    )

    // Tick for e on y-axis
    line((-0.08, e-val * sy), (0.08, e-val * sy), stroke: 0.8pt + rgb("c0392b"))
    content((-0.2, e-val * sy), anchor: "east", text(fill: rgb("c0392b"))[$e$])

    // Y-axis integer ticks
    for y in (1, 2, 3) {
      line((-0.08, y * sy), (0.08, y * sy), stroke: 0.6pt)
      content((-0.2, y * sy), anchor: "east", text(fill: luma(60))[$#y$])
    }

    // X-axis ticks
    for (n, _, _) in data {
      line((n * sx, -0.08), (n * sx, 0.08), stroke: 0.6pt)
      content((n * sx, -0.3), anchor: "north", text(fill: luma(60))[$#n$])
    }

    // Vertical drop lines and connecting segments
    for i in range(data.len() - 1) {
      let (n1, v1, _) = data.at(i)
      let (n2, v2, _) = data.at(i + 1)
      line(
        (n1 * sx, v1 * sy),
        (n2 * sx, v2 * sy),
        stroke: (paint: rgb("2980b9").lighten(40%), dash: "dotted", thickness: 0.8pt),
      )
    }

    // Plot points and labels
    for (n, val, lbl) in data {
      // Drop line to x-axis
      line(
        (n * sx, 0),
        (n * sx, val * sy),
        stroke: (paint: luma(180), dash: "densely-dotted", thickness: 0.6pt),
      )

      // Data point
      circle(
        (n * sx, val * sy),
        radius: 0.07,
        fill: rgb("2980b9"),
        stroke: 0.6pt + white,
      )

      // Value annotations for first few points
      if lbl != [] {
        content(
          (n * sx + 0.15, val * sy - 0.2),
          anchor: "north-west",
          text(size: 8pt, fill: rgb("1b4f72"), lbl),
        )
      }
    }
  }),
  caption: [Posloupnost částečných součtů $s_n = sum_(k=0)^n 1/k!$ konvergující k supremu (limitě) $e$.],
)


- spojitost intuitivně znamená že jsem schopen něco nakreslit bez toho aniž bych musel zvednout pero

- extrémní případ nespojitosti - *Dirichletova funkce*

$
  f(x) = cases(
    1 sq x in QQ,
    0 sq x in.not QQ
  )
$

#figure(
  cetz.canvas({
    import cetz.draw: *

    // Coordinate system parameters
    let xmin = -3.0
    let xmax = 3.0
    let ymin = -0.5
    let ymax = 1.6

    // Background grid (light)
    for x in (-2, -1, 1, 2) {
      line((x, ymin + 0.2), (x, ymax - 0.2), stroke: (paint: rgb("e0e0e0"), dash: "dotted", thickness: 0.5pt))
    }
    line((xmin + 0.2, 1), (xmax - 0.2, 1), stroke: (paint: rgb("e0e0e0"), dash: "dotted", thickness: 0.5pt))

    // Axes
    line((xmin - 0.3, 0), (xmax + 0.5, 0), stroke: 0.7pt + rgb("555555"), mark: (end: ">", fill: rgb("555555")))
    line((0, ymin - 0.2), (0, ymax + 0.3), stroke: 0.7pt + rgb("555555"), mark: (end: ">", fill: rgb("555555")))

    // Axis labels
    content((xmax + 0.5, 0), anchor: "west", text(size: 9pt, fill: rgb("333333"), $x$))
    content((0, ymax + 0.35), anchor: "south", text(size: 9pt, fill: rgb("333333"), $y$))

    // Axis tick marks & numbers
    for x in (-2, -1, 1, 2) {
      line((x, -0.06), (x, 0.06), stroke: 0.6pt + rgb("555555"))
      content((x, -0.15), anchor: "north", text(size: 8pt, fill: rgb("666666"), str(x)))
    }
    line((-0.06, 1), (0.06, 1), stroke: 0.6pt + rgb("555555"))
    content((-0.15, 1), anchor: "east", text(size: 8pt, fill: rgb("666666"), [1]))
    content((-0.15, -0.15), anchor: "north-east", text(size: 8pt, fill: rgb("777777"), [0]))

    // Dirichlet function representation (y = 1 for rationals)
    line(
      (xmin, 1),
      (xmax, 1),
      stroke: (paint: rgb("1b4f72"), thickness: 1.5pt, dash: (2pt, 2.5pt)),
    )

    // Dirichlet function representation (y = 0 for irrationals)
    line(
      (xmin, 0),
      (xmax, 0),
      stroke: (paint: rgb("c0392b"), thickness: 1.5pt, dash: (0.8pt, 2pt)),
    )

    // Explanatory annotations
    content(
      (xmax + 0.2, 1),
      anchor: "west",
      text(size: 8.5pt, fill: rgb("1b4f72"), [$y = 1 quad (x in QQ)$]),
    )
    content(
      (xmax + 0.2, -0.3),
      anchor: "west",
      text(size: 8.5pt, fill: rgb("c0392b"), [$y = 0 quad (x in.not QQ)$]),
    )
  }),
  caption: [Schematické znázornění Dirichletovy funkce $f(x)$ (v každém intervalu nabývá nekonečněkrát hodnot $0$ i $1$).],
)

- variace extrémního případu - spojitá jen v jednom bodě

$
  f(x) = cases(
    0 sq & x in QQ,
    abs(x) sq & x in.not QQ
  )
$

#cetz.canvas({
  import cetz.draw: *

  let xmin = -3
  let xmax = 3

  // Axes
  line((xmin, 0), (xmax + 0.4, 0), mark: (end: ">"))
  line((0, -0.4), (0, 3.4), mark: (end: ">"))
  content((xmax + 0.5, -0.25), anchor: "north-east", [$x$])
  content((-0.25, 3.5), anchor: "south-east", [$y$])

  // Irrational branch: y = |x|
  line(
    (xmin, 3),
    (0, 0),
    (xmax, 3),
    stroke: (paint: rgb("1b4f72"), thickness: 1.5pt, dash: (0.8pt, 2pt)),
  )

  // Rational branch: y = 0
  line(
    (xmin, 0),
    (xmax, 0),
    stroke: (paint: rgb("c0392b"), thickness: 1.5pt, dash: (0.8pt, 2pt)),
  )

  // The single point of continuity
  circle((0, 0), radius: 0.07, fill: black, stroke: none)

  // Explanatory annotations
  content(
    (xmax + 0.2, 2.6),
    anchor: "west",
    text(size: 8.5pt, fill: rgb("1b4f72"), [$y = abs(x) quad (x in.not QQ)$]),
  )
  content(
    (xmax + 0.2, 0.3),
    anchor: "west",
    text(size: 8.5pt, fill: rgb("c0392b"), [$y = 0 quad (x in QQ)$]),
  )
})

#pb()
=== Definice okolí bodu
#definition[
  - *okolí bodu* je množina
  $
    c in RR; epsilon in RR^+\
    U(c, epsilon) = (c-epsilon, c+epsilon)\
  $

  - *prstencové okolí* je také množina
  $
    c in RR; epsilon in RR^+\
    P(c, epsilon) = (c-epsilon, c+epsilon) without c\
  $
]

=== Formální definice limity
#definition[
  Nechť $f$ je reálná funkce definována na nějakém prstencovém okolí bodu $a in RR$

  Potom říkáme že:
  - $f$ má v bodě $a$ limitu $L$, pokud platí:
  $
    forall epsilon > 0 space exists delta > 0 space forall x in D_f: 0 < |x-a| < delta => abs(f(x) - L) < epsilon
  $
]

#cetz.canvas({
  import cetz.draw: *

  let a = 4
  let L = 2.5
  let del-val = 1.2
  let eps-val = 0.9
  let x0 = 3.45
  let y0 = L + 1.6 * calc.tanh(0.5 * (x0 - a))

  rect((0, L - eps-val), (8, L + eps-val), fill: blue.lighten(90%), stroke: none)
  rect((a - del-val, 0), (a + del-val, 5), fill: green.lighten(90%), stroke: none)

  line((0, L - eps-val), (8, L - eps-val), stroke: (paint: blue.darken(25%), dash: "dashed"))
  line((0, L + eps-val), (8, L + eps-val), stroke: (paint: blue.darken(25%), dash: "dashed"))
  line((a - del-val, 0), (a - del-val, 5), stroke: (paint: green.darken(35%), dash: "dashed"))
  line((a + del-val, 0), (a + del-val, 5), stroke: (paint: green.darken(35%), dash: "dashed"))

  line((x0, 0), (x0, y0), stroke: (paint: gray, dash: "dashed"))
  line((0, y0), (x0, y0), stroke: (paint: gray, dash: "dashed"))

  line((0, 0), (8, 0), mark: (end: ">"))
  line((0, 0), (0, 5), mark: (end: ">"))
  content((8, 0), anchor: "west", padding: 0.15, $x$)
  content((0, 5), anchor: "south", padding: 0.15, $y$)

  line((a - del-val, 0), (a + del-val, 0), stroke: green.darken(35%) + 2pt)
  line((0, L - eps-val), (0, L + eps-val), stroke: blue.darken(25%) + 2pt)

  let pts = range(0, 151).map(i => {
    let x = 0.2 + i * (7.6 / 150)
    (x, L + 1.6 * calc.tanh(0.5 * (x - a)))
  })
  line(..pts, stroke: black + 1pt)

  circle((x0, y0), radius: 0.06, fill: black)
  circle((a, L), radius: 0.07, fill: white, stroke: black)

  content((a, 0), anchor: "north", padding: 0.15, $a$)
  content((a - del-val, 0), anchor: "north", padding: 0.15, $a - delta$)
  content((a + del-val, 0), anchor: "north", padding: 0.15, $a + delta$)
  content((x0, 0), anchor: "north", padding: 0.15, $x$)
  content((0, L), anchor: "east", padding: 0.15, $L$)
  content((0, L - eps-val), anchor: "east", padding: 0.15, $L - epsilon$)
  content((0, L + eps-val), anchor: "east", padding: 0.15, $L + epsilon$)
})

zkráceně píšu:

$
  lim_(x->a) f(x) = L
$

#pb()
=== Formální definice spojitosti
#definition[
  Nechť $f$ je reálná funkce definována na nějakém okolí bodu $a in RR$

  Potom říkáme že:
  - $f$ je spojitá v bodě $a$, pokud platí:
  $
    a in D_f and (forall epsilon > 0 space exists delta > 0 space forall x in U(a, delta) => f(x) in U(f(a), epsilon))
  $
]

#cetz.canvas({
  import cetz.draw: *

  let a = 4
  let L = 3
  let d-val = 1.5
  let eps-val = 0.9

  let f(x) = L + 0.7 * calc.sin(1.1 * (x - a))

  rect((0, L - eps-val), (8.5, L + eps-val), fill: blue.lighten(85%), stroke: none)
  rect((a - d-val, 0), (a + d-val, 4.8), fill: green.lighten(85%), stroke: none)

  line((0, L - eps-val), (8.5, L - eps-val), stroke: (dash: "dashed", paint: blue.darken(30%)))
  line((0, L + eps-val), (8.5, L + eps-val), stroke: (dash: "dashed", paint: blue.darken(30%)))
  line((a - d-val, 0), (a - d-val, 4.8), stroke: (dash: "dashed", paint: green.darken(40%)))
  line((a + d-val, 0), (a + d-val, 4.8), stroke: (dash: "dashed", paint: green.darken(40%)))

  line((0, 0), (8.5, 0), mark: (end: ">"))
  line((0, 0), (0, 5.5), mark: (end: ">"))

  let pts = range(81).map(i => {
    let x = 0.3 + 8.2 * i / 80
    (x, f(x))
  })
  line(..pts, stroke: black + 1pt)

  circle((a, L), radius: 0.07, fill: black)

  content((a, 0), anchor: "north", padding: 0.15, $a$)
  content((a - d-val, 0), anchor: "north", padding: 0.15, $a - delta$)
  content((a + d-val, 0), anchor: "north", padding: 0.15, $a + delta$)
  content((0, L), anchor: "east", padding: 0.15, $L$)
  content((0, L - eps-val), anchor: "east", padding: 0.15, $L - epsilon$)
  content((0, L + eps-val), anchor: "east", padding: 0.15, $L + epsilon$)
  content((8.5, f(8.5)), anchor: "west", padding: 0.1, $f$)
})

=== Poznámky a příklady
==== Vztah spojitosti a limity
$f$ je spojitá v bodě $a$ právě tehdy když $a in D_f and lim_(x->a) f(x) = f(a)$
==== Reformulace definice limity

$
  forall epsilon > 0 space exists delta > 0 space forall x in P(a, delta): f(x) in U(L, epsilon)\
  exists c > 0 space forall epsilon > 0 space exists delta > 0 space forall x in P(a, delta): abs(f(x) - L) < C dot.op epsilon\
$


#pb()
==== Jednoznačnost limity
$
  (lim_(x->c) f(x) = A and lim_(x->c) f(x) = B) => (A = B)\
$

#cetz.canvas({
  import cetz.draw: *

  let f(x) = 3.2 + 1.2 * calc.pow(x - 4, 2) / (calc.pow(x - 4, 2) + 2)
  let c-pos = 4
  let a-val = 3.2
  let b-val = 1.6
  let eps-val = 0.5
  let del-val = 0.9
  let x-left = 0.3
  let x-right = 7.3

  rect((x-left, a-val - eps-val), (x-right, a-val + eps-val), fill: blue.lighten(80%), stroke: (
    paint: blue.darken(20%),
    thickness: 0.6pt,
    dash: "dashed",
  ))
  rect((x-left, b-val - eps-val), (x-right, b-val + eps-val), fill: red.lighten(80%), stroke: (
    paint: red.darken(20%),
    thickness: 0.6pt,
    dash: "dashed",
  ))

  line((c-pos - del-val, 0), (c-pos - del-val, 4.9), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))
  line((c-pos + del-val, 0), (c-pos + del-val, 4.9), stroke: (paint: gray, thickness: 0.6pt, dash: "dashed"))

  line((0, 0), (8.0, 0), mark: (end: ">"))
  line((0, 0), (0, 5.2), mark: (end: ">"))

  let pts = range(141).map(i => {
    let x = x-left + (x-right - x-left) * i / 140
    (x, f(x))
  })
  line(..pts, stroke: black + 1pt)

  circle((c-pos, a-val), radius: 0.08, fill: white, stroke: black)

  content((c-pos, 0), anchor: "north", padding: 0.15, [$c$])
  content((0, a-val), anchor: "east", padding: 0.15, [$A$])
  content((0, b-val), anchor: "east", padding: 0.15, [$B$])
  content((x-right + 0.15, a-val), anchor: "west", padding: 0.1, [$U(A, epsilon)$])
  content((x-right + 0.15, b-val), anchor: "west", padding: 0.1, [$U(B, epsilon)$])
  content((c-pos, 0.45), anchor: "south", padding: 0.1, [$P(c, delta)$])
  content((x-right - 0.1, f(x-right)), anchor: "south-east", padding: 0.1, [$f$])
})


zvolím búno $epsilon = abs(B-A)/2$

Platí:

$
  exists delta_1 > 0 forall x in P(c, delta_1): f(x) in U(A, epsilon)\
  exists delta_2 > 0 forall x in P(c, delta_2): f(x) in U(B, epsilon)\
$

$delta$ mohu vždy zmenšit - volím $delta = min(delta_1, delta_2) > 0$, potom:


$
  forall x in P(c, delta): f(x) in U(A, epsilon)\
  forall x in P(c, delta): f(x) in U(B, epsilon)\
$

tedy

$
  forall x in P(c, delta): f(x) in U(A, epsilon) union U(B, epsilon)\
$

a

$
  x in emptyset
$

Tedy není možné aby se funkce měla v jednom bodě dvě různé limity

#pb()
==== Jednoduchý argument
$
  f(x) & = a x + b \
$

je spojitá ve všech bodech $RR$

Volme $a in RR$

$
  abs(f(x) - f(a)) = abs(A x + b - A a - b) = abs(A) dot.op abs(x-a)
$

Stačí volit $delta = epsilon$

Obecněji stačí nerovnost

$
  & abs(f(x) - f(a)) <= C abs(x-a) \
  & abs(x-a) < epsilon => abs(f(x) - f(a)) < C epsilon \
$

==== Rovnost na okolí - DŮLEŽITÉ
Pokud $f(x) = g(x)$ na $P(a, xi)$ a $lim_(x->a) f(x) = L$

pak $lim_(x->a) g(x) = L$

#cetz.canvas({
  import cetz.draw: *

  let a-pos = 3
  let L-val = 2.5
  let d-val = 1.3

  let h(t) = 0.55 * calc.sin(2.2 * t)
  let off(t) = if calc.abs(t) > d-val {
    0.3 * (calc.abs(t) - d-val) * (calc.abs(t) - d-val)
  } else {
    0
  }

  let xs = range(121).map(i => 0.8 + 5.4 * i / 120)
  let fpts = xs.map(x => (x, L-val + h(x - a-pos) + off(x - a-pos)))
  let gpts = xs.map(x => (x, L-val + h(x - a-pos) - off(x - a-pos)))

  // punctured neighbourhood P(a, xi)
  rect((a-pos - d-val, 0.6), (a-pos + d-val, 4.4), fill: blue.lighten(88%), stroke: none)

  // axes
  line((0.6, 0.6), (6.6, 0.6), mark: (end: ">"))
  line((0.6, 0.6), (0.6, 4.6), mark: (end: ">"))
  content((6.75, 0.6), [$x$], anchor: "west")
  content((0.6, 4.75), [$y$], anchor: "south")

  // guide lines
  line((0.6, L-val), (6.4, L-val), stroke: (paint: gray, dash: "dashed"))
  line((a-pos, 0.6), (a-pos, L-val), stroke: (paint: gray, dash: "densely-dotted"))
  line((a-pos - d-val, 0.6), (a-pos - d-val, 4.4), stroke: (paint: blue.darken(25%), dash: "dashed"))
  line((a-pos + d-val, 0.6), (a-pos + d-val, 4.4), stroke: (paint: blue.darken(25%), dash: "dashed"))

  // the two functions
  line(..fpts, stroke: (paint: blue.darken(20%), thickness: 1.1pt))
  line(..gpts, stroke: (paint: red.darken(10%), thickness: 1.1pt, dash: "dashed"))

  // common limit point
  circle((a-pos, L-val), radius: 0.08, fill: white, stroke: (paint: black, thickness: 0.9pt))

  // labels
  content((0.6, L-val), [$L$], anchor: "east", padding: 0.15)
  content((a-pos, 0.6), [$a$], anchor: "north", padding: 0.12)
  content((a-pos - d-val, 0.6), [$a - xi$], anchor: "north", padding: 0.12)
  content((a-pos + d-val, 0.6), [$a + xi$], anchor: "north", padding: 0.12)
  content((a-pos, 3.9), [$f = g$], anchor: "south")

  // legend
  line((5.0, 4.1), (5.5, 4.1), stroke: (paint: blue.darken(20%), thickness: 1.1pt))
  content((5.6, 4.1), [$f$], anchor: "west")
  line((5.0, 3.75), (5.5, 3.75), stroke: (paint: red.darken(10%), thickness: 1.1pt, dash: "dashed"))
  content((5.6, 3.75), [$g$], anchor: "west")
})



#pb()
==== Příklad
$
    & lim_(x->a) (x^2 - a^2)/(x-a) \
  = & lim_(x->a) (x-a)(x+a)/(x-a) \
  = & lim_(x->a) (x+a) \
  = & 2a \
$

rovnost na okolí - rovnají se na prstencovém okolí $P(a, xi)$ - limita je stejná

==== Omezenost na okolí
Nechť $lim_(x->a) f(x) = L$, potom platí:
+ $exists c > 0, xi > 0 sq forall x in P(a, xi): abs(f(x)) < c$
+ pokud $L != 0$, pak $exists c > 0, epsilon > 0 sq forall x in P(a, epsilon): 1/abs(f(x)) < c$

#proof[
  1. Vycházíme z definice limity:
  $
    lim_(x->a) f(x) = L <=> forall epsilon > 0 sq exists delta > 0: x in P(a, delta) => f(x) in U(L, epsilon)\
    abs(f(x)) = abs(f(x) - L + L) => abs(f(x)) <= abs(f(x) - L) + abs(L)
  $
  zafixujeme $epsilon = epsilon_0$, z definice limity $exists delta_0 > 0: x in P(a, delta_0) => f(x) in U(L, epsilon_0)$

  a tedy $abs(f(x) - L) < epsilon_0$

  dosadíme
  $
    abs(f(x)) - abs(L) <= abs(f(x) - L) < epsilon_0\
    abs(f(x)) - abs(L) < epsilon_0\
    abs(f(x)) < epsilon_0 + abs(L)\
  $
  stanovíme $epsilon_0 + abs(L) = c$, tedy $exists epsilon_0 => exists c$ pro které dokazovaný výrok platí

  2. Vycházíme z definice limity
  - stanovíme $epsilon_0 = abs(L)/2 > 0$

  $
    abs(L) = abs(L - f(x) + f(x)) & > 0 \
             abs(L - f(x) + f(x)) & <= abs(L - f(x)) + abs(f(x)) \
                           abs(L) & <= abs(L - f(x)) + abs(f(x)) \
           abs(L) - abs(f(x) - L) & <= abs(f(x)) \
               abs(L) - epsilon_0 & <= abs(f(x)) \
                abs(L) - abs(L)/2 & <= abs(f(x)) \
                         abs(L)/2 & <= abs(f(x)) \
  $

  na $P(a, delta)$ platí $abs(f(x)) > abs(L)/2$

  stačí vzít $c = 2/abs(L)$ a za $epsilon$ stanovit nalezené $delta$
]



#pb()
==== *Věta* o aritmetice limit (basic verze)
#theorem[
  Nechť $f, g$ jsou reálné funkce, $a in RR$, $L, K in RR$

  Nechť navíc platí:
  + $lim_(x->a) f(x) = L$
  + $lim_(x->a) g(x) = K$

  Potom platí:
  + $lim_(x->a) f(x) pm g(x) = L pm K = lim_(x->a) f(x) pm lim_(x->a) g(x)$
  + $lim_(x->a) f(x) g(x) = L dot.op K$
  + pokud $K != 0$, pak $lim_(x->a) f(x)/g(x) = L/K$
]

#proof(title: [jen 2 části])[
  volme $epsilon > 0$, potom:

  $
    exists delta_1 > 0 sq forall x in P(a, delta_1): abs(f(x) - L) < epsilon\
    exists delta_2 > 0 sq forall x in P(a, delta_2): abs(g(x) - K) < epsilon\
  $

  $delta$ můžeme zmenšovat jak chceme - volme $delta = min(delta_1, delta_2) > 0$

  potom:

  $
    forall x in P(a, delta): abs(f(x) - L) < epsilon\
    forall x in P(a, delta): abs(g(x) - K) < epsilon\
  $

  - (1.) část

  $
    abs(f(x) + g(x) - (L+K)) = abs(f(x) - L + g(x) - K)
  $

  trojúhelníková nerovnost, odhadnu zhora

  $
    abs(f(x) - L + g(x) - K) <= abs(f(x) - L) + abs(g(x) - K) < epsilon + epsilon = 2 epsilon
  $

  Což je definice limity!

  - (2.) část
  vycházím z pozorování o omezenosti na okolí - víme že:
  $
    exists c > 0, xi > 0 sq forall x in P(a, xi) : f(x) < c
  $

  zvolím $delta = min(delta_1, delta_2, xi)$ potom

  $
    & forall x in P(a, delta) \
    & abs(f(x) dot.op g(x) - L dot.op K) \
    & = abs(f(x) dot.op g(x) - f(x) dot.op K + f(x) dot.op K - L dot.op K) \
  $

  odhadu zhora pomocí trojúhelníkové nerovnosti

  $
    & abs(f(x) dot.op g(x) - f(x) dot.op K + f(x) dot.op K - L dot.op K) \
    & abs(f(x) dot.op g(x) - f(x) dot.op K + f(x) dot.op K - L dot.op K) <= abs(f(x)) dot.op abs(g(x) - K) + abs(K) dot.op abs(f(x) - L) \
    & < C dot.op epsilon + abs(K) epsilon = epsilon(C + abs(K)) = "konst" epsilon \
  $

  - (3.) část - podobně jako (2.) část

]

#pb()
==== Aritmetika spojitosti
Nechť $f, g$ jsou reálné funkce, $a in RR$ a $f, g$ jsou spojité v $a$, potom
+ $f + g$ je spojitá v bodě a
+ $f dot.op g$ je spojitá v bodě a
+ $f/g$ je spojitá v bodě a, je li tam podíl definován

#corollary[
  + Polynomy jsou spojité na $RR$
  + Racionální funkce jsou spojité na $D_f$
]

#pb()
==== Věta o limitě složené funkce
motivace: např. $lim_(x->3) sqrt(1+x^2) =^? lim_(x->10) sqrt(x)$

#theorem[
  Nechť $f,g$ jsou reálné funkce, $A,B,C in RR$

  Nechť navíc
  + $lim_(x->A) f(x) = B$
  + $lim_(x->B) g(x) = C$

  Chceme:
  $
    lim_(x->A) (g compose f)(x) = C\
  $

  Jeden problém - nevíme jestli je $f$ někde na intervalu $P(A, epsilon)$ rovna $B$, což by vadilo, kdyby $g$ nebyla pro $B$ definována...

  Musí tedy platit alespoň jedna z podmínek:
  - (S) - $g$ je spojitá v $B$
  - (P) - $exists xi > 0: forall x in P(A, xi): f(x) != B$

  Potom platí:
  $
    lim_(x->A) (g compose f)(x) = C\
  $
]

#proof[
  - nejprve předpokládejme (S), volme $epsilon > 0$

  $
    exists delta > 0 sq forall x in P(B, delta): g(x) in U(C, epsilon)\
    exists kappa > 0 sq forall y in P(A, kappa): f(y) in U(B, delta)\
  $

  Pokud by  $P(B, delta) = U(B, delta)$, potom dostávám $exists kappa > 0 sq forall x in P(A, kappa): g(f(x)) in U(C, epsilon)$

  -> musím buďto do $P(B, delta)$ přidat bod $B$ - to můžu v případě že je $g$ spojitá v $B$ - (S)

  -> nebo funkce $f$ nenabývá na $P(A, kappa)$ hodnoty $B$ - tedy můžu nahradit $U(B, delta)$ množinou $P(B, delta)$ - (P)
]

==== Spojitost složené funkce
Mějme $f compose g$, pak je li $g(a) = b$ v bodě $a$ spojitá, pak jestliže je $f(b) = c$ v bodě $b$spojitá, pak $f compose g$ je spojitá v bodě $a$.

např. $sqrt(x^3 + x - 1)$ je spojitá na svém definičním oboru

#pb()
==== Věta o dvou strážnících (policajtech 👮)
#theorem[
  Mějme $f,g$ a $lim_(x->a) f(x) = lim_(x->a) g(x) = A$.

  Pak pro funkci $h(x)$, pro kterou $forall x in P(a, xi): f(x) <= h(x) <= g(x)$

  Platí $lim_(x->a) h(x) = A$
]

#cetz.canvas({
  import cetz.draw: *

  let a = 0
  let L = 2
  let eps = 0.5
  let dlt = calc.sqrt(eps / 0.4)
  let xmin = -2.0
  let xmax = 2.0

  let f(x) = L - 0.4 * x * x
  let g(x) = L + 0.4 * x * x
  let h(x) = L + 0.3 * x * x * calc.sin(6 * x)

  let n = 160
  let xs = range(n + 1).map(i => xmin + (xmax - xmin) * i / n)

  rect((-2.4, L - eps), (2.4, L + eps), fill: gray.lighten(92%), stroke: none)
  line((-2.4, L + eps), (2.4, L + eps), stroke: (paint: gray.darken(25%), dash: "dashed"))
  line((-2.4, L - eps), (2.4, L - eps), stroke: (paint: gray.darken(25%), dash: "dashed"))

  line((-dlt, 0), (-dlt, L + eps), stroke: (paint: gray.darken(25%), dash: "dashed"))
  line((dlt, 0), (dlt, L + eps), stroke: (paint: gray.darken(25%), dash: "dashed"))

  line((-2.8, 0), (2.9, 0), mark: (end: ">"))
  line((0, 0), (0, 4.3), mark: (end: ">"))

  line(..xs.map(x => (x, g(x))), stroke: blue.darken(20%))
  line(..xs.map(x => (x, f(x))), stroke: blue.darken(20%))
  line(..xs.map(x => (x, h(x))), stroke: red.darken(20%))

  circle((a, L), radius: 0.06, fill: white, stroke: black)

  content((-2.45, L + eps), [$L + epsilon$], anchor: "east", padding: 0.1)
  content((-2.45, L - eps), [$L - epsilon$], anchor: "east", padding: 0.1)
  content((-2.45, L), [$L$], anchor: "east", padding: 0.1)

  content((2.15, g(xmax)), [$g$], anchor: "west", padding: 0.1)
  content((2.15, f(xmax)), [$f$], anchor: "west", padding: 0.1)
  content((2.15, h(xmax)), [$h$], anchor: "west", padding: 0.1)

  content((-dlt, -0.12), [$a - delta$], anchor: "north", padding: 0.1)
  content((dlt, -0.12), [$a + delta$], anchor: "north", padding: 0.1)
  content((a, -0.12), [$a$], anchor: "north", padding: 0.1)

  content((2.92, 0), [$x$], anchor: "west", padding: 0.05)
  content((0, 4.32), [$y$], anchor: "south", padding: 0.05)
})

#proof[
  Volme $epsilon > 0$.

  $
    forall delta_1 > 0 sq forall x in P(a, delta_1): f(x) in P(L, epsilon)\
    forall delta_2 > 0 sq forall x in P(a, delta_2): g(x) in P(L, epsilon)\
  $

  Volme $delta = min(delta_1, delta_2, xi) > 0$

  Potom $forall x in P(a, delta)$ máme

  $
    f(x) - L <= h(x) - L <= g(x) - L\
  $

  Odtud

  $
    abs(h(x) - L) <= max(abs(f(x) - L), abs(g(x) - L))\
  $

]

#pb()
===== Obdobně
Funkce 0-omezená má limitu 0

$
  lim_(x->a) f(x)g(x) = 0
$

pokud

$
  lim_(x->a) f(x) = 0
$

a existuje

$
  kappa > 0 "a" C > 0\
$

tak že

$
  abs(g(x)) & <= C sq forall x in P(a, kappa) \
$

důkaz pomocí dvou policajtů...

==== Funkce signum
$
  sgn(x) = cases(
    -1 & x < 0,
    0 & x = 0,
    1 & x > 0,
  )
$

#pb()
=== Jednostranné limity a spojitost
==== Definice - jednostranná limita
#definition[
  Nechť $f$ je reálná funkce, $a,L in RR$

  Potom říkáme že:
  + $f$ má limitu L *zleva*, pokud
    $
      forall e > 0 space exists delta > 0 space forall x in P^-(a, delta) : f(x) in U(L, epsilon)
    $
  + $f$ má limitu L *zprava*, pokud
    $
      forall e > 0 space exists delta > 0 space forall x in P^+(a, delta) : f(x) in U(L, epsilon)
    $

  Kde

  $
    P^-(a, delta) & = (a-delta, a) \
    P^+(a, delta) & = (a, a+delta) \
  $
]

===== Zkrácený zápis

+ $lim_(x->a-)$ - limita zleva
+ $lim_(x->a+)$ - limita zprava

==== Definice - jednostranná spojitost
#definition[
  Nechť $f$ je reálná funkce, $a in RR$

  Potom říkáme že:
  + $f$ je spojitá *zleva*, pokud
    $
      forall e > 0 space exists delta > 0 space forall x in U^-(a, delta) : f(x) in U(f(a), epsilon)
    $
  + $f$ je spojitá *zprava*, pokud
    $
      forall e > 0 space exists delta > 0 space forall x in U^+(a, delta) : f(x) in U(f(a), epsilon)
    $

  Kde

  $
    U^-(a, delta) & = (a-delta, a chevron.r \
    U^+(a, delta) & = chevron a, a+delta) \
  $
]

==== Důsledky
===== Ekvivalence s oboustrannou limitou
#corollary[
  $
    lim_(x->a) f(x) = L <=> (lim_(x->a-) f(x) = L) and (lim_(x->a+) f(x) = L)
  $
]

===== Reformulace základních vět
#corollary[
  Pro jednostranné limity platí přirozené reformulace základních vět - *VOLS*, *VLSF*, *V2S*...
]

==== Příklad
$
  f(x) & = sqrt(sin(x^2)) \
$

$sqrt(...)$ je spojitá zprava v $0$ a $sin(x^2)$ je spojitá v $0$ a *nezáporná* kolem $0$

=> dostávám oboustranou spojitost v $0$

#pb()
== Derivace
- *neformálně* - směrnice tečny v bodě - geometrická motivace

#cetz.canvas({
  import cetz.draw: *

  let f(x) = 0.15 * x * x + 0.6
  let df(x) = 0.3 * x
  let a = 1.4
  let b = 3.6
  let fa = f(a)
  let fb = f(b)
  let m-tan = df(a)
  let m-sec = (fb - fa) / (b - a)
  let blue = rgb("#0969da")
  let red = rgb("#cf222e")
  let grey = rgb("#57606a")
  let guide = (paint: gray, dash: "dotted", thickness: 0.6pt)

  // Axes
  line((-0.5, 0), (5.2, 0), mark: (end: ">"), stroke: 0.8pt, name: "xaxis")
  line((0, -0.4), (0, 4.2), mark: (end: ">"), stroke: 0.8pt, name: "yaxis")
  content("xaxis.end", $x$, anchor: "west", padding: 0.12)
  content("yaxis.end", $y$, anchor: "south", padding: 0.12)

  // Guide lines to the axes + labels a, b, f(a), f(b)
  line((a, 0), (a, fa), stroke: guide)
  line((b, 0), (b, fa), stroke: guide)
  line((0, fa), (a, fa), stroke: guide)
  line((0, fb), (b, fb), stroke: guide)
  content((a, 0), $a$, anchor: "north", padding: 0.12)
  content((b, 0), $b$, anchor: "north", padding: 0.12)
  content((0, fa), $f(a)$, anchor: "east", padding: 0.12)
  content((0, fb), $f(b)$, anchor: "east", padding: 0.12)

  // Triangle Δx, Δy
  let tri = (paint: gray.darken(20%), dash: "dashed", thickness: 0.8pt)
  line((a, fa), (b, fa), stroke: tri)
  line((b, fa), (b, fb), stroke: tri)
  content(((a + b) / 2, fa), $Delta x$, anchor: "north", padding: 0.12)
  content((b, (fa + fb) / 2), $Delta y$, anchor: "west", padding: 0.12)

  // Curve (starts at the y-axis)
  let pts = range(91).map(i => {
    let x = 4.2 * i / 90
    (x, f(x))
  })
  line(..pts, stroke: 1.5pt + blue)
  content((4.2, f(4.2)), text(fill: blue, $f$), anchor: "south-east", padding: 0.1)

  // Secant – solid, so it doesn't blend with the dashed triangle
  let sec(x) = fa + m-sec * (x - a)
  line((0.8, sec(0.8)), (4.4, sec(4.4)), stroke: 1pt + grey)
  content((4.4, sec(4.4)), text(fill: grey)[sečna], anchor: "west", padding: 0.1)

  // Tangent – shortened so the label doesn't collide with Δy
  let tan(x) = fa + m-tan * (x - a)
  line((0.3, tan(0.3)), (2.6, tan(2.6)), stroke: 1.2pt + red)
  content((2.6, tan(2.6)), text(fill: red)[tečna], anchor: "west", padding: 0.1)

  // Points A, B
  circle((a, fa), radius: 0.05, fill: black, stroke: none)
  circle((b, fb), radius: 0.05, fill: black, stroke: none)
  content((a, fa), $A$, anchor: "south-east", padding: 0.12)
  content((b, fb), $B$, anchor: "south-east", padding: 0.12)
})

- aproximace - další motivace
$
  f[x_0](x) & = f(x_0) + f'(x_0) (x-x_0) = T_(x_0)^f (x) \
$

- fyzikální - např. okamžitá rychlost...

=== Formální definice
#definition[
  #important(caption: "formální definice derivace funkce v bodě")[$
    f'(x_0) & = lim_(dif x->0) (f(x_0 + dif x) - f(x_0))/(dif x) = lim_(x->x_0) (f(x) - f(x_0))/(x - x_0) \
  $]

  ekvivalentně definujeme jednostranné derivace...

  #important(caption: "formální definice derivace funkce v bodě zprava")[$
    f'_+(x_0) & = lim_(dif x->0^+) (f(x_0 + dif x) - f(x_0))/(dif x) = lim_(x->x_0^+) (f(x) - f(x_0))/(x - x_0) \
  $]

  #important(caption: "formální definice derivace funkce v bodě zleva")[$
    f'_-(x_0) & = lim_(dif x->0^-) (f(x_0 + dif x) - f(x_0))/(dif x) = lim_(x->x_0^-) (f(x) - f(x_0))/(x - x_0) \
  $]

  existují-li limity
]

=== Poznámky, příklady
==== Kromě $x^2 sin(1/x)$ je dobré mít na paměti i:
$
  f(x) = cases(
    x^2 & sq x in QQ,
    0 & sq x in.not QQ
  )
$

==== $x^2 sin(1/x)$
$x^2 sin(1/x)$ má očividně derivaci všude, dodefinováno - derivace v $0 = 0$

#pb()
==== Derivace a jednostranné derivace
Funkce má oboustrannou *vlastní* derivaci právě ve chvíli kdy existují jednostranné derivace a jsou stejné

$
  f'(a) & = L <=> f_+ '(a) = L and f_- '(a) = L \
$

==== Derivace a spojitost
Pokud existuje *vlastní* $f'(a)$, potom je $f(a)$ spojitá

==== Pochybný zápis derivací 😈
rozdíl mezi $(f(x))'$ - derivace konstanty... a $f'(x)$

píšeme ale $(x^2)' = 2x$ - z praktických důvodů...

máme definované:
$
  (x^2)' & = 2x \
  (1/x)' & = - 1/x^2 \
$

nemáme definované, použijeme axiomy...
$
    (e^x)' & = e^x \
  (sin x)' & = cos x \
$

spočítáme
$
   f(x) & = x^2 \
  f'(x) & = lim_(x->a) (f(x) - f(a))/(x - a) = lim_(x->a) (x^2 - a^2)/(x - a) & = x + a = 2a \
$

a
$
   f(x) & = 1/x \
  f'(x) & = lim_(x->a) (1/x - 1/a)(x - a) & = lim_(x->a) ((a-x)/(x a))(x - a) = lim_(x->a) (- 1/(x a)) = 1/a^2 \
$

pro $f(x) = e^x$ využijeme $lim_(x->0) (e^x - 1)/(x) = 1$, $x^a = e^(a + b) = e^a e^b$

$
  f'(a) & = lim_(x->a) (e^x - e^a)/(x - a) = e^a lim_(x->a) (e^(x-a) - 1)/(x-a) = e^a
$

pro $f(x) = sin(x)$ použijeme $lim_(x->0) (sin x)/x = 1$ a součtové vzorce...

#pb()
=== Tečna jako aproximace
zajímá nás tento výraz - jak dobrá je tečna aproximace
$
                     f(x) - T^f_a (x) & = f(x) - (f(a) + f'(a)(x-a)) \
  lim_(x->a) (f(x) - T^f_a (x))/(x-a) & = lim_(x->a) (f(x) - (f(a) + f'(a)(x-a)))/(x-a) \
                                      & = lim_(x->a) (f(x) - f(a))/(x-a) - f'(a) (x-a)/(x-a) \
                                      & = lim_(x->a) f'(a) - f'(a) = 0 \
$

Tečna aproximuje funkci lépe než lineárně, platí i obráceně

pokud $L(x) = alpha(x-a) + beta$ aproximuje funkci lépe než lineárně, je tečna

chceme tedy, aby $L(a) = f(a) => beta = f(a)$

$
  0 = lim_(x->a) (f(x) - L(x))/(x-a) = lim_(x->a) (f(x) - (alpha(x-a) + f(a)))/(x-a) = lim_(x->a) (f(x) - f(a))/(x-a) - alpha => alpha = f'(a)
$

tedy
$
  L(x) & = f'(a)(x-a) + f(a) \
$

=== Aritmetika derivací intuitivně
==== Součet
$
  (f + g)'(a) &= f'(a) + g'(a)\
  lim_(x->a) ((f+g)(x) - (T_a^f (x) + T_a^g (x)))/(x-a) &= lim_(x->a) ((f(x) - T_a^f (x))/(x-a) + (g(x) - T_a^g (x))/(x-a)) =^"VOAL" 0\
$
$
  T_a^f (x) + T_a^g (x) & = f(a) + f'(a)(x-a) + g(a) + g'(a)(x-a) = f(a) + g(a) + (f'(a) + g'(a))(x-a) \
$
==== Součin
$
    & lim_(x->a) (f(x) g(x) - T_a^f (x) dot.op T_a^g (x))/(x-a) \
  = & lim_(x-a) (f(x) g(x) - f(x) T_a^g (x) + f(x) T_a^g (x) - T_a^f (x) dot.op T_a^g (x))/(x-a) \
  = & lim_(x-a) f(x) dot.op (g(x) - T_a^g (x))/(x-a) + T_a^g (x) dot.op (f(x) - T_a^f (x))/(x-a) =^"VOAL" 0 \
$

tedy

$
  0 = &lim_(x->a) (f(x) dot.op g(x) - (f(a) + f'(a)(x-a))(g(a) + g'(a)(x-a)))/(x-a)\
  =^"VOAL" &lim_(x->a) (f(x) g(x) - (f(a)g(a) + (f'(a)g(a) + f(a) g'(a))(x-a)))/(x-a) - lim_(x->a) f'(a) g'(a) ((x-a)^2)/(x-a)\
$

odtud:

$
            T_a^(f g) & = f(a)g(a) + (f'(a)g(a) + f(a)g'(a))(x-a) \
  (f(x) dot.op g(x))' & = f'(a)g(a) + f(a)g'(a) \
$

#pb()
=== Věta - Aritmetika derivací
#theorem[
  Nechť $f, g$ jsou reálné funkce, $a in RR$ a nechť existují $f'(a), g'(a)$.

  Potom
  + $(f+g)'(a) = f'(a) + g'(a)$
  + $(f dot.op g)'(a) = f'(a)g(a) + f(a)g'(a)$
  + $(f/g)'(a); g'(a) != 0 = (f'(a)g(a) - f(a)g'(a))/(g(a)^2)$
]

První dva vzorce máme odvozené, třetí necháme na později.

=== Derivace složené funkce
Mějme $f,g$ reálné funkce, $a in RR$, existují $(f' compose g)(a), g'(a)$.

Potom nás zajímá

$
  (f compose g)'(a) = ?
$

Máme

$
                     T_a^g (x) & = g(a) + g'(x-a) \
                  T_g(a)^f (x) & = (f compose g)(a) + (f' compose g)(x-a) \
  (T_g(a)^f compose T_a^g) (x) & = (f compose g)(a) + (f' compose g)(a) (g(a) + g'(a)(x-a) - g(a)) \
  (T_g(a)^f compose T_a^g) (x) & = (f compose g)(a) + (f' compose g)(a) (g'(a)(x-a)) \
  (T_g(a)^f compose T_a^g) (x) & = (f compose g)(a) + (f compose g)'(a) (x-a) \
$

Potřebujeme

$
  lim_(x->a) ((f compose g)(x) - (T_g(a)^f compose T_a^g)(x))/(x-a) & = 0 \
$

Aproximace tečnou jinak

pro
$
  phi(x) = (h(x) - T_a^h (x))/(x-a)
$

platí
$
  lim_(x->a) phi(x) & = 0 \
$

mějme
$
  accent(phi, ~) (x) = cases(
    phi(x) & space x != a space inter D_phi,
    0 & space x = a
  )
$

#pb()
tedy $accent(phi, ~)$ je spojitá v bodě $a$

a tedy
$
  h(x) - T_a^h (x) & = accent(phi, ~)(x)(x-a) \
$
jde k nule rychleji než lineárně - násobím dvě věci co jdou lineárně k nule - alternativní formulace lepší než lineární aproximace

zapíšeme si toto pro vnější funkci:

$
  & lim_(x->a) ((f compose g)(x) - (T_g(a)^f compose T_a^g)(x))/(x-a) \
  = & lim_(x->a) ((f compose g)(x) - (T_g(a)^f compose g)(x) + (T_g(a)^f compose g)(x) - (T_g(a)^f compose T_a^g)(x))/(x-a)\
  = & lim_(x->a) ((f compose g)(x) - (T_g(a)^f compose g)(x))/(x-a) + ((T_g(a)^f compose g)(x) - (T_g(a)^f compose T_a^g)(x))/(x-a)\
$

Víme, že
$
  f(y) - T^f_g(a)(y) = psi(y)(y-g(a))
$

$psi$ je spojitá v $g(a)$ a $psi(g(a)) = 0$

Tedy
$
  = & lim_(x->a) ((psi compose g)(x) dot.op (g(x) - g(a)))/(x-a) + ((f compose g)(a) dot.op (g(x) - T_a^g (x)))/(x-a) \
  = & lim_(x->a) (psi compose g)(x) dot.op lim_(x->a) (g(x) - g(a))/(x-a) + (f' compose g)(a) lim_(x->a) (g(x) - T_a^g (x))/(x-a)\
  =^"VOLSF S" & 0 dot.op g'(a) + (f' compose g)(a) dot.op 0\
  = & 0\
$

A tedy $T^f_g(a) compose T^g_a$ je tečna k $f compose g$ a tedy $(f' compose g)(a) dot.op g'(a)$ je derivace

Jenom zápis kde si dodefinujeme $psi$ abychom mohli rozšířit

$
  lim_(x->a) ((f compose g)(x) - (f compose g)(a))/(x-a)
$

na
$
  lim_(x->a) ((f compose g)(x) - (f compose g)(a))/(g(x)-g(a)) dot.op (g(x)-g(a))/(x-a)
$

#theorem[
  Nechť, $f, g$ jsou reálné funkce, $a in RR$, existuje $(f' compose g)(a), g'(a)$, pak existuje

  $
    (f compose g)'(a) = (f' compose g)(a) dot.op g'(a)
  $
]

#pb()
=== Derivace podílu
$
  (1/x)' & = - 1/x^2 \
$

a tedy podle věty o derivaci složené funkce

$
  (1/f(x))' & = - 1/f(x)^2 dot.op f'(x) = - (f'(x))/f(x)^2 \
$

a konečně

$
  (f/g)' & = (f dot.op 1/g)' = f' dot.op 1/g + f dot op (1/g)' = f' dot.op 1/g + f dot op - (g')/g^2 = (f'g - f g')/g^2
$

#important(caption: "derivace podílu")[$
  (f'g - f g')/g^2
$]

==== Příklad
$
  tan(x)' = (sin(x)/cos(x))' = (cos^2(x) + sin^2(x))/(cos^2(x)) = 1/(cos^2(x))
$

#pb()
=== Derivace inverzní funkce
==== Intuitivně
geometricky pro např. exponenciálu

#cetz.canvas({
  import cetz.draw: *

  let a = 0.7
  let ya = calc.exp(a)
  let m = calc.exp(a)
  let s = 1 / m
  let dash-stroke = (paint: gray, dash: "dashed", thickness: 0.5pt)

  // axes
  line((-2.2, 0), (5.3, 0), mark: (end: ">"))
  line((0, -2.2), (0, 5.3), mark: (end: ">"))
  content((5.3, 0), [$x$], anchor: "west", padding: 0.1)
  content((0, 5.3), [$y$], anchor: "south", padding: 0.1)

  // y = x
  line((-2.1, -2.1), (5.1, 5.1), stroke: (paint: gray, dash: "dashed"))
  content((4.5, 4.5), [$y = x$], anchor: "south-east", padding: 0.12)

  // exp curve
  let pe = range(0, 37).map(i => {
    let x = -2 + 3.6 * i / 36
    (x, calc.exp(x))
  })
  line(..pe, stroke: blue.darken(30%))
  content((1.3, calc.exp(1.3)), [$y = e^x$], anchor: "south-east", padding: 0.15)

  // ln curve
  let pl = range(0, 37).map(i => {
    let t = 0.18 + 4.8 * i / 36
    (t, calc.ln(t))
  })
  line(..pl, stroke: red.darken(30%))
  content((3.0, calc.ln(3.0)), [$y = ln x$], anchor: "north-west", padding: 0.15)

  // helper lines showing the mirror relation
  line((a, 0), (a, ya), stroke: dash-stroke)
  line((0, ya), (a, ya), stroke: dash-stroke)
  line((ya, 0), (ya, a), stroke: dash-stroke)
  line((0, a), (ya, a), stroke: dash-stroke)

  // tangent on exp at P
  let P = (a, ya)
  line((a - 0.9, ya - m * 0.9), (a + 0.9, ya + m * 0.9), stroke: blue.darken(30%), name: "t1")
  circle(P, radius: 0.06, fill: blue.darken(30%), stroke: none)
  content((rel: (-0.12, 0.12), to: P), [$P$], anchor: "south-east", padding: 0.05)
  content("t1.end", [$m = e^(x_0)$], anchor: "south-west", padding: 0.12)

  // tangent on ln at Q (mirror image)
  let Q = (ya, a)
  line((ya - 1.8, a - s * 1.8), (ya + 1.8, a + s * 1.8), stroke: red.darken(30%), name: "t2")
  circle(Q, radius: 0.06, fill: red.darken(30%), stroke: none)
  content((rel: (0.12, -0.12), to: Q), [$Q$], anchor: "north-west", padding: 0.05)
  content("t2.end", [$1/m$], anchor: "north-west", padding: 0.12)

  // axis markers
  content((a, -0.15), [$x_0$], anchor: "north", padding: 0.05)
  content((-0.15, ya), [$e^(x_0)$], anchor: "east", padding: 0.05)
})

$
           T^f_a (x) & = f(a) + f'(a)(x-a) \
                   y & = f(a) + f'(a)(x-a) \
  (y - f(a))/(f'(a)) & = x-a = x - inv(f)(f(a)) \
                   x & = inv(f)(f(a)) + 1/(f'(a))(y-f(a)) = T^(inv(f))_f(a) (x) \
$

dostávám derivaci jako lineární člen tečny

$
  (inv(f))'(f(a)) & = 1/(f'(a)) \
$

Vezměme si
$
   x & = inv(f)(f(x)) \
  x' & = (inv(f)(f(x)))' \
   1 & = (inv(f)(f(x)))' \
   1 & = f^(-1)'(f(x))f'(x) \
$

Tedy
#important[$
  f^(-1)'(f(x)) & = 1/(f'(x)) \
$]

A navíc
$
   x & = f(inv(f)(x)) \
  x' & = (f(inv(f)(x)))' \
   1 & = f'(inv(f)(x)) f^(-1)'(x) \
$

Tedy
#important[$
  f^(-1)'(x) & = 1/(f'(inv(f)(x)))
$]

==== Příklady
===== 1.
$
       f(x) & = e^x \
  inv(f)(x) & = ln x \
    (ln x)' & = 1/e^(ln x) = 1/x \
$


===== 2.
$
         f(x) & = tan x \
    inv(f)(x) & = arctan x \
  (arctan x)' & = 1/(1/cos^2 arctan x) = cos^2 arctan x = \
      tan^2 x & = (sin^2 x)/(cos^2 x) = (1 - cos^2 x)/(cos^2 x) = 1/(cos^2 x) - 1 \
      cos^2 x & 1/(1 + tan^2 x) \
$
tedy
$
  (arctan x)' & = 1/(1 + tan^2 arctan x) = 1/(1 + x^2) \
$

==== Poznámky
$
  (inv(f))' = 1/(f'(inv(f)(x)))
$

pokud by $f^(-1)'$ v $f(a)$ existovala, potom $inv(f)$ je spojitá v $f(a)$

zároveň očekáváme $f'(a) != 0$

==== Věta o derivaci inverzní funkce (*lokální*!!!)
#theorem[
  Nechť $f$ je reálná funkce, $a in RR$ a $f$ je prostá => existuje $inv(f)$ inverzní funkce

  pokud $f'(a)$ existuje je $f'(a) != 0$ a navíc $inv(f)$ je spojitá v $f(a)$

  potom existuje $inv(f)(f(a))$ a platí $f^(-1)'(f(a)) = 1/(f'(a))$
]

#proof[
  $
    & lim_(x->f(a)) (inv(f)(x) - inv(f)(f(a)))/(x - f(a)) = lim_(x->f(a)) (inv(f)(x) - a)/(x - f(a)) \
    = & lim_(x->f(a)) (inv(f)(x) - a)/(f(inv(f)(x)) - f(a)) \
    = & lim_(y->a) (y-a)/(f(y) - f(a)) \
    "VOLSF(P) - "inv(f) "je prostá" & lim_(x->f(a)) inv(f)(x) = inv(f)(f(a)) = a \
    "tedy" = & lim_(y->a) (y-a)/(f(y) - f(a)) = 1/(f'(a)) \
  $
]

==== Derivace jako funkce
Často používané značení

$f'$ je funkce: $f': x |-> f'(x)$ kde $|->$ je přiřazení

==== Derivace inverzní funkce "globálně"
#cetz.canvas({
  import cetz.draw: *

  // ---- Left: f(x) = e^x and f'(x) = e^x ----
  let f1(x) = calc.exp(x)
  let pts1 = range(81)
    .map(i => {
      let x = -2 + 3.7 * i / 80
      (x, 0.5 * f1(x))
    })
    .filter(p => p.at(1) <= 2.6)
  line(..pts1, stroke: blue.darken(20%))
  line(..pts1, stroke: red.darken(10%), dash: "dashed")

  line((-2.3, 0), (1.9, 0), mark: (end: ">"), name: "ax1")
  line((0, -0.3), (0, 2.8), mark: (end: ">"), name: "ay1")
  content("ax1.end", [$x$], anchor: "west", padding: 0.1)
  content("ay1.end", [$y$], anchor: "south", padding: 0.1)

  line((0.2, -0.7), (0.6, -0.7), stroke: blue.darken(20%))
  content((0.65, -0.7), text(size: 8pt, fill: blue.darken(20%))[$f(x) = e^x$], anchor: "west", padding: 0.05)
  line((0.2, -1.1), (0.6, -1.1), stroke: red.darken(10%), dash: "dashed")
  content((0.65, -1.1), text(size: 8pt, fill: red.darken(10%))[$f'(x) = e^x$], anchor: "west", padding: 0.05)

  // ---- Right: f(x) = tan x and f'(x) = 1/cos^2 x ----
  group({
    set-origin((5.5, 0))
    let g(x) = calc.tan(x)
    let dg(x) = 1 / calc.pow(calc.cos(x), 2)

    let pts2 = range(151)
      .map(i => {
        let x = -1.5 + 3.0 * i / 150
        (x, 0.4 * g(x))
      })
      .filter(p => calc.abs(p.at(1)) <= 2.6)
    line(..pts2, stroke: blue.darken(20%))

    let pts3 = range(151)
      .map(i => {
        let x = -1.5 + 3.0 * i / 150
        (x, 0.4 * dg(x))
      })
      .filter(p => p.at(1) <= 2.6)
    line(..pts3, stroke: red.darken(10%), dash: "dashed")

    line((-1.7, 0), (1.7, 0), mark: (end: ">"), name: "ax2")
    line((0, -0.3), (0, 2.8), mark: (end: ">"), name: "ay2")
    content("ax2.end", [$x$], anchor: "west", padding: 0.1)
    content("ay2.end", [$y$], anchor: "south", padding: 0.1)

    line((1.571, -0.3), (1.571, 2.8), stroke: gray, dash: "dashed")
    line((-1.571, -0.3), (-1.571, 2.8), stroke: gray, dash: "dashed")

    line((0.2, -0.7), (0.6, -0.7), stroke: blue.darken(20%))
    content((0.65, -0.7), text(size: 8pt, fill: blue.darken(20%))[$f(x) = tan x$], anchor: "west", padding: 0.05)
    line((0.2, -1.1), (0.6, -1.1), stroke: red.darken(10%), dash: "dashed")
    content((0.65, -1.1), text(size: 8pt, fill: red.darken(10%))[$f'(x) = 1/cos^2 x$], anchor: "west", padding: 0.05)
  })
})

stačí $f' > 0$

Nechť $f: (alpha, beta) -> RR$ a $f' > 0$ na $(alpha, beta)$ nebo $f' < 0$ na $(alpha, beta)$

Potom $f: (alpha, beta) ->^"na" (gamma, delta)$, $f$ je prostá na $(alpha, beta)$ a $inv(f)$ je spojitá na $(gamma, delta)$

Pak můžu všude na $(gamma, delta)$ použít lokální verzi derivace inverzní funkce a dostanu $f^(-1)'(x) = 1/(f'(inv(f)(x))); sq x in (gamma, delta)$

#proof(title: [náznak])[
  $f' > 0$ znamená $f$ je rostoucí $x > y => f(x) > f(y)$

  tedy $f$ je prostá a zároveň $inv(f)$ je spojitá

  atd... atd...
]

#pb()
==== Goniometrické a hyperbolické funkce a jejich inverze
- máme např. $sin$, $sin' = cos$
- nebo $cos$, $cos' = -sin$
- a tedy splňuje např. homogenní diferenciální rovnici druhého řádu - $y'' = -y$
- dále máme $sin^2 x + cos^2 x = 1$

- mějme např $cos x$ jako derivaci $sin x$ na intervalu $(-pi/2, pi/2)$, kde je kladná

tedy $arcsin(x) = sin^(-1)(x)$ je definována na intervalu $(-1,1)$ a platí

$
  arcsin(x)' = 1/(sin'(arcsin(x))) = 1/(cos(arcsin(x))) "  kde" cos x = sqrt(1-sin^2 x)\
  "tedy" arcsin(x)' = 1/sqrt(1-sin^2 arcsin x) = 1/sqrt(1-x^2)
$

- pro $arccos, arctan, arccotg$ postupuji analogicky

- hyperbolické funkce
$
  sinh x & = (e^x - e^(-x))/2 \
  cosh x & = (e^x + e^(-x))/2 \
   sinh' & = cosh \
   cosh' & = sinh \
$

- splňují homogenní diferenciální rovnici druhého řádu $y'' = y$

$
  cosh^2 x - sinh^2 x = (e^x + e^(-x))/2 - (e^x - e^(-x))/2 = (e^(2x) + 2 + e^(-2x) - (e^(2x) - 2 + e^(-2x)))/4 = 4/4 = 1
$

inverzní funkce

$
  argsinh & = sinh^(-1) \
  argcosh & = cosh^(-1) \
$

a jejich derivace

$
    argsinh' & = 1/(sinh' argsinh) = 1/(cosh argsinh) \
  "kde" cosh & = sqrt(1 + sinh^2) \
      "tedy" & = 1/sqrt(1 + sinh^2 argsinh) = 1/sqrt(1 + x^2) \
$

- analogicky pro $argcosh, argtanh, argcotgh$

kde $tanh = sinh/cosh$ a $cotgh = cosh/sinh$

#pb()
==== Derivace vyšších řádů
Nechť $f$ je reálná funkce, $a in RR$

Druhou derivaci $f$ v $a$ definujeme limitou

$
  f''(a) & = lim_(x->a) (f'(x) - f'(a))/(x-a) \
$

Má-li limita smysl

Obecně pro $n in NN$ definujeme rekurentně derivaci řádu $n$ v bodě $a$ jako

#definition(title: "Derivace n-tého řádu")[$
  f^(n)(a) = lim_(x->a) (f^(n-1)(x) - f^(n-1)(a))/(x-a) = f^(n-1)'
$]

A značíme $f = f^0$

==== Leibnitzův vzorec
binomická věta strikes again!!!
#definition(title: "Leibnitzův vzorec")[$
  (f dot.op g)^(n) = sum_(k=0)^n binom(n, k) f^(k) g^(n-k)
$]

==== Předbíháme letní semestr - parciální derivace
$
  f: RR^n -> RR; sq "např." f: RR^3 -> RR
$

Derivuji podle jedné proměnné

#definition(title: "Parciální derivace")[$
  (partial f)/(partial x)(x, y, z) = lim_(t->0) (f(x + t, y, z) - f(x, y, z))/t
$]

např.

$
  (partial)/(partial x) (x^2 + y^2 + z^2) = 2x + 0 + 0\
$

pozor na rozdílné značení:
- $dif/(dif x)$ je *normální derivace*(derivace funkce jedné proměnné $x$)
- $partial/(partial x)$ je *parciální derivace* podle proměnné $x$

#pb()
== Primitivní funkce - neurčitý integrál
- limity - teoretický koncept
- derivace - praktický koncept
ať to znamená co to znamená
- neurčitý integrál - úloha(asi docela důležitá)
  - hledáme funkci jestliže máme zadanou její derivaci(opačný proces...)
  - při počítání určitých integrálů
  - při řešení diferenciálních rovnic

$
  y' & = f \
$
např.
$
  y' & = x^2 \
   y & = x^3/3 +c \
$

nebo
$
  x y' + y = x^2\
  (x y)' = x^2\
  x y = x^3/3\
  y = x^2/3 + c\
$

nebo
$
      x y' - y & = x^2 \
  y'/x - y/x^2 & = 1 \
        (y/x)' & = 1 \
           y/x & = x \
             y & = x^2 + c \
$

obecně
#important[$
  y' + a(x) y & = b(x) \
$]

#pb()
=== Definice neurčitého integrálu
#definition(title: "Neurčitý integrál, primitivní funkce")[
  Nechť $f$ je reálná funkce definovaná na *otevřeném intervalu* $I$.

  Říkáme, že reálná funkce $F$ definovaná na $I$ je *primitivní* funkce k $f$,\ jestliže $F' = f$.

  *Neurčitý integrál* je množina všech primitivních funkcí $F$ k $f$ na $I$.
]
==== Poznámky a příklady
===== Značení
- Primitivní funkce -> *PF*
- Neurčitý integrál -> $integral f$ nebo $integral f(x) dif x$

- je li $F$ *PF* k $f$ na $I$, potom:
  $
    integral f & = {F + C| C in RR} \
  $
===== Rovnost až na konstantu
Zápis - rovnost až na konstantu $eqc$

$
                   M & eqc f -> M = {f + c | c in RR} \
  integral x^2 dif x & eqc x^3/3 \
$

===== Spojitost a primitivní funkce
- *PF* je *vždy spojitá* na $I$, protože má na $I$ v každém bodě vlastní derivaci
- *každá* $f$ spojitá na $I$ má primitivní funkci

===== Výpočet PF/$integral$

====== pasivní mobové 😁

Tabulkové integrály:
$
  integral sin x dif x & eqc -cos x \
    integral x^2 dif x & eqc x^3/3 \
    integral x^n dif x & eqc x^(n+1)/(n+1) \
$

integrál součtu
$
              integral f + g & eqc integral f + integral g \
  integral sin x + x^2 dif x & eqc integral sin x dif x + integral x^2 dif x eqc -cos x + x^3/3 \
$

====== neutrální mobové 😩
$
  (f g)' & = f'g + f g' -> integral f'g + f g' = integral f'g + integral f g' => #important([$integral f'g = f g - integral f g'$]) \
  (f compose g)' & = f'compose g dot.op g' -> #important([$integral f' compose g dot.op g = f compose g$])
$

např. mám složenou funkci a derivaci vnitřní funkce(řešíme pomocí substituce...)
$
  integral (sin (log x))/x dif x = integral 1/x sin(log x) = -cos(log x)
$

např. *per partes*
$
  integral x cos(x) dif x = x sin x - integral sin x dif x eqc x sin x + cos x\
$

====== hostile mobové 😭
např.

$
  integral sqrt(1 + x^2) dif x & = \
$

vím, že
$
  cosh^2 x - sinh^2 x & = 1 \
             cosh^2 x & = 1 + sinh^2 x \
            (sinh x)' & = cosh x \
$

$
  & = integral sqrt(1 + sinh^2 t) cosh t dif t \
  & = integral sqrt(cosh^2 t) cosh t dif t \
  & = integral cosh^2 t dif t \
  & = integral ((e^t + e^(-t))/2)^2 dif t \
  & = integral 1/4 e^(2t) + 1 + 1/4 e^(-2t) dif t \
  & eqc H(t) \
  & eqc H(argsinh x) \
$

#pb()
ještě pomocí per partes
$
  & integral sqrt(1 + x^2) dif x \
  = & integral 1 dot.op sqrt(1 + x^2) dif x \
  g & = sqrt(1 + x^2) \
  g' & = x/sqrt(1 + x^2) \
  f' & = 1 \
  f & = x \
  = & x sqrt(1 + x^2) - integral x^2/sqrt(1 + x^2) dif x \
  = & x sqrt(1 + x^2) - integral (1 + x^2 - 1)/sqrt(1 + x^2) dif x \
  = & x sqrt(1 + x^2) - integral (1 + x^2)/sqrt(1 + x^2) dif x + integral (1)/sqrt(1 + x^2) dif x \
  = & x sqrt(1 + x^2) - integral sqrt(1 + x^2) dif x + integral (1)/sqrt(1 + x^2) dif x \
  integral sqrt(1 + x^2) dif x eqc & x sqrt(1 + x^2) - integral sqrt(1 + x^2) dif x + integral (1)/sqrt(1 + x^2) dif x \
  2 integral sqrt(1 + x^2) dif x eqc & x sqrt(1 + x^2) + integral (1)/sqrt(1 + x^2) dif x \
  2 integral sqrt(1 + x^2) dif x eqc & x sqrt(1 + x^2) + argsinh x \
  integral sqrt(1 + x^2) dif x eqc & x/2 sqrt(1 + x^2) + 1/2 argsinh x space checkmark\
$

#pb()
=== Metoda per partes
#theorem(title: "Per partes pro neurčitý integrál")[
  Nechť $f,g$ jsou reálné funkce definované na intervalu $I = (a,b)$.

  Nechť navíc existují vlastní derivace $f',g'$ na intervalu $I = (a,b)$

  Potom platí

  #important[$
    integral f'g & = f g - integral f g' \
  $]

  má-li integrál napravo smysl.
]

#proof[
  Nechť $H eqc integral f g'$, potom

  $
    (f g - H)' = f'g + f g' - f g' = f'g\
  $
]

=== Metoda substituce
#theorem(title: "O substituci pro neurčitý integrál")[
  Nechť $f, phi$ jsou reálné funkce, kde $f: (a,b) -> RR$ a $phi: (alpha, beta) -> (a,b)$\ (tedy $f compose phi$ má smysl)

  *1. Věta o substituci*

  Nechť $f'$ existuje na $(a,b)$ a $phi'$ existuje na $(alpha, beta)$

  Potom

  #important[$
    integral phi' f' compose phi eqc f compose phi\
  $]

  *2. Věta o substituci*

  Nechť $phi'$ existuje na $(alpha, beta)$ a navíc $phi' > 0$ nebo $phi' < 0$ na $(alpha, beta)$\ (jen roste nebo jen klesá a je nenulová - *existuje inverze*)

  Nechť navíc $phi: (alpha,beta) ->^"na" (a,b)$

  Nechť dále $H$ je PF k $f' compose phi$ na $(alpha, beta)$

  Potom

  #important[$
    integral f eqc H compose inv(phi)\
  $]
]

#pb()
#proof(title: "1.")[
  $
    (f compose phi)' = phi' f' compose phi\
  $
]

#proof(title: "2.")[
  $
    (H compose inv(phi))' & = (H' compose inv(phi)) dp (inv(phi))' \
                          & = (phi' dp f compose phi) compose inv(phi) dp 1/(phi' compose inv(phi)) \
                          & = (phi' compose inv(phi)) dp (f compose phi compose inv(phi)) dp (1/(phi' compose inv(phi))) \
                          & = (1) dp (f compose phi compose inv(phi)) dp 1 \
                          & = f compose 1 \
                          & = f
  $
]

#pb()
==== Příklad 1.
$
  integral cos(log(x))/x dif x = integral 1/x cos(log(x)) dif x eqc sin(log(x))\
$
nebo

$
  integral cos(log(x))/x & = \
                       t & = log(x) \
                   dif t & = 1/x dif x \
                   dif x & = x dif t \
                         & = integral cos(t)/x x dif t \
                         & = integral cos t dif t \
                         & = sin t \
                         & = sin(log x) \
$

==== Příklad 2.
$
  integral sqrt(1 + x^2) dif x & = \
                             x & = sinh t \
                         dif x & = cosh x dif t \
                               & = integral sqrt(1 + sinh^2(t)) cosh t dif t \
                               & = integral cosh^2 t dif t \
                               & eqc H(t) \
                               & = H(argsinh x) \
$

#pb()

=== Lepení funkcí
- Primitivní funkce je *vždy spojitá*
- *Každá spojitá* funkce má primitivní funkci

např.

Primitivní funkce musí existovat vždy, integrand je definován a spojitý na $RR$
$
  integral e^abs(x) dif x
$
tedy
$
  e^abs(x) & = cases(
               e^x sq & x > 0,
               e^(-x) sq & x < 0,
             )
$

- na $(0, infinity)$
$
  integral e^abs(x) dif x & eqc e^x \
$
- na $(-infinity, 0)$
$
  integral e^abs(x) dif x & = \
                        t & = -x \
                    dif t & = - dif x \
                          & = - integral e^t dif t \
                          & eqc - e^t \
                          & = - e^(-x) \
$

slepíme si tyto dvě funkce

$
  integral e^abs(x) dif x & = cases(
                              e^x sq & x >= 0,
                              -e^(-x) + 2 sq & x < 0
                            )
$

zkusíme zderivovat na intervalech

$
  (cases(
      e^x sq & x >= 0,
      -e^(-x) + 2 sq & x < 0
    ))' & = cases(
            e^x sq & x >= 0,
            e^x sq & x < 0
          ) = e^x \
$

Nazvěme $G(x)$ PF k $e^abs(x)$ na $RR$

potom $G(x) = e^x + C$ pro $x in (0, infinity)$ pro nějaké $C$

potom $G(x) = -e^(-x) + D$ pro $x in (-infinity, 0)$ pro nějaké $D$

tedy $G = F + E$ na $RR without {0}$ (ale i v $0$) pro nějaké $E$

#pb()
#claim(title: "Lepení primitivních funkcí")[
  Nechť $f$ je reálná funkce, $a<b<c$.

  Nechť také $F_1$ je PF k $f$ na $(a,b)$.

  Nechť také $F_2$ je PF k $f$ na $(b,c)$.

  Předpokládejme navíc, že $f$ je spojitá na $(a,c)$,\ tedy má primitivní funkci na $(a,c)$

  Potom existují jednostranné limity $L_1 = lim_(x->b_-) F_1(x)$ a $L_2 = lim_(x->b_+) F_2(x)$

  a platí, že

  $
    F(x) & = cases(
             F_1(x) - L_1 sq & x in (a,b),
             F_2(x) - L_2 sq & x in (b,c),
             0 sq & x = 0,
           )
  $

  #cetz.canvas({
    import cetz.draw: *

    // Define coordinate bounds and points
    let a = 1.0
    let b = 5.0
    let c = 9.0
    let L1 = 3.5
    let L2 = 1.8

    // Draw coordinate axes
    set-style(stroke: (thickness: 0.8pt, paint: luma(100)))
    line((0.2, 0), (9.8, 0), mark: (end: "stealth"))
    line((0.5, -0.5), (0.5, 5.5), mark: (end: "stealth"))

    content((9.9, 0), [$x$], anchor: "west")
    content((0.5, 5.6), [$y$], anchor: "south")

    // Vertical dashed domain boundary lines
    set-style(stroke: (dash: "densely-dashed", thickness: 0.6pt, paint: luma(160)))
    line((a, 0), (a, 4.5))
    line((b, 0), (b, 4.5))
    line((c, 0), (c, 4.5))

    // Domain tick labels
    content((a, -0.35), [$a$])
    content((b, -0.35), [$b$])
    content((c, -0.35), [$c$])

    // --- Original unshifted primitives F_1(x) and F_2(x) (dashed / lighter) ---
    // F1 segment: curve from (a, 1.2) to (b, L1)
    bezier((a, 1.2), (b, L1), (2.2, 1.5), (3.8, 3.2), stroke: (
      paint: blue.lighten(50%),
      thickness: 1.2pt,
      dash: "dotted",
    ))
    // F2 segment: curve from (b, L2) to (c, 4.2)
    bezier((b, L2), (c, 4.2), (6.2, 1.9), (7.8, 3.0), stroke: (
      paint: olive.lighten(40%),
      thickness: 1.2pt,
      dash: "dotted",
    ))

    // Limit value markers on the b-line
    circle((b, L1), radius: 2.2pt, stroke: blue.lighten(30%), fill: white)
    content((b - 0.15, L1 + 0.3), [$L_1$], anchor: "south-east")

    circle((b, L2), radius: 2.2pt, stroke: olive, fill: white)
    content((b + 0.15, L2 - 0.3), [$L_2$], anchor: "north-west")

    // Vertical shift translation vectors (arrows showing normalization by -L_1 and -L_2)
    line((3.2, 2.7), (3.2, 2.7 - L1), mark: (end: "stealth"), stroke: (paint: gray, thickness: 0.7pt))
    content((3.3, 2.7 - L1 / 2), [$-L_1$], anchor: "west")

    line((7.2, 2.5), (7.2, 2.5 - L2), mark: (end: "stealth"), stroke: (paint: gray, thickness: 0.7pt))
    content((7.3, 2.5 - L2 / 2), [$-L_2$], anchor: "west")

    // --- Glued Primitive F(x) = continuous curve (solid, bold) ---
    // Shifted F1: y -> y - L1, terminates at (b, 0)
    bezier((a, 1.2 - L1), (b, 0), (2.2, 1.5 - L1), (3.8, 3.2 - L1), stroke: (paint: blue, thickness: 2pt))
    // Shifted F2: y -> y - L2, starts from (b, 0)
    bezier((b, 0), (c, 4.2 - L2), (6.2, 1.9 - L2), (7.8, 3.0 - L2), stroke: (paint: blue, thickness: 2pt))

    // Open boundary points at x = a and x = c
    circle((a, 1.2 - L1), radius: 2.5pt, stroke: blue, fill: white)
    circle((c, 4.2 - L2), radius: 2.5pt, stroke: blue, fill: white)

    // Glued point at x = b (continuous junction F(b) = 0)
    circle((b, 0), radius: 3pt, stroke: blue, fill: blue)
    content((b + 0.25, 0.45), [$F(b) = 0$], anchor: "south-west")

    // Curve labels
    content((2.2, 1.8), [$F_1(x)$], anchor: "south-east")
    content((8.0, 3.7), [$F_2(x)$], anchor: "south-west")
    content((4.3, -1.5), [$F(x) = F_1(x) - L_1$], anchor: "north")
    content((8.8, 1.6), [$F(x) = F_2(x) - L_2$], anchor: "north-west")
  })

]

#pb()
=== Metoda parciálních zlomků
Zajímá nás integrace racionálních funkcí. Chceme je rozložit na něco s čím umíme pracovat.

Jde o funkce následujícího typu - podíl polynomů

$
  R(x) & = P(x)/Q(x) \
$

Požadujeme
- aby $P,Q$ byly nesoudělné (jinak podělím)
- aby $deg(P) < deg(Q)$ (jinak podělím)
- umím rozložit $Q$ => $Q(x) = (x-alpha_1)^(n_1) dp (x-alpha_2)^(n_2) dots (x^2 + p_1 x + q_1)^(m_1) dots (x^2 + p_l x + q_l)^(m_l)$
  - kde komplexní kořeny mají tvar $(x^2 + p_i x + q_i)^(m_i) = (x- beta_i)^(m_i) dp (x- avg(beta_i))^(m_i)$
  - předpokládám koeficient $1$ u nejvyšší mocniny

Máme následující algoritmus:

$
  P(x)/(S(x)(x-alpha)^n) - (P(alpha)/S(alpha))/(x-alpha^n) = (P(x) - P(alpha)/S(alpha) S(x) )/(S(x) (x-alpha)^n)\
$

pak
$
  P(x) - P(alpha)/S(alpha) S(x) & = T^~(x) \
                 T^~(alpha) = 0 \
$
tedy
$
  T^~ & = (x-alpha)T(x) \
$

pak
$
  (P(x) - P(alpha)/S(alpha) S(x) )/(S(x) (x-alpha)^n) = (T(x) (x- alpha))/(S(x)(x-alpha)^n) = T(x)/(S(x)(x-alpha)^(n-1))
$

pokračuji dále a dále, odsekávám funkce typu

$
  C/(x-a)^k\
$

a tedy

$
  deg T <= max(deg P, deg S) - 1\
$

#pb()
Iterativním postupem vyjádříme podíl jako součet parciálních zlomků:

$
  P(x)/Q(x) = sum_i A_i/(x-x_i)^k
$

kde $A_i in RR or AA in CC$

pro $A_i in RR$ umíme integrovat

$
  integral A_i/(x-x_i)^k dif x = cases(
    A ln(abs(x-x_i)) sq & k=1,
    A_i (x-x_i)^(-k+1)/(-k + 1) sq & k!=1
  )
$

např.

$
  integral (x^2 + 1)/(x^3 - x) dif x & = dots \
                 (x^2 + 1)/(x^3 - x) & = A/x + B/(x-1) + C/(x+1) \
                                     & = (-1)/x + 1/(x-1) + 1/(x+1) \
  integral (x^2 + 1)/(x^3 - x) dif x & = integral (-1)/x dif x + integral 1/(x-1) dif x + integral 1/(x+1) dif x
$

pro komplexní kořen $a_i -> avg(a)_i$ je taky kořen se stejnou násobností $n in NN$

$
  -> A/(x-a)^n + B/(x-avg(a))^n\
$

vím, že $B = avg(A)$

převedu na společný jmenovatel, dole budu mít kvadratický polynom(pro $n=1$)...

tedy
$
  &-> A/(x-a) + avg(A)/(x-avg(a)) = (x(A+avg(A)) - (A avg(a) + avg(A) a))/(x^2 - x(a+avg(a)) + a avg(a)) = (C x + D)/(x^2 + p x + q)\
$

chceme integrovat pro $k>1$

$
  (C x + D)/(x^2 + p x + q)^k
$

pomocí lineární substituce(detaily na cvičení) převedu na tvar:

$
  (A x + B)/(x^2 + 1)^k
$

#pb()
tedy
$
  integral (A x + B)/(x^2 + 1)^k dif x & = A/2 integral (2x)/(x^2 + 1)^k dif x + B integral 1/(x^2 + 1)^k dif x \
                                       & = cases(
                                           ln(x^2 + 1) sq & k=1,
                                           (x^2 + 1)^(-k + 1)/(-k + 1) sq & k>1
                                         ) + B integral 1/(x^2 + 1)^k dif x
$

pro $k=1$

$
  B integral 1/(x^2 + 1) dif x eqc B arctan(x)
$

pro $k=2$ - hnusný trik(počítáme pro $k=1$)

nejprve per partes
$
      integral 1/(x^2 + 1) dif x & = dots \
                                 \
                  u = 1/(x^2 +1) & ; u' = (-2x)/(x^2 + 1)^2 \
                          v' = 1 & ; v = x \
                                 \
                                 & = x/(x^2 + 1) + integral (2x^2)/(x^2 + 1)^2 dif x \
                                 & = x/(x^2 + 1) + integral (2x^2 + 2 - 2)/(x^2 + 1)^2 dif x \
                                 & = x/(x^2 + 1) + integral (2x^2 + 2)/(x^2 + 1)^2 dif x - integral (2)/(x^2 + 1)^2 dif x \
      integral 1/(x^2 + 1) dif x & = x/(x^2 + 1) + integral (2x^2 + 2)/(x^2 + 1)^2 dif x - integral (2)/(x^2 + 1)^2 dif x \
  2 integral 1/(x^2 + 1)^2 dif x & = x/(x^2 + 1) + integral (2x^2 + 2)/(x^2 + 1)^2 dif x - integral (1)/(x^2 + 1) dif x \
  2 integral 1/(x^2 + 1)^2 dif x & = x/(x^2 + 1) + 2 integral (x^2 + 1)/(x^2 + 1)^2 dif x - integral (1)/(x^2 + 1) dif x \
  2 integral 1/(x^2 + 1)^2 dif x & = x/(x^2 + 1) + 2 integral 1/(x^2 + 1) dif x - integral (1)/(x^2 + 1) dif x \
  2 integral 1/(x^2 + 1)^2 dif x & = x/(x^2 + 1) + integral 1/(x^2 + 1) dif x \
  2 integral 1/(x^2 + 1)^2 dif x & = x/(x^2 + 1) + arctan x \
    integral 1/(x^2 + 1)^2 dif x & eqc 1/2 (x/(x^2 + 1) + arctan x) \
$

analogicky pro vyšší mocniny, začínám vždy s $k-1$ mocninou

#pb()

==== Převod na parciální zlomky(spousta substitucí)
např.
$
        & integral 1/(x + root(n, x+1)) \
        \
      t & = root(n, x+1) \
      x & = t^n - 1 \
  dif x & = n t^(n-1) dif t \
        \
        & = integral (n t^(n-1))/(t^n -1 + t) dif t \
$

postupuji dále podle parciálních zlomků...

#pb()
== Aplikace určitého integrálu - Diferenciální rovnice - ODR
=== Rovnice se separovanou proměnnou
rovnice typu:
$
  y' & = f(y) dp g(x) \
$
např.
$
  y' & = y^2 dp x^2 \
$
provedeme následující úpravu:

$
                 (y')/f(y) & = g(x) \
  integral (y')/f(y) dif x & = integral g(x) dif x \
$

$G$ PF k $g$

$F$ PF k $1/f$

$
  (F(y))' = y' 1/f(y)
$

nechť $t = y$

pak

$
  F(y) & = G + C \
     y & = inv(F) compose (G + C) \
  y(x) & = inv(F)(G(x) + C) \
$

je řešení

#pb()
=== Lineární diferenciální rovnice 1. řádu
rovnice typu:
$
  y' + alpha(x) y & = beta(x) \
$

$A$ PF k $alpha$, přenásobím $e^A(x)$

tedy
$
  y' e^A(x) + alpha(x) y e^A(x) & = beta(x) e^A(x) \
                                & "kde" \
                     (y e^A(x)) & = y' e^A(x) + alpha(x) y e^A(x) \
$
nechť $B$ je PF k $beta(x) e^A(x)$, potom

$
  y e^A(x) & =B(x) + C \
         y & =B(x) e^(-A(x)) + C e^(-A(x)) \
$

==== Slovní úlohy vole

Mějme nádobu s $V_0$ *čisté* vody. Lijeme do ní *blíže neidentifikovanou špinavou žlutou kapalinu* rychlostí $R "l" inv("s")$. V nádobě je díra, kterou obsah vytéká rychlostí $S "l" inv(s)$. *Blíže neidentifikovaná špinavá žlutá kapalina* se *okamžitě* smísí s čistou vodou.

Chcheme spočítat časovou závislost koncentrace *blíže neidentifikované špinavé žluté kapaliny*.

Uvažujme následující diskrétní úlohu, kde za $Delta t$ trošičku upustíme piss bucket a pak trošičku přicmrndmene chcanek.

Upustíme $Delta t dp S$ piss bucketu

Přicmrndneme $Delta t dp R$ chcanek

$K(t)$ = koncentrace chcanek v čase $t$
$V(t)$ = objem v čase $t$
$W(t)$ = množství chcanek v čase $t$


tedy $K(t) = W(t)/V(t)$

$
                     W(t + Delta t) & = W(t) - Delta t dp S dp K(t) + Delta t dp R \
                     W(t + Delta t) & = W(t) + Delta t (- S W(t)/V(t) + R) \
  (W(t + Delta t) - W(t))/(Delta t) & = R - S W(t)/V(t) \
                              W'(t) & = R - S W(t)/V(t) \
                                    \
                               V(t) & = V_0 + (R-S)t \
                                    \
                              W'(t) & = R - S W(t)/(V_0 + (R-S)t) \
$

#pb()
kámo nechť asi $R = 3, S = 2$

tedy

$
                     W'(t) & = 3 - 2 W(t)/(V_0 + t) \
  W'(t) + 2 W(t)/(V_0 + t) & = 3 \
$

a
$
  alpha(t) & = 2/(V_0 + t) \
   beta(t) & = 3 \
$

$
  A(t) & = 2 log(V_0 + t)                        & = log((V_0 + t)^2) \
  B(t) & eqc integral beta(t) e^(A(t)) dif t \
       & = integral 3 e^(log((V_0 + t)^2)) dif t \
       & = 3 integral (V_0 + t)^2 dif t \
       & eqc (V_0 + t)^3 \
$

dosadíme

$
  W(t) & = B(t) e^(-A(t)) + C e^(-A(t)) \
       & = V_0 + t + C/((V_0 + t)^2)
$

z počátečních podmínek určíme konstantu

$
  W(0) & = 0 -> 0 = V_0 + 0 + C/V_0^2 \
     C & = - V_0^3 \
$

máme tedy:
$
  W(t) & = V_0 + t - V_0^3/((V_0 + t)^2)
$

tedy výsledek asi:
$
  K(t) = W(t)/(V_0 + t) = 1 - V_0^3/((V_0 + t)^3)
$

#pb()
=== Metoda variace konstant ve dvou dimenzích
Řešíme rovnice typu:

nehomogenní:
$
  y'' + p(x)y' + q(x)y & = f(x) \
$

==== Řešení
vyřešíme následující homogenní rovnici
$
  y'' + p(x)y' + q(x)y & = 0 \
$

jestliže ji vyřešíme, tedy najdeme $y_1, y_2$ dvě *nezávislá* řešení, pak jsme schopní získat nehomogenní řešení

pomocí těchto dvou řešení nalezneme řešení nehomogenní rovnice ve tvaru:

něco jako lineární kombinace řešení...
$
  y & = C(x) y_1 + D(x) y_2 \
$

tedy hledáme dvě neznámé funkce $C(x), D(x)$

$
  y & = C y_1 + D y_2 \
$

$
  y' & = C' y_1 + C y_1 ' + D' y_2 + D y_2 ' \
$

máme dodatečný předpoklad $C' y_1, D' y_2 = 0$, tedy

$
  y' & = C y_1 ' + D y_2 ' \
$

a pak
$
  y'' & = C' y_1 ' + C y_1 '' + D' y_2 ' + D y_2 '' \
$

dosadíme do nehomogenní rovnice

$
  f & = C' y_1 ' + C y_1 '' + D' y_2 ' + D y_2 '' + p (C y_1 ' + D y_2 ') + q (C y_1 + D y_2) \
  f & = C' y_1 ' + D' y_2 ' + C(y_1 '' + p y_1 ' + q y_1) + D(y_2 '' + p y_2 ' + q y_1) \
$

kde
$
  C(y_1 '' + p y_1 ' + q y_1) & = 0 \
  D(y_2 '' + p y_2 ' + q y_1) & =0 \
$
jsou řešení homogenní rovnice!

tedy:

$
  f & = C' y_1 ' + D' y_2 ' \
$

dostávám tedy dvě rovnice
$
      C' y_1 + D' y_2 & = 0 \
  C' y_1 ' + D' y_2 ' & = f \
$

je soustava dvou lineárních rovnic!

#pb()

např.

$
  y '' + y & = f \
$
víme, že

$
  y_1 = cos x; sq y_2 = sin x\
  y_1 ' = -sin x; sq y_2 ' = cos x\
$

tedy $C,D$ řeší rovnice

$
   C' cos x + D' sin x & = 0 \
  -C' sin x + D' cos x & = f(x) \
$

$
  C' cos^2 x + D' sin x cos x & = 0 \
  C' sin^2 x - D' cos x sin x & = f(x) \
$

$
  C' cos^2 x + D' sin x cos x + C' sin^2 x - D' cos x sin x & = - sin x f(x) \
                                    C' cos^2 x + C' sin^2 x & = - sin x f(x) \
                                                         C' & = - sin x f(x) \
                                                          C & = - integral sin x f(x) \
$

podobně pro $D$

#pb()
== Elementární funkce
=== Věta o jednoznačnosti exponenciály
#theorem(title: "O jednoznačnosti exponenciály")[
  Existuje funkce $exp: R->R$, že platí:
  + E1
    $
      exp(x+y) = exp(x) exp(y)
    $
  + E2
    $
      lim_(x->0) (exp(x) - 1)/x = 1
    $

  Nebo se také dá říct $f(x) = exp(x)$ a
  + $f(x)' = f(x)$
  + $f(0) = 1$

  *Důsledky axiomů*

  *1.* E3

  Z (E1) a (E2) snadno plyne
  $
    exp 0 & = 1 \
    exp 0 & = exp(0 + 0) = exp 0 exp 0 = exp^2 0
  $

  tedy pro
  $
    exp 0 & = exp^2 0 \
  $
  je buďto
  $
    exp 0 & = 0 \
    exp 0 & = 1 \
  $

  pokud $exp 0 = 0$, potom
  $
    exp(x) & = exp(x+0) = exp(x)exp(0) = 0 space crossmark
  $

  *2.* E4

  jestliže $exp(x) != 0; x in RR$, pak

  $
    exp(x) & = 0 \
           & => forall y in RR: exp x = exp(y - x + x) \
           & = exp(y-x) - exp(x) \
           & = 0 space crossmark
  $

  *3.* E5

  $exp' = exp$
]

#pb()

#proof(title: "Trikem")[
  Mějme dvě funkce $exp_1$ a $exp_2$ splňující axiomy E1 a E2

  Vezmeme

  $
    ((exp_1 (x))/(exp_2 (x)))' & = (exp_1 ' exp_2 - exp_1 exp_2 ')/(exp^2_2) \
                               & = (exp_1 exp_2 - exp_1 exp_2)/(exp^2_2) \
                               & = 0 \
  $

  tedy existuje konstanta $c in RR$ že $display(exp_1/exp_2 = c)$

  takže $exp_1 = c exp_2$

  pro $x = 0$ ale platí, že $exp_1 = exp_2 = 1$, tedy $c = 1$

  z toho plyne

  $exp_1 = exp_2$

  takže definice je jednoznačná
]

#pb()
=== Věta o jednoznačnosti $sin$ a $cos$
#theorem(title: [o jednoznačnosti $sin$ a $cos$])[
  Existuje nejvýše jedna dvojice fukcí $sin, cos: R->R$ splňující $forall x,y in RR$:
  + G1
    $
      sin 0 & = 0 \
      cos 0 & = 1 \
    $
  + G2
    $
      sin^2 x + cos^2 x & = 1 \
    $
  + G3
    $
      sin(x + y) & = sin(x) cos(y) + cos(x) sin(y) \
      cos(x + y) & = cos(x) cos(y) - sin(x) sin(y) \
    $
  + G4
    $
      lim_(x->0) sin(x)/x & = 1 \
    $
]

#corollary(title: [Jak nalézt $pi$???])[
  Definujeme $pi = 2 inf {x >= 0: cos x = 0}$

  Pak $cos pi/2 = 0$ a bez důkazu 😭 $sin pi/2 = 1$

  Potom navíc
  $
    sin(x + pi/2) & = sin x cos(pi/2) + cos(x) sin(pi/2) = 0 + cos x = cos x \
    cos(x + pi/2) & = cos(x) cos(pi/2) - sin(x) sin(pi/2) = 0 - sin(x) = - sin(x) \
      sin(x + pi) & = sin(x + pi/2 + pi/2) = cos(x + pi/2) = - sin(x) \
     sin(x + 2pi) & = sin(x + pi + pi) = -sin(x + pi) = -(-sin(x)) = sin x \
  $

  z toho $2pi$ periodicita $sin x$ a $cos x$
]

#pb()
== Limity - *✨PLNÁ VERZE✨*
#definition(title: [Rozšířená reálná osa a okolí $pm infinity$])[
  Množinu $avg(RR) = RR union {-infinity, +infinity}$ nazveme *rozšířenou reálnou osou*.

  #cetz.canvas({
    import cetz.draw: *

    let l-end = (-4.2, 0)
    let r-end = (4.2, 0)

    // the real line itself
    line((-3, 0), (3, 0), stroke: 1.2pt)

    // tick marks
    for x in (-2, -1, 0, 1, 2) {
      line((x, -0.12), (x, 0.12), stroke: 0.6pt)
    }

    // dashed extensions towards the two infinities
    line((-3, 0), l-end, mark: (end: ">"), stroke: (dash: "dashed"))
    line((3, 0), r-end, mark: (end: ">"), stroke: (dash: "dashed"))

    // the two added points
    circle(l-end, radius: 0.09, fill: black, stroke: none)
    circle(r-end, radius: 0.09, fill: black, stroke: none)

    // labels
    content((rel: (0, -0.3), to: l-end), [$-infinity$], anchor: "north")
    content((rel: (0, -0.3), to: r-end), [$+infinity$], anchor: "north")
    content((0, -0.45), [$avg(RR)$], anchor: "north")
  })

  Chceme rozšířit relace $<$ a operace $+, dp$ v $RR$ na $avg(RR)$

  Rozšíříme následovně(platí komutativita pro $+$ a $dp$ a tranzitivita pro $<$):
  + $forall x in RR: - infinity < x < +infinity$
  + $+infinity + (+infinity) = + infinity$
  + $-infinity + (-infinity) = - infinity$
  + $+ infinity dp (+infinity) = + infinity$
  + $+ infinity dp (-infinity) = - infinity$
  + $(- infinity) dp (-infinity) = + infinity$
  + $forall x in RR: +infinity + x = +infinity$
  + $forall x in RR: -infinity + x = -infinity$
  + $forall x in RR^+ : x dp (+infinity) = +infinity$
  + $forall x in RR^+ : x dp (-infinity) = -infinity$
  + $forall x in RR^- : x dp (+infinity) = -infinity$
  + $forall x in RR^- : x dp (-infinity) = +infinity$
  + $0 dp (pm infinity) = 0$
  + $display(x/(pm infinity)) = 0$

  Výrazy typu:
  + $(-infinity) + (+infinity)$
  + $(-infinity) dp (+infinity)$
  nejsou dobře definovány.

  Stejně tak nemáme k těmto objektům inverzní prvky pro operace $+$ a $dp$

  Dále definujeme okolí a prstencové okolí objektů $pm infinity$ pro $epsilon > 0$
  + $U(+infinity, epsilon) = (1/epsilon, +infinity) = P(+infinity, epsilon)$
  + $U(-infinity, epsilon) = (-infinity, -1/epsilon) = P(-infinity, epsilon)$
  tyto intervaly jsou otevřené, jelikož pracujeme výhradně s reálnými funkcemi.
]

#pb()
#definition(title: [Limita funkce - *✨PLNÁ VERZE✨*])[
  Nechť $f$ je reálná funkce, $a,L in avg(R)$.

  Říkáme, že $f$ má v bodě $a$ limitu $L$(značíme zase $display(lim_(x->a)f(x) = L)$), jestliže platí:

  $
    forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in U(L, epsilon)
  $

  Tato definice je identická jako předchozí definice. Tato definice bude stejná i pro metrické prostory atd.

  Pokud navíc $a in RR$, potom říkám že $f$ má v bodě $a$ limitu $L$ zleva, resp. zprava, pokud platí:

  $
    forall epsilon > 0 sq exists delta > 0 sq forall x in (a-delta, a): f(x) in U(L, epsilon)
  $
  resp.
  $
    forall epsilon > 0 sq exists delta > 0 sq forall x in (a, a+delta): f(x) in U(L, epsilon)
  $

  Opět používáme značení $display(lim_(x->a pm) f(x) = L)$.
]

=== Poznámky a příklady
==== Neurčité výrazy
Výrazy typu
+ $0 dp (pm infinity)$
+ $+infinity + (-infinity)$
zůstavají nedefinované(tzv. *neurčité výrazy*).
==== Alternativní formulace
$
  lim_(x->a) f(x) = +infinity <=> forall C in RR sq exists delta > 0 sq forall x in P(a, delta): f(x) > C
$
a
$
  lim_(x->a) f(x) = -infinity <=> forall C in RR sq exists delta > 0 sq forall x in P(a, delta): f(x) < C
$

Opět můžu přidat multiplikativní konstantu.

$
  lim_(x->a) = L <=> exists K > 0 sq forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in U(L, K dp epsilon)\
$

#pb()
==== Např.
$
  A > 0; sq lim_(x->+infinity) A x + B & = +infinity \
$

pro $epsilon > 0$
$
  A x + B & > C \
        x & > (C-B)/A \
$

stačí zvolit $delta$ aby $display(1/delta > (C-B)/A)$

==== Např.
$
  lim_(x->+infinity) e^x
$

Odhadneme zespoda:

#cetz.canvas({
  import cetz.draw: *

  line((-2.6, 0), (2.4, 0), mark: (end: ">"))
  line((0, -1.5), (0, 5.9), mark: (end: ">"))
  content((2.4, 0), [$x$], anchor: "north-west", padding: 0.12)
  content((0, 5.9), [$y$], anchor: "south-east", padding: 0.12)

  line((1, -0.08), (1, 0.08))
  content((1, -0.12), [$1$], anchor: "north", padding: 0.08)
  line((-0.08, 1), (0.08, 1))
  content((-0.12, 1), [$1$], anchor: "east", padding: 0.08)

  let pts = range(0, 42).map(i => {
    let x = -2.4 + 4.1 * i / 41
    (x, calc.exp(x))
  })
  line(..pts, stroke: blue.darken(20%))

  line((-2.4, -1.4), (1.7, 2.7), stroke: red.darken(20%))

  circle((0, 1), radius: 0.05, fill: black)

  content((1.15, 3.9), [$e^x$], anchor: "south", padding: 0.1)
  content((1.15, 1.75), [$x+1$], anchor: "north", padding: 0.1)
})

$
  forall x in RR: e^x >= x+1
$

víme, že $lim_(x->+infinity) x + 1 = +infinity$, a jelikož je $e^x$ touto funkcí zespoda omezena, je $lim_(x->+infinity) e^x = +infinity$

==== Např.
$
  lim_(x->+infinity) e^x/x^7 & = +infinity \
  lim_(x->+infinity) x^7/e^x & = 0 \
$

zatím neumíme spočítat, nemáme aparát(l'Hopital)

#pb()
==== Jednoznačnost limity a limita složené funkce fungují beze změny

např.

$
  lim_(x->a) e^f(x) =^? e^(lim_(x->a) f(x))
$

Vždy můžeme použít podmínku $P$, jelikož $exp$ nikdy nenabývá hodnoty $pm infinity$

==== Výpočet nevlastních limit
chceme počítat limitu typu:

$
  lim_(x->0pm) 1/x = pm infinity
$

Používáme následující značení

$
  lim_(x->a) f(x) &= L^+ <&=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in U^+(L, epsilon)\
  lim_(x->a) f(x) &= L^+ <&=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in chevron L, L+epsilon)\
  \
  lim_(x->a) f(x) &= L^- <&=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in U^-(L, epsilon)\
  lim_(x->a) f(x) &= L^- <&=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in (L+epsilon, L chevron.r\
$

tedy

$
  lim_(x->0pm) x = 0^pm\
$

a
$
  lim_(x->0pm) 1/x = pm infinity\
$

==== Platí
$
  lim_(x->pm infinity) f(x) & = L <           & => lim_(x->pm 0) f(1/x) & = L \
            lim_(x->a) f(x) & = pm infinity < &    => lim_(x->a) 1/f(x) & = 0^pm \
$

==== Všimněme si
#claim[
  $
    x in P(+infinity, epsilon) <=> x > 1/epsilon <=> 0 < 1/x < epsilon <=> 1/x in (0,epsilon)
  $
]

#proof[
  $
    lim_(x->a) f(x) = + infinity &<=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): f(x) in U(+infinity, epsilon)\
    &<=> forall epsilon > 0 sq exists delta > 0 sq forall x in P(a, delta): 1/f(x) in (0, epsilon)\
    &<=> lim_(x->a) 1/f(x) = 0^+\
  $
]

#pb()
== Věta o aritmetice limit - *✨PLNÁ VERZE✨*
Nechť $f,g$ jsou reálné funkce, $a in avg(RR)$ a nechť existují limity:

$
  L = lim_(x->a) f(x); sq K = lim_(x->a) g(x); sq (K,L in avg(RR))
$

potom
$
   lim_(x->a) (f(x) + g(x)) & = L + K = lim_(x->a) f(x) + lim_(x->a) g(x) \
  lim_(x->a) (f(x) dp g(x)) & = L dp K = lim_(x->a) f(x) dp lim_(x->a) g(x) \
     lim_(x->a) (f(x)/g(x)) & = L/K = (lim_(x->a) f(x))/(lim_(x->a) g(x)) \
$

za předpokladu, že výrazy na pravé straně *mají smysl* (v $avg(RR)$).

== Věta o jednom strážníkovi 😭
Pokud $lim_(x->a) f(x) = +infinity$ a existuje $xi > 0$ tak, že $g(x) >= f(x)$ na $P(a, xi)$, potom

$
  lim_(x->a) g(x) = +infinity
$

#claim(title: "Cokoliv plus nekonečno = nekonečno")[
  $f >= C$ na $P(a, xi)$, $lim_(x->a) g(x) = +infinity$, potom

  $
    lim_(x->a) (f(x) + g(x)) = + infinity
  $
]

#proof[
  chceme dokázat, že pro libovolné $K in RR$ platí: $f(x) + g(x) > K sq forall x in P(a, delta)$

  jelikož $lim_(x->a) g(x) = + infinity$, pak $exists delta_1 : g(x) > K - C sq forall x in P(a, delta_1)$

  pak stačí zvolit $delta = min(delta_1, xi)$, pak pro $delta$ platí:
  - $f >= C$ na $P(a, delta)$
  - $g >= K - C$ na $P(a, delta)$

  sečteme nerovnosti, tedy:

  $f + g >= K$ na $P(a, delta)$

  a tedy

  $lim_(x->a) f(x) + g(x) &= +infinity$
]

#pb()
== l'Hopitalovo pravidlo
#theorem(title: "l'Hopitalovo pravidlo")[
  Nechť $f,g$ jsou reálné funkce a existuje $display(lim_(x->a) (f'(x))/(g'(x)) = L)$, potom, pokud platí:
  + $display(lim_(x->a) f(x) = 0 = lim_(x->a) g(x))$
  + $display(lim_(x->a) abs(g(x)) = + infinity)$

  existuje i limita(i jednostranné limity analogicky)

  $
    lim_(x->a) f(x)/g(x) = L
  $
]

#proof[později]

=== Použití l'Hopitalova pravidla
$
    lim_(x->0) arctan(x)/x & = lim_(x->0) = (1/(1+x^2))/1 = 1 \
  lim_(x->0) (1-cos x)/x^2 & = lim_(x->0) (sin x)/(2x) = lim_(x->0) (cos x)/(2) = 1/2 \
$

=== Růstové škály - motivace
porovnáváme rychlost toho jak jdou dané funkce do nuly nebo do nekonečna...

např.
$
  lim_(x->+infinity) e^x/x = lim_(x->+infinity) e^x/1 = +infinity
$

obecně - použiji n-krát l'Hopitala
$
  n in NN; sq lim_(x->+infinity) a^x/x^n = +infinity
$

nebo také
$
  lim_(x->+infinity) x/ln(x) = lim_(x->+infinity) 1/(1/x) = lim_(x->+infinity) x = +infinity
$

nebo také
$
  lim_(x->0_+) x ln(x) & = lim_(x->0_+) ln(x)/(1/x) = lim_(x->0_+) (1/x)/(-1/x^2) = lim_(x_+) -x = 0
$

nebo také

$
  lim_(x->+infinity) (x^3 + ln x + 2^x)/(3x^7 + 3^x + 4) = lim_(x->+infinity) (x^3/3^x + (ln x)/3^x + 2^x/3^x)/((3x^7)/3^x + 3^x/3^x + 4/3^x) = (0+0+0)/(0+1+0) = 0
$

#pb()
== Asymptotické porovnávání - formalizace růstových škál
#definition(title: [Symboly $~, cal(o), cal(O)$])[

  Nechť $f,g$ jsou reálné funkce definované na $P(a, delta)$, potom zavádíme následující relaci:
  + *asymptotická ekvivalence* $f(x) ~ g(x)$ <=> $f$ je asymptoticky ekvivalentní s $g$ pro $x -> a$, nebo také $f(x) ~ g(x); x -> a$
  $
    f(x) ~ g(x) equiv lim_(x->a) f(x)/g(x) = 1\
  $
  + pokud $g>0$ na $P(a, delta)$, potom definujeme relace $cal(o)$ a $cal(O)$
  $
    f(x) & = cal(o)(g(x)); x->a equiv lim_(x->a) f(x)/g(x) = 0 \
    f(x) & = cal(O)(g(x)); x->a equiv exists xi,c>0: abs(f(x)) <= c g(x) forall x in P(a, xi)
  $

  např.

  $
                  (sin x)/x -> 1 & <=> sin x ~ x \
    (sin x - x )/(-1/6 x^3) -> 1 & <=> sin x - x ~ - 1/6 x^3 \
  $

  nebo

  $
    lim_(x->infinity) (x^n)/(e^x) = 0 <=> x^n = cal(o)(e^x)
  $
]

== Poznnámky a příklady a příklady
===
$
  f(x) & = cal(o)(g(x)); x->a \
       & => lim_(x->a) f(x)/g(x) = 0 \
       & => exists C in RR: abs(f(x)/g(x)) <= C; sq x in P(a, xi) \
       & => abs(f(x)) <= C g(x); sq x in P(a, xi) \
       & => f(x) = cal(O) (g(x)); x->a
$

===
$
  f_1 (x) & = cal(O) (g_1(x)); x->a \
  f_2 (x) & = cal(O) (g_2(x)); x->a \
$
potom
$
  f_1 f_2 & =cal(O)(g_1 g_2); x->a \
$

#pb()
=== $~$ je relace ekvivalence
očekáváme 3 vlastnostni pro ekvivalenci
+ $f ~ f$
+ $f ~ g <=> g ~ f$
+ $(f ~ g) and (g ~ h) => f ~ h$

== Nedodělávky k limitám
=== Derivace(vlastní vs $infinity$)
Máme nevlastní limitu, můžeme mít tedy i nevlastní derivaci

např.
$
     f(x) & = sgn(x) \
          \
  sgn'(0) & = lim_(x->0) (sgn(x) - sgn(0))/x \
          & = lim_(x->0) sgn(x)/x = lim_(x->0) 1/abs(x) = +infinity
$

nekonečná derivace nemusí mít význam tečny (funkce nemusí být spojitá)

=== l'Hopital
#claim[
  je-li $f$ spojitá zprava v $a$ a existuje-li limita $lim_(x->a_+) f(x) = L$, pak $f'_+(a) = L$
]

#proof[
  $
    f'_+(a) = lim_(x->a_+) (f(x) - f(a))/(x-a) = 0/0 space checkmark = lim_(x->a_+) (f'(x))/1 = L
  $
]

#pb()
== Číselné posloupnosti (pro chvíli oddechu 😇😇😇)
Posloupnosti jsou víceméně jenom diskrétní funkce...

$
  f: NN->RR
$

#cetz.canvas({
  import cetz.draw: *

  let vals = (1, 2.5, 1.6667, 2.25, 1.8, 2.1667, 1.8571, 2.125)

  line((0, 0), (9.6, 0), mark: (end: ">"))
  line((0, 0), (0, 3.3), mark: (end: ">"))

  line((0, 2), (9.3, 2), stroke: (paint: gray, dash: "dashed"))

  for (i, v) in vals.enumerate() {
    let n = i + 1
    circle((n, v), radius: 0.09, fill: black, stroke: none)
    content((n, 0), [#n], anchor: "north", padding: 0.12)
  }

  content((0, 0), [$0$], anchor: "north-east", padding: 0.08)
  content((9.6, 0), [$n$], anchor: "west", padding: 0.1)
  content((0, 3.3), [$a_n$], anchor: "south", padding: 0.1)
  content((9.3, 2), [$L$], anchor: "west", padding: 0.1)
})

Většina vět a tvrzení nám projde i tady jestliže si posloupnost nahradíme následující funkcí

#cetz.canvas({
  import cetz.draw: *

  let vals = (1, 2.5, 1.6667, 2.25, 1.8, 2.1667, 1.8571, 2.125)

  line((0, 0), (9.6, 0), mark: (end: ">"))
  line((0, 0), (0, 3.3), mark: (end: ">"))

  line((0, 2), (9.3, 2), stroke: (paint: gray, dash: "dashed"))

  for (i, v) in vals.enumerate() {
    let n = i + 1
    circle((n, v), radius: 0.09, fill: black, stroke: none)
    line((n, v), (n + 1 - 0.09, v))
    circle((n + 1, v), radius: 0.09, stroke: (paint: black))
    content((n, 0), [#n], anchor: "north", padding: 0.12)
  }

  content((0, 0), [$0$], anchor: "north-east", padding: 0.08)
  content((9.6, 0), [$n$], anchor: "west", padding: 0.1)
  content((0, 3.3), [$a_n$], anchor: "south", padding: 0.1)
  content((9.3, 2), [$L$], anchor: "west", padding: 0.1)
})

=== Definice posloupnosti
#definition(title: "Číselná posloupnost")[
  Posloupností nazveme funkci $a : NN -> RR ("nebo "CC)$.

  Místo $a(n)$ používáme zpravidla značení $a_n$\ a samotnou posloupnost značíme ${a-n}_(n=1)^infinity$ nebo jen ${a_n}$

  Prozatím budeme pracovat jen s reálnými posloupnostmi.
]

=== Limita posloupnosti
#definition(title: "Limita posloupnosti")[
  Nechť ${a_n}_(n=1)^infinity$ je posloupnost reálných čísel a $L in avg(RR)$.

  Pak říkáme, že posloupnost ${a_n}$ má limitu $L$ (značíme $display(lim_(n->infinity) a_n = L)$), jestliže platí:

  $
    forall epsilon > 0 exists N in NN: forall n in NN:(n>=N) => a_n in U(L,epsilon)
  $
]

#pb()
=== Poznámky a příklady
==== Zápis posloupností
(1.)

$
  {1/n^4}_(n=1)^infinity -> (1, 1/2^4, 1/3^3, dots)
$
problém - posloupnost
$
  {1/((n-3) log(n))}_(n=1)^infinity
$
není definována ve dvou bodech 1 a 3 - *IGNORUJEME TO* 🚨🚨🚨


(jelikož limita nezávisí na libovolném konečném počtu prvků posloupnosti)

můžeme tedy klidně předefinovat na:
$
  {1/((n-3) log(n))}_(n=4)^infinity
$

==== Výpočet limity posloupnosti
Počítáme podobně jako limity funkcí v nekonečnu. Platí (s takřka identickými důkazy):
+ Jednoznačnost limity
+ Aritmetika limit
+ Jeden strážník 👮
+ Dva strážníci 👮👮
+ Tři strážníci 👮👮👮
+ Čtyři strážníci 👮👮👮👮
+ Pět strážníků 👮👮👮👮👮
...

podobně i *růstová škála*

#important(caption: "Růstová škála posloupností")[$
  log n, n^k, a^n, n!, n^n
$]


==== Konvergence
#definition(title: "Konvergence posloupnosti")[
  Říkáme, že ${a_n}$ *konverguje*, jestliže $display(lim_(n->infinity) a_n = L in RR)$

  V opačném případě říkáme, že ${a_n}$ *diverguje*.
]

#pb()
#proof(title: "Růstová škála posloupností")[
  $
    lim_(x->infinity) ln(n)/n^k = 0
  $

  $
    lim_(x->infinity) n^k/a^n = 0
  $

  $
    lim_(x->infinity) a^n/(a!) = 0
  $

  $
    lim_(x->infinity) (a!)/n^n = 0
  $

  a zajímavé limity

  $
    lim_(x->infinity) root(n, c) = 1
  $

  $
    lim_(x->infinity) root(n, n) = 1
  $

  $
    lim_(x->infinity) root(n, n!) = infinity
  $

  $
    lim_(x->infinity) root(n, n!)/n = 1/e
  $
]

==== Definice $e$
#definition(title: "Eulerovo číslo")[
  $
         e & := lim_(n->infinity) (1 + 1/n)^n \
    exp(x) & := lim_(n->infinity) (1 + x/n)^n \
  $
]

==== Geometrická posloupnost
#definition(title: "Geometrická posloupnost")[
  $
    {q^n}_(n=0)^infinity
  $


  $
    lim_(n->infinity) q^n & = cases(
                              0 sq & abs(q) <1,
                              1 sq & q = 1,
                              infinity sq & q > 1,
                              "neexistuje" sq & q <= -1
                            )
  $
]

#pb()
==== Monotóní a omezená posloupnost
#definition(title: "Monotóní a omezená posloupnost")[
  Posloupnost ${a_n}$ nazveme:
  + *rostoucí*, jestliže $forall n in NN: a_n < a_(n+1)$
  + *neklesající*, jestliže $forall n in NN: a_n <= a_(n+1)$
  + *klesající*, jestliže $forall n in NN: a_n > a_(n+1)$
  + *nerostoucí*, jestliže $forall n in NN: a_n >= a_(n+1)$
  + *Monotóní*, jestliže je *rostoucí*, *neklesající*, *klesající* nebo *nerostoucí*
  + *Ryze monotóní*, jestliže je *rostoucí* nebo *klesající*
  + *shora omezená*, jestliže $exists c in RR; forall n in NN: a_n <= C$
  + *zdola omezená*, jestliže $exists c in RR; forall n in NN: a_n >= C$
  + *omezená*, jestliže je *shora omezená* i *zdola omezená*
]

==== Limita monotóní posloupnosti
#theorem(title: "Limita monotóní posloupnosti")[
  Nechť ${a_n}$ je posloupnost, pak:
  + je-li ${a_n}$ monotóní, pak má limitu
  + je-li ${a_n}$ neklesající a shora omezená(nebo nerostoucí a zdola omezená), potom koverguje(má vlastní limitu)
]

#proof[
  např. búno ${a_n}$ neklesající a shora omezená

  Položme $L = sup{a_n | n in NN}$, pak $a_n <= L; n in NN$

  Volme $epsilon > 0$, potom $exists N in NN$ že $a_N > L-epsilon$

  Pro $n >= N$ platí, $a_n in span(a_N, L) subset U(L, epsilon)$
]

#pb()
==== Vybraná posloupnost
máme nějaké zobrazení $NN -> NN$, např. $n->2n; n->n^2$

tyto zobrazení mohu skládat s posloupností

např.

$
     a_n & = n^2 \
  a_(2n) & = (2n)^2 \
$
#definition(title: "Vybraná posloupnost")[
  Říkáme, že posloupnost ${b_n}$ je vybranou posloupností posloupnosti ${a_n}$, jestliže existuje rostoucí posloupnost ${n_k}_(k=1)^infinity subset.eq NN$, že platí:
  $
    b_k & = a_n_k
  $

]

==== Na procvičení: ✨✨✨

Nechť ${b_k}$ je podposloupnost ${a_n}$ a $lim_(n->infinity) a_n = L$, potom i $lim_(n->infinity) b_k = L$

např. $a_n = (-1)^n$, pak
$
  lim_(n->infinity) a_(2n) = 1 != -1 = lim_(n->infinity) a_(2n + 1)\
$

tedy $lim_(n->infinity) a_n$ neexistuje

#pb()
==== Bolzáno–Weierstrassova věta
#theorem(title: "Bolzáno–Weierstrassova věta")[
  Z každé omezené posloupnosti lze vybrat konvergentní podposloupnost.
]

#proof(title: "Půlením intervalu...")[
  Posloupnost je omezená, leží tedy v intervalu $span(alpha, beta)$

  #cetz.canvas({
    import cetz.draw: *
    let a = (0, 0)
    let b = (8, 0)
    line(a, b, mark: (start: "|", end: "|"), stroke: black)
    content((0, 0), [$alpha$], anchor: "north", padding: 0.2)
    content((8, 0), [$beta$], anchor: "north", padding: 0.2)
    content((4, -0.5), [nekonečně mnoho prvků ${a_n}$])
  })

  rozpůlím

  #cetz.canvas({
    import cetz.draw: *
    let a = (0, 0)
    let b = (8, 0)
    let m = (4, 0)
    line(a, b, mark: (start: "|", end: "|"), stroke: black)
    line(a, m, stroke: blue.darken(30%), stroke-width: 2.5pt)
    line(m, b, stroke: gray, stroke-width: 2.5pt)
    line((4, -0.15), (4, 0.15), stroke: black)
    content((0, 0), [$alpha$], anchor: "north", padding: 0.2)
    content((8, 0), [$beta$], anchor: "north", padding: 0.2)
    content((4, 0), [$(alpha + beta)/2$], anchor: "north", padding: 0.25)
  })


  #cetz.canvas({
    import cetz.draw: *
    let a = (0, 0)
    let b = (8, 0)
    let m = (4, 0)
    let p = (2, 0)
    line(a, b, mark: (start: "|", end: "|"), stroke: black)
    line(a, m, stroke: blue.darken(30%), stroke-width: 2.5pt)
    line(m, b, stroke: gray, stroke-width: 2.5pt)
    line((4, -0.15), (4, 0.15), stroke: black)
    circle(p, radius: 0.12, fill: blue.darken(30%), stroke: blue.darken(30%))
    content((0, 0), [$alpha$], anchor: "north", padding: 0.2)
    content((8, 0), [$beta$], anchor: "north", padding: 0.2)
    content((4, 0), [$(alpha + beta)/2$], anchor: "north", padding: 0.25)
    content(p, [$a_{n_1}$], anchor: "north", padding: 0.25)
  })

  a vyberu $alpha_2 , beta_2$ jako hranice nového intervalu

  #cetz.canvas({
    import cetz.draw: *
    let a = (0, 0)
    let b = (8, 0)
    line(a, b, mark: (start: "|", end: "|"), stroke: black)
    content((0, 0), [$alpha_2$], anchor: "north", padding: 0.2)
    content((8, 0), [$beta_2$], anchor: "north", padding: 0.2)
    content((4, -0.5), [nekonečně mnoho prvků ${a_n}$])
  })

  pokračuji dál a dál v půlení

  #cetz.canvas({
    import cetz.draw: *
    // step 1
    line((0, 0), (8, 0), mark: (start: "|", end: "|"), stroke: black)
    line((4, -0.15), (4, 0.15), stroke: black)
    circle((2, 0), radius: 0.12, fill: blue.darken(30%), stroke: blue.darken(30%))
    content((0, 0), [$alpha$], anchor: "north", padding: 0.2)
    content((8, 0), [$beta$], anchor: "north", padding: 0.2)
    content((2, 0), [$a_{n_1}$], anchor: "south", padding: 0.25)
    // step 2
    line((2, -2), (6, -2), mark: (start: "|", end: "|"), stroke: black)
    line((4, -2.15), (4, -1.85), stroke: black)
    circle((3, -2), radius: 0.12, fill: blue.darken(30%), stroke: blue.darken(30%))
    content((2, -2), [$alpha_2$], anchor: "north", padding: 0.2)
    content((6, -2), [$beta_2$], anchor: "north", padding: 0.2)
    content((3, -2), [$a_{n_2}$], anchor: "south", padding: 0.25)
    // step 3
    line((3, -4), (5, -4), mark: (start: "|", end: "|"), stroke: black)
    line((4, -4.15), (4, -3.85), stroke: black)
    circle((3.5, -4), radius: 0.12, fill: blue.darken(30%), stroke: blue.darken(30%))
    content((3, -4), [$alpha_3$], anchor: "north", padding: 0.2)
    content((5, -4), [$beta_3$], anchor: "north", padding: 0.2)
    content((3.5, -4), [$a_{n_3}$], anchor: "south", padding: 0.25)
    // step 4
    line((3.5, -6), (4.5, -6), mark: (start: "|", end: "|"), stroke: black)
    line((4, -6.15), (4, -5.85), stroke: black)
    circle((3.75, -6), radius: 0.12, fill: blue.darken(30%), stroke: blue.darken(30%))
    content((3.5, -6), [$alpha_4$], anchor: "north", padding: 0.2)
    content((4.5, -6), [$beta_4$], anchor: "north", padding: 0.2)
    content((3.75, -6), [$a_{n_4}$], anchor: "south", padding: 0.25)
  })

  $
    & "víme, že" alpha_k <= alpha_n_k <= beta_k \
    & alpha_k "neklesající" alpha_k -> alpha \
    & beta_k "nerostoucí" beta_k -> beta \
    & lim_(k->infinity) (beta_k - alpha_k) = 0 ", tedy " alpha = beta \
    & "podle dvou strážníků platí" lim_(k->infinity) a_n_k = alpha = beta
  $
]

#pb()
#theorem(title: "Bolzano-Cauchyova")[
  Nechť ${a_n}$ je posloupnost, potom jsou následující podmínky ekvivalentní:
  + ${a_n}$ konverguje (má vlastní limitu)
  + *Bolzano-Cauchyova(BC) podmínka*
    - $forall epsilon > 0 space exists N in NN; forall n in NN; forall m in NN: (n>=N)and(m>=N) => abs(a_n - a_m) < epsilon$
    - posloupnosti splňující tuto podmínku jsou tzv. "Cauchyovské"

  prostě se zmenšuje rozdíl mezi $n$-tým a $n+1$ prvkem posloupnosti
]

#proof(title: "1")[
  ${a_n}$ konverguje => ${a_n}$ je Cauchyovská

  pro $epsilon > 0$ najdeme $N in NN$, že pro $n >= N$ platí:

  $abs(a_n - A) < epsilon/2$ kde $A in RR$ je limita ${a_n}$

  pro $m,n in NN$ tedy platí:
  $
    a_n - a_m & = a_n - A + A - a_m \
              & <= abs(a_n - A) + (a_m - A) \
              & < epsilon/2 + epsilon/2 = epsilon
  $
]

#proof(title: "2")[
  ${a_n}$ je Cauchyovská => ${a_n}$ konverguje

  určitě platí:

  ${a_n}$ je Cauchyovská => ${a_n}$ je omezená

  z Bolzano-Weirstrass plyne:

  ${a_n}$ je omezená => existuje podposloupnost $a_n_k$ konvergující k $A$

  dokážeme $display(lim_(n->infinity) a_n = A)$

  Volme $epsilon > 0$, dostaneme $N in NN$ z BC podmínky

  pro $n >= N$ potom platí: $abs(a_n - A) = abs(a_n - a_n_k + a_n_k - A)$

  $a_n_k$ volíme tak, aby $n_k >= N and abs(A_n_k - A) < epsilon$, a pak tedy odhadneme:

  $
    abs(a_n - A) & <= abs(a_n - a_n_k) +abs(a_n_k - A) \
                 & <= epsilon +epsilon = 2epsilon \
  $

  a tedy máme limitu...
]

#pb()
#theorem(title: "Hajného 🦌🦌🦌(Heineho)")[
  Nechť $f in F(RR, RR)$ definována na $P(a, delta); a in RR; delta > 0$. Pak jsou následující podmínky ekvivalentní:
  + $display(lim_(x->a) f(x) = L)$
  + $display(forall {a_n} subset D(f) without {a}: (lim_(n->infinity) a_n = a) => (lim_(n->infinity) f(a_n) = L))$

  jestliže limita v $a$ je $L$, pak limita přes všechny posloupnosti jdoucí do $a$ je také $L$

  často používáme pro důkaz neexistence limity
]

#proof[
  Přeskočíme.
]

Posloupnosti hotovy $space checkmark$

#pb()
== Hlubší vlastnosti funkcí
=== Extrémy
#definition(title: "Lokální extrém")[
  Nechť $f in F(RR, RR)$ definována na $U(a, delta); a in RR; delta > 0$

  Potom říkáme že $f$ má v bodě $a$
  + *lokální minimum*, jestliže $exists xi > 0; forall x in P(a, xi) : f(x) >= f(a)$
  + *lokální maximum*, jestliže $exists xi > 0; forall x in P(a, xi) : f(x) <= f(a)$

  Obdobně definujeme *ostré* verze:
  + *ostré lokální minimum*, jestliže $exists xi > 0; forall x in P(a, xi) : f(x) > f(a)$
  + *ostré lokální maximum*, jestliže $exists xi > 0; forall x in P(a, xi) : f(x) < f(a)$

  bod mající kteroukoliv tuto vlastnost nazveme *lokálním extrémem*
]

#theorem(title: "Nutná podmínka pro extrém - test 1. derivací")[
  Nechť $f in F(RR,RR)$, mající v bodě $a$ lokální extrém. Pokud existuje $f'(a)$, pak $f'(a) = 0$.

  #figure(
    cetz.canvas({
      import cetz.draw: *

      // axes
      line((-2.1, 0), (2.1, 0), mark: (end: ">"))
      line((0, -3.6), (0, 3.7), mark: (end: ">"))
      content((2.15, 0), [$x$], anchor: "west")
      content((0, 3.75), [$y$], anchor: "south")

      // x^2 curve
      let pts2 = range(61).map(i => {
        let x = -1.5 + 3 * i / 60
        (x, x * x)
      })
      line(..pts2, stroke: blue.darken(20%) + 1.5pt)

      // x^3 curve
      let pts3 = range(61).map(i => {
        let x = -1.5 + 3 * i / 60
        (x, x * x * x)
      })
      line(..pts3, stroke: red.darken(20%) + 1.5pt)

      // origin
      circle((0, 0), radius: 0.07, fill: black)
      content((0, 0), [$0$], anchor: "north-east", padding: 0.12)

      // labels
      content((1.5, 2.25), [$x^2$], anchor: "west", padding: 0.1, fill: blue.lighten(85%))
      content((1.5, 3.375), [$x^3$], anchor: "west", padding: 0.1, fill: red.lighten(85%))

      // annotation
      content((-1.5, -3.375), [$f'(0) = 0$], anchor: "north-east", padding: 0.1)
    }),
    caption: [$x^2$ a $x^3$: nulová derivace neznamená lokální extrém],
  )
]

#pb()
#proof(title: "3. semestr")[
  Nechť $a$ např. bodem minima, potom
  $
    (f(x) - f(a))/(x-a) cases(
      >= 0 \; sq & "na" (a, a + xi),
      <= 0 \; sq & "na" (a-xi, a),
    )
  $
  a tedy
  $
    lim_(x->0_+) (f(x) - f(a))/(x-a) & >= 0 \
    lim_(x->0_-) (f(x) - f(a))/(x-a) & <= 0 \
  $

  tedy $f'(a) = 0$
]

#corollary[
  Každý globální extrém je speciálně lokální.
]

#definition(title: "Globální extrémy vzhledem k množině")[
  Nechť $f in F(RR,RR)$; definována na množině $M$; $M subset.eq D_f$, potom říkáme, že $f$ má v bodě $a$:
  + *(globální) maximum* vzhledem k $M$, jestliže $forall x in MM: f(x) <= f(a)$
  + *(globální) minimum* vzhledem k $M$, jestliže $forall x in MM: f(x) >= f(a)$

  Pokud $M equiv D_f$, potom "vzhledem k $M$" vynecháváme
]

#definition(title: "Funkce spojitá na intervalu")[
  Nechť $f in F(RR,RR)$ definována na $span(a, b) subset RR$

  Říkáme, že $f$ je spojitá na $span(a, b)$, jestliže
  + $f$ je spojitá na všech bodech $(a,b)$
  + $f$ je v $a$ spojitá zprava
  + $f$ je v $b$ spojitá zleva

  Analogicky definujeme spojitost na jiných intervalech
]

#pb()
#theorem(title: "O extrémech na intervalu")[
  Nechť $f in F(RR,RR)$ spojitá na intervalu $span(a, b)$, potom $f$ nabývá vzhledem k $span(a, b)$ (globálního) maxima i minima
]

#proof[
  Dokážeme:
  + $exists inf{f(x) | x in span(a, b)} equiv inf M$
  + $exists min{f(x) | x in span(a, b)} equiv min M$

  Dokážeme že $M$ má dolní mez - nechť(sporem) nemá dolní mez, potom

  $
    forall x in NN sq exists space x_n in span(a, b): f(x_n)< -n\
  $

  Bolzano-Weierstrass - existuje konvergentní podposloupnost:
  $
    exists x_n_k -> x in span(a, b)
  $

  Potom (Heineho věta):
  $
    lim_(k->infinity) f(x_n_k) & = f(x) in RR \
      lim_(n->infinity) f(x_n) & = -infinity \
                               & "spor!"
  $

  Analogický důkaz pro existenci minima, víme, že existuje dolní mez

  označme $s = inf M$, tedy $s + 1/n$ není dolní mez

  platí:

  $
    forall n in NN sq exists space x_n in span(a, b): f(x_n) < s + 1/n\
  $

  opět vybereme konvergentní posloupnost $x_n_k -> x in span(a, b)$

  Potom zase (Heine):

  $
    lim_(k->infinity) f(x_n_k) & = f(x) \
      lim_(n->infinity) f(x_n) & = s \
  $

  tedy
  $
    f(x) & = s \
  $

  a tedy pro $x$ nabývá $f$ hodnoty $s$, která je zároveň dolní mezí, je tedy minimem
]

#pb()
=== Základní strategie hledání *globálních* extrémů
- Dokážu existenci extrémů
- Vyloučíme většinu bodů
- Zbytek nějak pořeším 😮‍💨

např.

$
   f(x) & = x^3 - x ; sq x in span(-1, 2) \
  f'(x) & = 3x^2 -1 \
        & "nutná podmínka" \
  f'(x) & = 0; sq x = pm 1/sqrt(3) \
$

z $span(-1, 2)$ vyloučíme vše kromě $pm 1/sqrt(3), -1, 2$

existuje jen jedeno globální maximum a minimum spočítám si a porovnám 🙏🙏🙏

$
          f(-1) & = 0 \
  f(-1/sqrt(3)) & = -1/(3 sqrt(3)) + 1/sqrt(3) \
   f(1/sqrt(3)) & = -1/(3 sqrt(3)) - 1/sqrt(3) \
           f(2) & = 6 \
$

- globální maximum vzhledem k $span(-1, 2)$ je v $x = 6$
- globální minimum vzhledem k $span(-1, 2)$ je v $x = 1/sqrt(3)$

#pb()
=== Střední hodnota?
#theorem(title: "Rolle")[
  Nechť $f in F(RR,RR)$ je spojitá na $span(a, b)$ a existuje $f'$ na $(a,b)$.

  Potom jestliže $f(a) = f(b)$, pak $exists xi in (a,b): f'(xi) = 0$

  #cetz.canvas({
    import cetz.draw: *
    let A = (0, 0)
    let B = (6, 0)
    let XI = (3, 1.975)
    line((-0.6, 0), (6.6, 0), stroke: gray)
    bezier(A, B, (1.5, 2.6), (4.5, 2.6), stroke: blue.darken(30%), thickness: 1.5pt)
    line((1.8, 2), (4.2, 2), stroke: red.darken(20%), dash: "dashed")
    circle(A, radius: 0.09, fill: black, stroke: black)
    circle(B, radius: 0.09, fill: black, stroke: black)
    circle(XI, radius: 0.09, fill: red.darken(20%), stroke: red.darken(20%))
    content((0, 0), [$a$], anchor: "north", padding: 0.12)
    content((6, 0), [$b$], anchor: "north", padding: 0.12)
    content(XI, [$xi$], anchor: "south", padding: 0.12)
    content((4.2, 1.875), [$f'(xi) = 0$], anchor: "west", padding: 0.1)
    content((0, 0), [$f(a)$], anchor: "south-east", padding: 0.15)
    content((6, 0), [$f(b)$], anchor: "south-west", padding: 0.15)
  })
]

#proof[
  Pokud je $f(x)$ konstantní, potom volíme $xi &= (b-a)/2$

  Pokud $f(x)$ není konstantní, pak búno na $(a,b)$ nabývá $s = sup{f(x) | x in span(a, b)} > f(a)$

  protože je $f(x)$ spojitá, pak existuje $xi in (a,b)$, že $f(xi) = max{f(x): x in span(a, b)}$

  A podle nutné podmínky $f'(xi) = 0$
]

#theorem(title: "Lagrangeova")[
  Nechť $f in F(RR,RR)$ je spojitá na $span(a, b); a<b$ a $f'$ existuje na $(a,b)$.

  Pak existuje $xi in (a,b)$, že

  $
    f'(xi) = (f(b) - f(a))/(b-a)
  $

  #cetz.canvas({
    import cetz.draw: *

    let a = 0.0
    let b = 6.0
    let m = (1.6 - 0.8) / (b - a)
    let f(x) = 0.8 + m * x - 0.5 * calc.sin(calc.pi / 2 * x)

    let A = (a, f(a))
    let B = (b, f(b))
    let xi = 3.0
    let P = (xi, f(xi))

    // Tangent endpoints at xi with exact slope m
    let dx = 1.4
    let t1 = (xi - dx, f(xi) - dx * m)
    let t2 = (xi + dx, f(xi) + dx * m)

    // Sampled squiggly curve
    let pts = range(0, 121).map(i => {
      let x = a + (b - a) * i / 120
      (x, f(x))
    })

    // Axes
    line((-0.4, 0), (6.6, 0), mark: (end: ">"))

    // Vertical projections to x-axis
    let proj = (paint: gray.lighten(30%), dash: "dotted")
    line((a, 0), A, stroke: proj)
    line((b, 0), B, stroke: proj)
    line((xi, 0), P, stroke: proj)

    // Secant, curve, and tangent
    line(A, B, stroke: (paint: gray, dash: "dashed"))
    line(..pts, stroke: blue.darken(20%) + 1.2pt)
    line(t1, t2, stroke: red.darken(20%) + 1.1pt)

    // Points
    circle(A, radius: 0.08, fill: black, stroke: black)
    circle(B, radius: 0.08, fill: black, stroke: black)
    circle(P, radius: 0.08, fill: red.darken(20%), stroke: red.darken(20%))

    // Labels
    content((a, 0), [$a$], anchor: "north", padding: 0.12)
    content((b, 0), [$b$], anchor: "north", padding: 0.12)
    content((xi, 0), [$xi$], anchor: "north", padding: 0.12)
    content(A, [$f(a)$], anchor: "east", padding: 0.14)
    content(B, [$f(b)$], anchor: "west", padding: 0.14)
    content((A, 50%, B), [$(f(b) - f(a)) / (b - a)$], anchor: "north", padding: 0.15)
    content(t2, [$f'(xi)$], anchor: "west", padding: 0.12)
  })

]

#proof[
  Aplikuji Rolleovu větu na $psi(x) = f(x) - g(x)$, kde $g(x) = f(a) + (f(b) - f(a))/(b-a) (x-a)$

  tedy existuje:

  $xi in (a,b)$, že $psi'(xi) = f'(xi) - g'(xi) = f'(xi) - (f(b) - f(a))/(b-a)$ a tedy $f'(xi) = "konst"$
]

#pb()
#claim[
  Je-li $f' = 0$ na $(a,b)$, pak $f = C$ na $(a,b)$
]

#proof[
  Nepřímo - je-li $f$ nekonstantní, pak $f' != 0$ někde na $(a,b)$

  $f$ nekonstantní => $exists c,d in (a,b); c < d$, že $f(c) != f(d)$

  Podle Lagrangeovy věty pak bude $exists xi in (c,d): f'(xi) = (f(d) - f(c))/(d-c) != 0$
]

=== Monotonie
#definition(title: "Monotoní funkce")[
  Nechť $f in F(RR,RR)$ definována na $I$. Říkáme, že $f$ je na $I$:
  + *rostoucí*, jestliže $forall x,y in I: (x<y) => f(x) < f(y)$
  + *neklesající*, jestliže $forall x,y in I: (x<y) => f(x) <= f(y)$
  + *klesající*, jestliže $forall x,y in I: (x<y) => f(x) > f(y)$
  + *nerostoucí*, jestliže $forall x,y in I: (x<y) => f(x) >= f(y)$
  + *monotóní*, jestliže splňuje jednu z podmínek výše
  + *ryze monotóní*, jestliže je rostoucí nebo klesající
]

#theorem(title: "Derivace a monotonie")[
  Nechť $f in F(RR,RR)$ *definována* a *spojitá* na $(a,b); a<b$, potom platí:
  + $f' > 0$ na $(a,b)$ => $f$ je rostoucí na $(a,b)$
  + $f' >= 0$ na $(a,b)$ => $f$ je neklesající na $(a,b)$
  + $f' < 0$ na $(a,b)$ => $f$ je klesající na $(a,b)$
  + $f' <= 0$ na $(a,b)$ => $f$ je nerostoucí na $(a,b)$
]

#proof(title: "Např. 1.")[
  Dokazujeme: $f' > 0$ na $(a,b)$ => $f$ je rostoucí na $(a,b)$ $equiv alpha => beta$

  ukážeme $not beta => not alpha$

  $not beta$ = existuje $c,d in (a,b), c<d$, že $f(c) >= f(d)$

  podle Lagrangeovy věty:

  $exists xi in(c, d): f'(xi) (f(d) - f(c))/(d-c) <= 0$

  => $not alpha$

  Analogicky pro ostatí případy...
]

#pb()
=== Konvexnost, konkávnost
#definition(title: "Konvexnost, konkávnost")[
  #cetz.canvas({
    import cetz.draw: *
    let yc-convex = 0.4 * 3.24 - 1.6
    let yc-concave = -0.4 * 3.24 + 1.2
    // left panel: convex
    line((-2.6, -2.2), (2.6, -2.2), mark: (end: ">"))
    line((-2.6, -2.2), (-2.6, 2.2), mark: (end: ">"))
    let pts-c = range(41).map(i => {
      let x = -2 + 4 * i / 40
      (x, 0.4 * x * x - 1.6)
    })
    line(..pts-c, stroke: blue.darken(30%))
    line((-1.8, yc-convex), (1.8, yc-convex), stroke: (paint: gray, dash: "dashed"))
    circle((-1.8, yc-convex), radius: 0.09, fill: blue.darken(30%))
    circle((1.8, yc-convex), radius: 0.09, fill: blue.darken(30%))
    content((-1.8, yc-convex - 0.1), [$c$], anchor: "north", padding: 0.08)
    content((1.8, yc-convex - 0.1), [$d$], anchor: "north", padding: 0.08)
    content((0, 2.45), [konvexní], anchor: "south")
    // right panel: concave
    group({
      set-origin((7, 0))
      line((-2.6, -2.2), (2.6, -2.2), mark: (end: ">"))
      line((-2.6, -2.2), (-2.6, 2.2), mark: (end: ">"))
      let pts-k = range(41).map(i => {
        let x = -2 + 4 * i / 40
        (x, -0.4 * x * x + 1.2)
      })
      line(..pts-k, stroke: orange.darken(30%))
      line((-1.8, yc-concave), (1.8, yc-concave), stroke: (paint: gray, dash: "dashed"))
      circle((-1.8, yc-concave), radius: 0.09, fill: orange.darken(30%))
      circle((1.8, yc-concave), radius: 0.09, fill: orange.darken(30%))
      content((-1.8, yc-concave + 0.1), [$c$], anchor: "south", padding: 0.08)
      content((1.8, yc-concave + 0.1), [$d$], anchor: "south", padding: 0.08)
      content((0, 2.45), [konkávní], anchor: "south")
    })
  })

  *Intuitivní definice* - pokud spojím dva body přímkou a graf je pod přímkou tak je *konkávní*, pokud je nad přímkou, tak je *konvexní*.

  spojitou $f in F(RR,RR)$ nazveme na intervalu $I$:
  + *konvexní*, pokud $ forall x,y in I sq forall lambda in span(0, 1): f(lambda x + (1-lambda )y) <= lambda f(x) + (1-lambda) f(y) $
  + *ryze konvexní*, pokud $ forall x,y in I sq forall lambda in span(0, 1): f(lambda x + (1-lambda )y) < lambda f(x) + (1-lambda) f(y) $
  + *konkávní*, pokud $-f$ je konvexní, tedy $ forall x,y in I sq forall lambda in span(0, 1): f(lambda x + (1-lambda )y) >= lambda f(x) + (1-lambda) f(y) $
  + *ryze konkávní*, pokud $-f$ je ryze konvexní, tedy $ forall x,y in I sq forall lambda in span(0, 1): f(lambda x + (1-lambda )y) > lambda f(x) + (1-lambda) f(y) $
]

==== Poznámky a příklady
===== Extrémy
- Konvexní funkce mohou mít pouze minima, ne maxima(pokud není konstantní)
- Pro $f$ *konvexní* je každý bod splňující $f'(x) = 0$ bodem *globálního minima*
- Pro $f$ *konkávní* je každý bod splňující $f'(x) = 0$ bodem *globálního maxima*
===== Spojitost a konvexnost/konkávnost
- každá funkce *konvexní* na otevřeném $I$ je na $I$ *spojitá*, dokonce \ v každém bodě $x in I$ existují oboustranné derivace, které ale nemusí být stejné
- každá funkce *konkávní* na otevřeném $I$ je na $I$ *spojitá*, dokonce \ v každém bodě $x in I$ existují oboustranné derivace, které ale nemusí být stejné

#pb()
=== Druhá derivace a konvexnost/konkávnost
#theorem(title: "Druhá derivace a konvexnost/konkávnost")[
  Nechť, $f in F(RR,RR)$ je spojitá na $(a,b); a!=b$, $f'$ spojitá, potom platí:
  + $f'' >= 0$ na $(a,b)$ => $f$ je konvexní na $(a,b)$
  + $f'' > 0$ na $(a,b)$ => $f$ je ryze konvexní na $(a,b)$
  + $f'' <= 0$ na $(a,b)$ => $f$ je konkávní na $(a,b)$
  + $f'' < 0$ na $(a,b)$ => $f$ je ryze konkávní na $(a,b)$

]

#theorem(title: "Druhá derivace a extrémy")[
  Nechť $f in F(RR,RR)$ definována na $(a,b)$, $xi in (a,b); f'(xi) = 0$

  + Jestliže platí jedna z podmínek:
    + $f'' >= 0 forall x in P(xi, delta); sq delta >0 in RR$
    + $f''(xi) > 0$
    Potom je $xi$ bodem lokálního minima $f$
  + Jestliže platí jedna z podmínek:
    + $f'' <= 0 forall x in P(xi, delta); sq delta >0 in RR$
    + $f''(xi) < 0$
    Potom je $xi$ bodem lokálního maxima $f$
]

#proof(title: "1.1")[
  $f'' >= 0 forall x in P(xi, delta); sq delta >0 in RR$ => $f$ je konvexní na okolí $xi$

  => $xi$ je bodem lokálního minima
]

#proof(title: "1.2")[
  Pomocí Taylorova polynomu
]

#pb()
#theorem(title: "Darbouxova vlastnost spojitých funkcí")[
  Nechť $f in F(RR, RR)$ je spojitá na $[a,b]$, potom BÚNO platí:

  $
    f(a) < f(b) => forall y in [f(a), f(b)] sq exists x: f(x) = y
  $

  Tedy spojitá funkce zobrazí interval na interval

  #cetz.canvas({
    import cetz.draw: *
    let a = 1.5
    let b = 8.5
    let level = 2.6
    let n = 200
    let xs = range(n + 1).map(i => a + (b - a) * i / n)
    let ys = xs.map(x => 1.2 + 0.42 * (x - a) + 0.5 * calc.sin(2.0 * (x - a)))
    let pts = xs.zip(ys).map(p => (p.at(0), p.at(1)))
    // axes
    line((0.8, 0.6), (9.6, 0.6), mark: (end: ">"))
    line((0.8, 0.6), (0.8, 5.6), mark: (end: ">"))
    content((9.45, 0.3), [$x$])
    content((0.45, 5.45), [$f(x)$])
    // dashed guides to y-axis
    line((0.8, ys.at(0)), (a, ys.at(0)), stroke: gray, dash: "dashed")
    line((0.8, ys.at(n)), (b, ys.at(n)), stroke: gray, dash: "dashed")
    content((0.62, ys.at(0)), [$f(a)$], anchor: "east")
    content((0.62, ys.at(n)), [$f(b)$], anchor: "east")
    // curve
    line(..pts, stroke: blue.darken(20%), stroke-width: 1.6pt)
    circle((a, ys.at(0)), radius: 0.09, fill: blue.darken(20%), stroke: none)
    circle((b, ys.at(n)), radius: 0.09, fill: blue.darken(20%), stroke: none)
    // horizontal level y
    line((a, level), (b, level), stroke: red.darken(20%), dash: "dashed")
    content((a - 0.2, level), [$y$], anchor: "east")
    // intersection points
    let crossings = ()
    for i in range(n) {
      let y0 = ys.at(i)
      let y1 = ys.at(i + 1)
      if (y0 - level) * (y1 - level) < 0 {
        let t = (level - y0) / (y1 - y0)
        let x = xs.at(i) + t * (xs.at(i + 1) - xs.at(i))
        crossings = crossings + ((x, level),)
      }
    }
    for p in crossings {
      circle(p, radius: 0.11, fill: white, stroke: red.darken(20%), stroke-width: 1.2pt)
    }
    content(crossings.at(0), [$x$], anchor: "south", padding: 0.18)
    // endpoint labels
    content((a, 0.35), [$a$], anchor: "north")
    content((b, 0.35), [$b$], anchor: "north")
  })
]

#proof(title: "náznak")[
  $
    x = sup {xi in [a,b] : f(xi) < y}
  $
]

#pb()
== Taylorovy polynomy
=== Taylorovy polynomy intuitivně(neformálně)
Probírali jsme derivaci jakožto lepší než lineární aproximaci, tedy
$
  lim_(x->a) (f(x) - T_a^f (x))/(x-a) = 0
$

kde $T_a^f$ je lineární funkce která se v bodě $a$ s funkcí $f$ shoduje ve funkční hodnotě a derivaci, tedy

$
  (T_a^f (x))' = (f(a) + f'(a)(x-a))' = f'(a)
$

Chceme ale lepší aproximaci

Jakýsi polynom, který splňuje
$
     T_(a,2)^f (a) & = f(a) \
   T_(a,2)^f ' (a) & = f'(a) \
  T_(a,2)^f '' (a) & = f''(a) \
$

K tečně tedy přidáme další člen $display(f''(a) (x-a)^2/2)$, tedy

$
  T_(a,2)^f & = T_a^f + f''(a) (x-a)^2/2 \
$

Proč to funguje?

všimněme si
$
             (x-a)^2/2 & = 0 " v bodě " a \
  ((x-a)^2/2)' = (x-a) & = 0 " v bodě " a \
$

a tedy

$
    T_(a,2)^f (a) & = T_a^f (a) = f(a) \
   T_(a,2)^f '(a) & = T_a^f ' (a) = f'(a) \
  T_(a,2)^f ''(a) & = (f''(a) (x-a)^2/2)'' = f''(a) \
$

A tedy dostáváme obecný předpis pro tento polynom:

$
  T_(a,2)^f (x) = f(a) + f'(a)(x-a) + f'' (x-a)^2/2
$

#pb()
Zkusíme dokázat:
$
  lim_(x->a) (T_(a,2)^f (x) - f(x))/(x-a)^2 & = 0 \
  lim_(x->a) (T_(a,2)^f (x) - f(x))/(x-a)^2 & = (f(x) - f(a) - f'(a)(x-a) - f''(x-a)^2/2)/(x-a)^2 \
                                            & =^"LH" (f'(x) - f'(a) - f''(a)(x-a))/(2(x-a)) \
                                            & "což je tečna k funkci " f' = g \
                                            & = lim_(x-a) (g(x) - g(a) - g'(x-a))/(2 (x-a)) \
                                            & = 1/2 lim_(x-a) (g(x) - T_a^g (x))/(x-a) = 0 \
$

Speciálně jsme tedy zjistili, že
$
  (T_(a,2)^f)' = T_a^(f')
$

Tedy konečně můžeme dokázat větu o druhé derivaci a extrémech (1.2)

#proof(title: "1.2")[
  Chceme dokázat
  $
    f''(a) > 0; sq f'(a) = 0 => "a je bod minima(lokálního)"
  $

  Zapíšeme TP 2. stupně

  $
                        T_(a,2)^f (x) & = f(a) + f'(a)(x-a) + f'' (x-a)^2/2 = f(a) + f'' (x-a)^2/2 \
                                      & = f(a) + alpha^2 (x-a)^2 \
    => (f(x) - T_(a,2)^f (x))/(x-a^2) & = (f(x) - f(a) - alpha^2 (x-a)^2)/(x-a)^2 \
       (f(x) - T_(a,2)^f (x))/(x-a^2) & = phi(x) " kde " lim_(x->a) phi(x) = 0 \
                                 f(x) & = f(a) + alpha^2 (x-a)^2 + phi(x) (x-a)^2 \
                                 f(x) & = f(a) + (alpha^2 + phi(x)) (x-a)^2 \
                                      & "odhadneme zespoda" \
                                 f(x) & = f(a) + (alpha^2 + phi(x)) (x-a)^2 >= f(a) \
                                      & sq x in P(a, delta) "(dostatečně malé okolí)" -> alpha^2 + phi(x) > 0 \
                                      & => a " je bod lokálního minima" \
  $

]

#pb()
=== Správná definice
#definition(title: "Taylorův polynom obecného stupně")[
  Nechť $f in F(RR,RR)$, $a in RR$, $n in NN$ a nechť $exists f^((n))(a)$, tedy $f^((n-1)) dots f^((1))$ jsou definovány na okolí $a$, potom definujeme *Taylorův polynom* funkce $f$ se středem v bodě $a$ stupně $n$ následujícím předpisem:

  $
    T_(a,n)^f (x) &= f^((0))(a)(x-a)^0/(0!) + f^((1))(a)(x-a)^1/(1!) + f^((2))(a)(x-a)^2/(2!) + dots + f^((n))(a)(x-a)^n/(n!)\
    T_(a,n)^f (x) &= sum_(k=0)^n f^((k))(a) (x-a)^k/(k!)\
  $

  #cetz.canvas({
    import cetz.draw: *
    let sx = 1.35
    let sy = 1.7
    let x0 = 1.2
    let s = calc.sin(x0)
    let c = calc.cos(x0)
    let p(x, y) = (x * sx, y * sy)
    let plot(g, style) = {
      let pts = range(601).map(i => -2.0 + 6.6 * i / 600).filter(t => g(t) >= -1.6 and g(t) <= 2.0).map(t => p(t, g(t)))
      line(..pts, stroke: style)
    }

    // axes
    line(p(-2.2, 0), p(4.85, 0), mark: (end: ">", fill: black), name: "ox")
    line(p(0, -1.7), p(0, 2.2), mark: (end: ">", fill: black), name: "oy")
    content("ox.end", $x$, anchor: "west", padding: 0.1)
    content("oy.end", $y$, anchor: "south", padding: 0.1)

    // centre of the expansion
    line(p(x0, 0), p(x0, s), stroke: (paint: gray, dash: "dashed"))
    content(p(x0, 0), $a$, anchor: "north", padding: 0.15)
    content(p(0, s), $f(a)$, anchor: "south-east", padding: 0.1)

    // Taylor polynomials of degrees 0 to 3
    let curves = (
      (t => s, (paint: orange, thickness: 1.2pt), $T_(a,0)^f$),
      (t => s + c * (t - x0), (paint: green.darken(20%), thickness: 1.2pt), $T_(a,1)^f$),
      (t => s + c * (t - x0) - s * calc.pow(t - x0, 2) / 2, (paint: blue, thickness: 1.2pt), $T_(a,2)^f$),
      (
        t => s + c * (t - x0) - s * calc.pow(t - x0, 2) / 2 - c * calc.pow(t - x0, 3) / 6,
        (paint: red, thickness: 1.2pt),
        $T_(a,3)^f$,
      ),
    )
    for (g, style, _) in curves { plot(g, style) }
    plot(t => calc.sin(t), (paint: black, thickness: 2pt))
    circle(p(x0, s), radius: 0.09, fill: black)

    // legend
    let entries = ((none, (paint: black, thickness: 2pt), $f$),) + curves
    for (i, (_, style, body)) in entries.enumerate() {
      let h = 2.6 - i * 0.7
      line((7.5, h), (8.2, h), stroke: style)
      content((8.2, h), body, anchor: "west", padding: 0.15)
    }
  })

]

#pb()
=== Poznámky a příklady
==== Taylorův polynom exponenciály
$
  T_(0,n)^exp = exp(0) + sum_(k=1)^n x^k/(k!)
$

==== Peanův tvar zbytku
#theorem(title: "Peanův tvar zbytku")[
  Je li $f in F(RR,RR)$, $a in RR$, $n in NN$ a $T_(a,n)^f$ je definován, potom

  $
    lim_(x->a) (f(x) - T_(a,n)^f (x))/(x-a)^n = 0
  $
]

#proof[
  $(n-1)$-krát l'Hopitala, potom limitu
]

Použití:

$
  lim_(x->0) (1-cos x)/x^2 & = 1/2 \
           T_(0,2)^cos (x) & = 1 - 1/x^2 \
      f(x) - T_(a,n)^f (x) & = cal(o) (abs(x-a)^n); x->a \
                           & = lim_(x->0) (1- cos x + T_(0,2)^cos (x) - T_(0,2)^cos (x))/(x^2) \
                           & = lim_(x->0) (1- T_(0,2)^cos (x) + cal(o)(x^2))/x^2 \
                           & = lim_(x->0) (x^2/2 + cal(o)(x^2))/x^2 = 1/2
$
