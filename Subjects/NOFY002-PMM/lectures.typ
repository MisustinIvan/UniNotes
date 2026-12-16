#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

= Matematické metody fyziky - přednáška - Pavel Krtouš, Robert Švarc
== Derivace - opakování
definice zase...
$
  f'(x) && = (f(x+ Delta x) - f(x))/(Delta x) + "chyba řádu " Delta x \
$

== Taylorův rozvoj
aproximuji dále - další mocniny $epsilon$
$
    f(x_0 + epsilon) & = f_0 + f_1 epsilon + f_2 epsilon^2 + f_3 epsilon^3 + ... \
    f(x_0 + epsilon) & = sum_(n=0)^N f_n epsilon^n + "chyba řádu" epsilon^(n+1) \
                 f_n & = 1/n! f^[n](x_0) \
   f(x_0 + epsilon)' & = f_1 + 2 f_2 epsilon + 3 f_3 epsilon^2 + ... \
  f(x_0 + epsilon)'' & = 2 f_2 + 6 f_3 epsilon + 12 f_4 epsilon^2 + ... \
$

=== Rozvoje konkrétních funkcí
==== Příklad 1.
$
           f(x) & = 1/(1-x) \
                \
            x_0 & = 0 \
        epsilon & = x \
  x_0 + epsilon & =x \
                \
           f(0) & = 1 => f_0 = 1 \
          f'(x) & = (1-x)^(-1)' = (1-x)^(-2) => f_1 = 1 \
         f''(x) & = (1-x)^(-2)' = 2(1-x)^(-3) => f_2 = 1 \
        f'''(x) & = 2(1-x)^(-3)' = 2(1-x)^(-3) => f_2 = 1 \
                \
        1/(1-x) & = 1 + x + x^2 + x^3 + x^4 + ... \
$

==== Příklad 2.
$
       f(x) & = sqrt(1+x) = (1+x)^(1/2) \
       f(0) & = 1 => f_0 = 1 \
      f'(x) & = 1/2 (1+x)^(-1/2) \
      f'(0) & = 1/2 => f_1 = 1/2 \
     f''(x) & = -1/2 1/2 (1+x)^(-3/2) = -1/4 (1+x)^(-3/2) \
     f''(0) & = -1/4 => f_2 = -1/8 \
    f'''(x) & = 3/8 (1+x)^(-5/2) \
    f'''(0) & = 3/8 => f_3 = 3/8 dot.op 1/6 = 1/16 \
            \
  sqrt(1+x) & = 1 + 1/2 x - 1/8 x^2 + ... \
$

==== Příklad 3.
$
     f(x) & = (1+x)^alpha \
  (1+x)^n & = 1 + vec(n, 1)x + vec(n, 2)x^2 + vec(n, 3)x^3 + ... + vec(n, n)x^n \
    "tbd"
$

==== Příklad 4.
$
     f(x) & = ln(1+x) \
     f(0) & = 0 => f_0 = 0 \
    f'(x) & = 1/(1+x) \
    f'(0) & = 1 => f_1 = 1 \
   f''(x) & = -1 1/(1+x)^2 \
   f''(0) & = -1 => f_2 = -1/2 \
  f'''(x) & = 2 1/(1+x)^3 \
  f'''(0) & =2 =>f_3 = 1/3 \
          \
  ln(x+1) & = x - 1/2 x^2 + 1/3 x^3 - 1/4 x^4 + ... \
  ln(1-x) & = - (x + 1/2 x^2 + 1/3 x^3 + 1/4 x^4 + ...) \
$

==== Příklad 5.
$
    f(x) & = exp(x) \
     f_n & = exp(x) \
  exp(x) & = 1 + x + 1/2! x^2 + 1/3! x^3 + 1/4! x^4 + ... \
$

==== Příklad 6.
$
       f(x) & = sin x \
       f(0) & = 0 => f_0 = 0 \
      f'(x) & = cos x \
      f'(0) & = 1 => f_1 = 1 \
     f''(x) & = -sin x \
     f''(0) & = 0 => f_2 = 0 \
    f'''(x) & = -cos x \
    f'''(0) & = -1 => f_3 = -1 \
   f''''(x) & = sin x \
   f''''(0) & = 0 => f_4 = 0 \
  f'''''(x) & = cos x \
  f'''''(0) & = 1 => f_5 = 1 \
            \
      sin x & = x - 1/3! x^3 + 1/5! x^5 + ... \
$

==== Příklad 7.
$
   f(x) & = cos x \
        & "symetrie..." \
  cos x & = 1 - 1/2! x^2 + 1/4! x^4 - 1/6! x^6 + ... \
$

#pb()
=== Obecné křivočaré souřadnice
==== Tečný vektor
Parametrizace křivky:
$
  Z : RR -> EE^3\
$
hledáme tečný vektor $ar(t)$ v $Z(xi)$
$
  ar(t) & = (d Z)/(d xi) = (Z(xi + Delta xi) - Z(xi))/(Delta xi) + "chyba řádu" Delta xi
$
"derivace" je vektor

soustava souřadnic:
- *P* počátek
- $ar(e_j)$ osy(složky báze)

pak souřadnice bodu $A$ jsou $A = P + ar(r) = P + x^1 ar(e_1) + x^2 ar(e_2) + ...$

pak tečný vektor $ar(t)$ je:

$
                 Z(xi) & = P + ar(r(xi)) \
                 Z(xi) & = P + x^1(xi) ar(e_1) + x^2(xi) ar(e_2) + ... \
  ar(t) = (d Z)/(d xi) & = 0 + (d x^1)/(d xi) e_1 + (d x^2)/(d xi) e_2 + ... \
                   t^n & = (d x^n)/(d xi) \
$

jak tohle dělat v *křivočarých* souřadnicích?

=== Křivočaré souřadnice
- místo $x^1, x^2, x^3$ používáme $xi^1, xi^2, xi^3$\

v euklidovském prostoru je báze všude v prostoru stejná - v křivočarých souřadnicích aproximujeme bázi lokálně jako tečné vektory křivek určujících soustavu - ztrácím tím ale globální konzistenci

==== Např. polární (2D) nebo cylindrické (3D) souřadnice
$
       xi^1 & = rho \
       xi^2 & = phi \
       xi^3 & = z \
            \
            \
          x & = rho cos phi \
          y & = rho sin phi \
          z & = z \
            \
            & "tečné vektory k souřadnicovým čarám - nemusí být jednotkové ani kolmé!!!" \
  ar(t_rho) & = ... \
  ar(t_phi) & = ... \
    ar(t_z) & = ... \
$
$
                 & "zderivuji podle " rho \
       ar(t_rho) & = cos phi ar(e_x) + sin phi ar(e_y) + 0 ar(e_z) \
  abs(ar(t_rho)) & = 1 "znamená že měří vzdálenost" \
                 \
                 \
                 & "zderivuji podle " phi \
       ar(t_phi) & = - rho sin phi ar(e_x) + rho cos phi ar(e_y) + 0 ar(e_z) \
  abs(ar(t_phi)) & = rho "znamená že neměří vzdálenost" \
                 \
                 \
                 & "zderivuji podle " z \
         ar(t_z) & = 1 ar(e_z) \
    abs(ar(t_z)) & = 1 "znamená že měří vzdálenost" \
$

ověříme kolmost:
$
  ar(t_rho) dot.op ar(t_phi) & = 0
$
jsou na sebe kolmé, tyto souřadnice nazýváme *ortogonální*

pak definujeme jednotkové vektory
$
  ar(e_rho) & = ar(t_rho) \
  ar(e_phi) & = 1/rho ar(t_phi) \
    ar(e_z) & = ar(t_z) \
$

=> pak v každém bodě aproximujeme bázi jako *pootočenou kartézskou bázi*

$h_rho, h_psi, h_z$ jsou Lamého koeficienty kde $h_j = abs(ar(t_j))$

#pb()
==== např. sférické souřadnice

$
  R, theta, phi
$

$
    x & = R sin theta cos phi \
    y & = R sin theta sin phi \
    x & = R cos theta \
  rho & = R sin theta \
$

Spočítáme tečné vektory

$
  ar(t_R) & = sin theta cos phi ar(e_x) + sin theta cos phi ar(e_y) + cos theta ar(e_z) \
          & = 1/R (x ar(e_x) + y ar(e_y) + z ar(e_z)) = ar(e_r) \
$

$
        ar(t_theta) & = R cos theta cos phi ar(e_x) + R cos theta sin phi ar(e_y) - R sin theta ar(e_z) \
                    & = z x/rho ar(e_x) + z y/rho ar(e_y) - rho ar(e_z) = R ar(e_theta) \
  norm(ar(t_theta)) & = sqrt(z^2 (x^2/rho^2 + y^2/rho^2) + rho^2) = R \
$

$
  ar(t_phi) & = -R sin theta sin phi ar(e_x) + R sin theta cos phi ar(e_y) \
            & = -y ar(e_x) + x ar(e_y) = rho ar(e_phi) \
$

$
  h_R = 1\
  h_theta = R\
  h_phi = r sin phi\
$


Opět se jedná o ortogonální souřadnice

#pb()
== Gradient

$
  nabla f = vec((partial f)/(partial x), (partial f)/(partial y), (partial f)/(partial z))
$

Efektivně vektorová derivace?

Jak se mění skalární pole podél křivky?

$
  A: RR -> RR^n\
  f: RR^n -> RR\
$

$
  f(A(xi)) = f(x(xi), y(xi), z(xi))
$

$
  d/(d xi) f(A(xi)) &= (partial f)/(partial x) (d x)/(d xi) + (partial f)/(partial y) (d y)/(d xi) + (partial f)/(partial z) (d z )/(d xi)\
  &= ar(nabla) f dot.op ar(t)\
$

Gradient je tečný na ekvipotenciály

Gradient umožňuje lineární aproximaci funkce v bodě.

$
  f(A + Delta ar(A)) = f(A) + Delta ar(A) dot.op ar(nabla) f(A) + "chyby " Delta ar(A^2)
$

==== Vlastnosti gradientu
stejné jako u derivace

$
  ar(nabla) (f + g) = ar(nabla) f + ar(nabla) g\
  ar(nabla) (f g) = g ar(nabla) f + f ar(nabla) g\
  ar(nabla) (f compose g) = f'compose g dot.op ar(nabla) f\
  ar(nabla) (f (f_1, f_2, f_3, ...)) = (partial f)/(partial f_1) ar(nabla) f_1 + (partial f)/(partial f_2) ar(nabla) f_2 + ... \
$

$
  x,y,z\
  ar(nabla) x = ar(e_x)\
  ar(nabla) y = ar(e_y)\
  ar(nabla) z = ar(e_z)\
$

#pb()
==== Příklady

===== 1
$
            R & = sqrt(x^2 + y^2 + z^2) \
  ar(nabla) R & = (partial R)/(partial x) ar(e_x) + (partial R)/(partial y) ar(e_y) + (partial R)/(partial z) ar(e_z) \
  ar(nabla) R & = 1/R (x ar(e_x) + y ar(e_y) + z ar(e_z)) \
$

===== 2
$
  ar(nabla) exp(-1/2 r^2) = exp(-1/2 r^2) (-1/2 2 r) ar(nabla) r = -r exp(-1/2 r^2) ar(e_r)\
$

===== Cylindrické souřadnice

$
  ar(nabla) rho = ar(nabla) sqrt(x^2 + y^2) = x/rho ar(e_x) + y/rho ar(e_y) = ar(e_rho)\
$

$
      arctan' x & = 1/(1+x^2) \
  ar(nabla) phi & = ar(nabla) arctan(y/x) = 1/(1 + y^2/x^2) ar(nabla) y/x = 1/((x^2 + y^2)/x^2) ar(nabla) (y 1/x) \
                & = 1/((x^2 + y^2)/x^2) (1/x ar(nabla) y + y ar(nabla) 1/x) \
                & = x^2/rho^2 (1/x ar(e_y) - y/x^2 ar(e_x)) = 1/rho^2 (x ar(e_y) - y ar(e_x)) = 1/rho ar(e_phi) \
$

$
  ar(nabla) z = ar(e_z)\
$

===== Sférické souřadnice

$
  ar(nabla) R & = ar(e_R) \
$

$
  ar(nabla) theta & = ar(nabla) arctan rho/z \
                  & = 1/(1 + rho^2/z^2) (ar(nabla) rho 1/z + rho ar(nabla)1/z) \
                  & = z^2/r^2 (1/z ar(e_rho) - rho/z^2 ar(e_z)) \
                  & = 1/r^2 (z ar(e_rho) - rho ar(e_z)) \
                  & = 1/r^2 ar(t_theta) \
                  & = 1/r ar(e_theta) \
$

$
  ar(nabla) phi & = 1/rho ar(e_phi) \
$

#pb()
== Úvod do diferenciálních rovnic 💀
=== Klasifikace
==== Podle počtu proměnných
===== Parciální
- více proměnných
- řešit nebudeme 🙏 ongor
===== Obyčejné
$
  F (y^(n)(x), y^(n-1)(x), y^(n-2)(x), ...,y(x),x) = 0
$
- kde $y(x)$ je neznámá funkce

==== Podle řádu
- nejvyšší derivace udává řád diferenciální rovnice

==== Lineární/nelineární
===== Nelineární
- neplatí superpozice řešení

$
  (d^2 phi)/(d^2 t) + g/l sin phi = 0\
$

===== Lineární
- platí superpozice řešení

$
  y^n +a_(n-1)(x) y^(n-1) + ... a_0 y = f(x)\
$

- kde $a_(n-1)$ je nekonstantní koeficient, může být funkcí $x$

==== Homogenní/Nehomogenní
==== Autonomní/Neautonomní
==== Separovatelná/Neseparovatelná
===== Separovatelná
$
  (d y(x))/(d x) = f(y(x)) g(x)\
$
- řešíme separací proměnných

$
  integral (d y)/(f (y)) = integral g(x) dif x\
$
===== Neseparovatelná
$$

#pb()
=== Počáteční úloha
$
  (d x(t))/(d t) = f(x(t),t); sq x(t_0) = x_0\
$
- f je spojité kolem $x_0, t_0$ - existuje řešení
- f je Lipschitovzky spojitá - existuje jednoznačné řešení
  - $abs(f(x,t) - f(y,t)) <= L abs(x-y)$

=== Počáteční úloha 2.
$
  (dif y (x))/(dif x) & = 2 sqrt(y(x)) \
                 y(0) & = 0 \
$

separace proměnných

$
  y'(x) = f(y)g(x)\
  integral y'(x) = integral f(y)g(x)\
$

a tedy

$
  integral (dif y)/(sqrt(y)) & = integral 2 dif x \
                   2 sqrt(y) & = 2 x + c \
$

zjistíme konstantu

$
  2 sqrt(y_0) & = 2 dot.op 0 + c \
            c & = 2 sqrt(y_0) \
$

pokračuji
$
  2 sqrt(y) & = 2 x + 2 sqrt(y_0) \
    sqrt(y) & = x + sqrt(y_0) \
          y & = x^2 + 2 x sqrt(y_0) + y_0 \
$

#pb()
=== Obyčejné lineární diferenciální rovnice s konstantními koeficienty

$
  y(x) "... neznámá funkce"\
  y^(n)(x) + a_(n-1) y^(n-1)(x) + a_(n-2) y^(n-2)(x) + ... + a_0 y(x) = f(x)\
$

řešení:

$
  y(x) = y_H (x) + y_P (x)\
$

součet *homogenního*(řeší rovnici s $0$ na RHS) a *partikulárního* řešení(to budeme hádat, jinak např. variace konstant)

algoritmus řešení:

$
                   y & ~ e^(lambda x) \
       e^(lambda x)' & = lambda e^(lambda x) \
      e^(lambda x)'' & = lambda^2 e^(lambda x) \
     e^(lambda x)''' & = lambda^3 e^(lambda x) \
                     & ... \
  e^(lambda x)^((n)) & = lambda^n e^(lambda x) \
$

mějme naši rovnici

$
  y^(n)(x) + a_(n-1) y^(n-1)(x) + a_(n-2) y^(n-2)(x) + ... + a_0 y(x) & = 0 \
  lambda^(n) e^(lambda x) + a_(n-1) lambda^(n-1) e^(lambda x) + a_(n-2) lambda^(n-2) e^(lambda x) + ... + a_0 e^(lambda x) & = 0 \
  lambda^(n) + a_(n-1) lambda^(n-1) + a_(n-2) lambda^(n-2) + ... + a_0 & = 0 \
$

a dostaneme algebraickou rovnici pro $lambda$ $n$-tého řádu - $n$ kořenů v $CC$ ${lambda_1, lambda_2, ..., lambda_n}$ - těchto $n$ kořenů mi dá $n$ integračních konstant?

pak můžeme $y_H (x)$ zapsat jako:

$
  c_1 e^(lambda_1 x) + c_2 e^(lambda_2 x) + ...
$

#pb()
==== Příklad 1. - radioaktivní rozpad
$
  (dif N(t))/(dif t) & = -lambda N(t) \
$

kde $lambda$ je střední doba života částice

$
  N' + lambda N & = 0 \
$

použiju $e^(alpha t)$ místo $e^(lambda t)$

$
  alpha e^(alpha t) + lambda e^(alpha t) = 0\
  alpha + lambda = 0\
  alpha = -lambda\
$

$
  N(t) = C e^(-lambda t) = C e^(alpha t)\
$

v čase $t=0$ mám $N_0$ částic

$
             N(0) & = N_0 \
  C e^(-lambda 0) & = N_0 \
                C & = N_0 \
$

a tedy řešení:

#important[$
  N(t) = N_0 e^(-lambda t)\
$]

ještě vyjádřím poločas rozpadu

$
       N(T)/N_0 & = 1/2 \
  e^(-lambda T) & = 1/2 \
      -lambda T & = ln(1/2) \
              T & = - ln(1/2)/lambda \
              T & = ln(2)/lambda \
$

#pb()
==== Příklad 2. - nehomogenní rovnice - RL obvod
Máme odpor a cívku v obovodu
#cetz.canvas({
  import cetz.draw: *

  let A = (0, 0)
  let B = (5, 0)
  let C = (5, 3.5)
  let D = (0, 3.5)

  // top wire with resistor
  line(D, (1.5, 3.5))
  rect((1.5, 3.2), (3.5, 3.8), name: "R")
  line((3.5, 3.5), C)

  // right side: inductor coils
  line(C, (5, 2.8))
  arc((5, 2.45), start: -90deg, stop: 90deg, radius: 0.35)
  arc((5, 1.75), start: -90deg, stop: 90deg, radius: 0.35)
  arc((5, 1.05), start: -90deg, stop: 90deg, radius: 0.35)
  line((5, 0.7), B)

  // bottom wire
  line(B, A)

  // left side: voltage source
  line(D, (0, 2.2))
  circle((0, 1.75), radius: 0.45, name: "src")
  line((0, 1.3), A)

  content("R.north", [R], anchor: "south", padding: 0.15)
  content((5.7, 1.75), [L], anchor: "west", padding: 0.1)
  content((-0.7, 1.75), [$U$], anchor: "east", padding: 0.1)
})

$
  L (dif I(t))/(dif t) + R I(t) & = U(t) \
$

- (a) - $U = U_0 = "konst"$
- (b) - $U = U_0 sin(omega t)$

pro případ (a):

nejprve nalezneme řešení příslušné homogenní rovnice

$
           L (dif I(t))/(dif t) + R I(t) & = 0 \
                 (dif I)/(dif t) + R/L I & = 0 \
  lambda e^(lambda t) + R/L e^(lambda t) & = 0 \
                            lambda + R/L & = 0 \
                                  lambda & = - R/L \
                                 I_H (t) & = C e^(-R/L t) \
$

hledáme partikulární řešení

$
  (dif I_P)/(dif t) + R/L I_P = U_0/L
$

zkusme $I_P = "konst"$

$
  (dif I_P)/(dif t) + R/L I_P & = U_0/L \
                      R/L I_P & = U_0/L \
                          I_P & = U_0/R \
$

a tedy plné řešení nehomogenní rovnice:

$
  I(t) & = I_H + I_P \
  I(t) & = C e^(- R/L t) + U_0/R \
$

dále určím $C$ z počátečních podmínek

$
  I(0) = 0 & = C + U_0/R \
         C & = - U_0/R \
$

$
  I(t) & = I_H + I_P \
  I(t) & = -U_0/R e^(- R/L t) + U_0/R \
  I(t) & = U_0/R (1 - e^(- R/L t)) \
$

pro případ (b):
$
  (dif I_p)/(dif t) + R/L I_p = U_0/L sin omega t
$

zkusme $I_p = A sin omega t + B cos omega t$ - najdeme $A,B$

$
  (dif I_p)/(dif t) & = A omega cos omega t - B omega sin omega t \
$

a dosadím

$
  A omega cos omega t - B omega sin omega t + R/L (A sin omega t + B cos omega t) = U_0/L sin omega t
$

spočítám pro členy se $sin$ a členy s $cos$

$
    A omega cos omega t + R/L B cos omega t & = 0 \
                            A omega + R/L B & = 0 \
                                    A omega & = - R/L B \
                                          A & = - R/(omega L) B \
  - B omega sin omega t + R/L A sin omega t & = U_0/L sin omega t \
$

bla bla bla přeskočíme

$
  A & = (R U_0)/(R^2 + omega^2 L^2) \
  B & = -(U_0 L omega)/(R^2 + omega^2 L^2) \
$

dosadíme

$
  I_p & = (R U_0)/(R^2 + omega^2 L^2) sin omega t -(U_0 L omega)/(R^2 + omega^2 L^2) cos omega t \
$

$
  I(t) = C e^(- R/L t) + U_0/R + (R U_0)/(R^2 + omega^2 L^2) sin omega t -(U_0 L omega)/(R^2 + omega^2 L^2) cos omega t\
$

a pak z počátečních podmínek určím $C$...

#pb()
==== Příklad s vícenásobným kořenem charakteristického polynomu

$
               y & = y(x) \
  y'' - 4y' + 4y & = x^2 \
$

homogenní řešení

$
          y'' - 4y' + 4y & = 0 \
  lambda^2 - 4lambda + 4 & = 0 \
          (lambda - 2)^2 & = 0 \
$

mám jeden dvojnásobný kořen $lambda_(1,2) = 2$

musím řešení zapsat takto
$
  y_H & = (C_1 + X C_2)e^(2 x) \
$

partikulární řešení:

zase hádáme...

$
  y_P & = A x^2 + B x + C \
$

zkusme dosadit a najít $A,B,C$

$
  2A - 4(2 A x + B) + 4(A x^2 + B x + C) = x^2\
$

rovnost dvou polynomů

$
  4 A x^2 & = x^2 \
        A & = 1/4 \
$

$
  - 8 A x + 4 B x & = 0 \
    - 2 x + 4 B x & = 0 \
            4 B x & = 2 x \
              4 B & = 2 \
                B & = 1/2 \
$

$
  2A - 4B + 4 C & = 0 \
  1/2 - 2 + 4 C & = 0 \
            4 C & = 2 - 1/2 \
              C & = 3/8 \
$

a tedy

$
  y_P & = 1/4 x^2 + 1/2 x + 3/8 \
    y & = y_H + y_P \
    y & = (C_1 + x C_2)e^(2 x) + 1/4 x^2 + 1/2 x + 3/8 \
$


==== Příklad 4.
Řešte:

$
  y'' - 6y' + 8y & = e^x + e^(2x) \
$

Vyřešíme homogenní rovnici

$
           y'' - 6y' + 8y & = 0 \
  lambda^2 - 6 lambda + 8 & = 0 \
             lambda_(1,2) & = 2,4 \
$

Dosadíme:

$
  y_H & = a e^(2 x) + b e^(4 x) \
$

Najdeme partikulární řešení

$
  y_P & = A e^x + B x e^(2x)\
  A e^x + B(4 x e^(2x) + 2 e^(2x) + 2e^(2x)) - 6(A e^x + B 2 x e^(2x) + B e^(2x)) + 8 (A e^x + B x e^x) &= e^x + e^(2x)\
  A - 6A + 8A &= 1 => A = 1/3\
  B x e^(2x) (4 - 12 + 8) &= 0\
  B e^(2x) (4 - 6) &= e^(2x)\
  B (4 - 6) &= 1\
  -2 B &= 1 => B = -1/2\
$

Řešení

$
  y & = y_H + y_P \
  y & = a e^(2x) + b e^(4x) + 1/3 e^x - 1/2 x e^(2x) \
$

#pb()
==== Příklad 5.

$
  dtt(x) + 2 gamma dt(x) + omega_0^2 x & = a sin omega t \
$

Vyřeším charakteristický polynom
$
  lambda^2 + 2 gamma lambda + omega_0^2 & = 0 \
                           lambda_(1,2) & = -2gamma plus.minus sqrt(4 gamma^2 - 4 omega_0^2))/2 \
                           lambda_(1,2) & = - gamma plus.minus sqrt(gamma^2 - omega_0^2) \
$

Kmitání pro komplexní kořen? - chci $- Omega^2$

$
  lambda_(1,2) & = - gamma plus.minus sqrt(- Omega^2) \
  lambda_(1,2) & = - gamma plus.minus i Omega \
$

Homogenní řešení
$
  x_H (t) & = C_1 e^(lambda_1 t) + C_2 e^(lambda_2 t) \
$


Partikulární řešení
$
       x_P & = A sin omega t + B cos omega t \
   dt(x_P) & = A omega cos omega t - B omega sin omega t \
  dtt(x_P) & = - A omega^2 sin omega t - B omega^2 cos omega t \
$

A tedy:


$
  x_P &= - A omega^2 sin omega t - B omega^2 cos omega t + 2 gamma(A omega cos omega t - B omega sin omega t) + omega_0^2(A sin omega t + B cos omega t)\
  & = a sin omega t\
  - omega_0^2 B + 2 gamma omega A + omega_0^2 B &= 0\
  - omega_0^2 A - 2 gamma omega B + omega_0^2 A &= a\
$

#pb()
==== Příklad 6. - lineární harmonický oscilátor

$
     gamma & = 0 \
         a & = 0 \
      x(0) & = x_0 \
  dt(x)(0) & = 0 \
$

$
  dtt(x) + omega_0^2 x & = 0 \
                     x & = C_1 e^(i omega_0 t) + C_2 e^(- i omega t) \
$

$
  x_0 & = C_1 + C_2 \
    0 & = i omega_0 C_1 - i omega_0 C_2 \
    0 & = C_1 - C_2 \
  C_1 & = C_2 \
  C_1 & = C_2 = x_0/2 \
$


$
  x & = x_0/2(cos omega_0 t + i sin omega_0 t) + x_0/2(cos (-omega_0 t) + i sin(-omega_0 t)) \
  x & = x_0/2(cos omega_0 t + i sin omega_0 t + cos (-omega_0 t) + i sin(-omega_0 t)) \
  x & = x_0/2(cos omega_0 t + i sin omega_0 t + cos (omega_0 t) - i sin(omega_0 t)) \
  x & = x_0/2(2 cos omega_0 t) \
  x & = x_0 cos omega_0 t \
$

#pb()
== Geometrie a lineární algebra
=== Objekty

$
      bb(a) & = vec(a^1, ..., a^n) \
  bb(alpha) & = mat(alpha_1, ..., alpha_n) \
         AA & = mat(
                A_1^1, ... A^1_n;
                ..., ..., ...;
                A_1^n, ..., A^n_n;
              ) \
$

==== Geometrické vektory
- reprezentace vzhledem k bázi:

$
  ar(a) = sum_(j=1)^n a^j ar(e_j) = sum_(j=1)^n vec(a_1, a_2, ..., a_n) ar(e_j)\
$

kde $vec(a_1, a_2, ..., a_n)$ je aritmetický vektor

==== Matice - Lineární operátory
$
  ar(a) -> ar(b) & = A dot.op ar(a) \
$

chceme linearitu

$
  A dot.op ar(a) + A dot.op ar(b) & = A dot.op (ar(a) + ar(b)) \
                 A dot.op r ar(a) & = r A dot.op ar(a) \
$

$
  bb(b) = AA dot.op bb(a) -> b^j = sum_(i = 1)^n A^j_i a^i\
$

inverzní matice

$
  BB dot.op CC = AA -> BB = AA dot.op CC^(-1)\
$

$exists CC^(-1)...$ - *determinant*

- *Př* - diagonální matice
$
  DD = mat(
    lambda_1, ..., ...;
    ..., ..., ...;
    ..., ..., lambda_n;
  )\
  DD^(-1) = mat(
    lambda_1^(-1), ..., ...;
    ..., ..., ...;
    ..., ..., lambda_n^(-1);
  )\
  forall lambda_i != 0 forall i in 1..n\
$

chceme ověřit jestli máme nenulové prvky na diagonále - vynásobíme

pro diagonální matici je součin prvků na diagonále také její determinant

$
  det DD & = lambda_1 dot.op lambda_2 dot.op ... dot.op lambda_n \
$


$DD^(-1)$ existuje pokud $det DD != 0$\

Vlastnosti

$
  det(AA dot.op BB) & = det AA dot.op det BB
                      det(AA dot.op AA^(-1))     & = det AA dot.op det AA^(-1) \
                  1 & = det AA dot.op 1/(det AA) \
        det AA^(-1) & = 1/(det AA)
$

===== Stopa
Součet prvků na diagonále.

$
  tr AA & = sum_j A_j^j \
$

Vlastnosti

invariantní při cyklické záměně
$
  tr(AA dot.op BB dot.op CC) = tr(CC dot.op AA dot.op BB)
$

linearita
$
  tr(a AA + BB) & = a tr AA + tr BB \
$

===== Determinant diagonální matice

$
  det A & = product_(i=1)^n lambda_i \
$

$
  det (AA BB) = det AA det BB
$

===== Podobné matice
$AA',AA$ jsou *podobné*, pokud můžeme zapsat $AA'=TT AA TT^(-1)$

a tedy
$
  det AA' & = det AA
$

protože
$
  det TT^(-1) & = 1/(det TT) \
$

a
$
  tr AA' & = tr(TT AA TT^(-1)) \
  tr AA' & = tr(TT^(-1) TT AA) \
  tr AA' & = tr(EE AA) \
  tr AA' & = tr AA \
$

#pb()
===== Podobné matice - geometrie
$
       ar(a) & arrow^(ar(e_i)) bb(a) \
  A arrow AA \
$

jiná báze $ar(e_i)'$

chceme změnit reprezentaci $ar(a)$

$
  ar(a) & arrow^(ar(e_i)') bb(a')
$

zapíšu $ar(e_j)$ bázový vektor původní báze jako lineární kombinaci vektorů nové báze

a tedy

$
  ar(a) & = sum a^j ar(e_j) = sum_j sum_i a^j T^i_j ar(e_i)' = sum_i a^i' ar(e_i)' \
$

kde
$
    a_i' & = sum_j a^j T_j^i \
  bb(a') & = TT bb(a) \
$

===== *Operátory*
$
  ar(b) & = A ar(a) \
  bb(b) & = AA bb(a) \
$

jiná báze
$
  bb(b)' & = AA' bb(a)' \
$

a tedy
$
          TT bb(b) & = AA' TT bb(a) \
  TT^(-1) TT bb(b) & = TT^(-1) AA' TT bb(a) \
             bb(b) & = TT^(-1) AA' TT bb(a) \
    TT^(-1) AA' TT & = AA \
               AA' & = TT AA TT^(-1) \
$

===== Determinant operátoru
Determinant a stopa jsou invariantní vůči transformacím báze.

$
  det A & = det AA \
   tr A & = tr AA \
$

#pb()
===== Transpozice a geometrické objekty
$
  ar(a); ar(b); (ar(e_i), ar(e_j)) = delta_(i j); (ar(a), ar(b)) = ar(a) dot.op ar(b)\
$

$
  M^"op" : ar(a) -> ar(c) = M dot.op ar(a)\
$

definuji transponovaný operátor

$
  M^T: (ar(a), M dot.op ar(b)) & = (M^T dot.op ar(a), ar(b)) \
$

sklarární součin
$
  (ar(a), ar(b)) = (sum_i a^i ar(e_i), sum_j b^j ar(e_j)) = sum_(i j) a^i b^j delta_(i j) = sum_i a^i b^i\
$

zpět k transpozici operátoru, proč to platí?

$
    (ar(a), M dot.op ar(b)) & = (ar(a), ar(c)) = sum_(i j) a^i M_j^i b^j = sum_(i j) a^i c^i \
  (M^T dot.op ar(a), ar(b)) & = (ar(d), ar(b)) = sum_(i j) (M^T)^j_i a^i b^i \
$
===== Skalární součin
Je definovaný jeho chováním pro prvky báze.

===== Ortonormální matice
$MM$ zachovává skalární součin

$
  ar(a) dot.op ar(b) = MM ar(a) dot.op MM ar(b) = MM^T MM ar(a) dot.op ar(b)\
  MM^T MM = EE => MM^T = MM^(-1)\
$

#pb()
===== Vlastní čísla a vlastní vektory
zkoumáme, kdy je matice *diagonalizovatelná*

$
  AA & = TT DD TT^(-1) \
$

kde $DD$ je diagonalizovaná $AA$
$
  DD & = mat(
         alpha_i, ..., 0;
         ..., ..., ...;
         0, ..., alpha_n;
       )
$

$
  det AA & = det DD &     = sum_(i=1)^n alpha_i \
   tr AA & = tr DD  & = product_(i=1)^n alpha_i \
$

kde $alpha_i$ jsou *vlastní čísla*

a sloupečky $DD$ jsou tzv. *vlastní vektory*

tedy

$
  mat(
    alpha_i, ..., 0;
    ..., ..., ...;
    0, ..., alpha_n;
  ) dot.op vec(0, ..., 1) = vec(0, ..., alpha_n) = alpha_n vec(0, ..., 1)
$

#definition(title: [vlastní vektor a vlastní číslo])[
  $
      DD ar(a) & = lambda ar(a) \
    DD ar(e_i) & = lambda_i ar(e_i) \
  $
]

jako asi odvození no

$
                                               DD & = TT^(-1) AA TT \
  TT^(-1) AA TT dot.op ar(e_i) = lambda_i ar(e_i) \
       AA TT dot.op ar(e_i) = lambda_i TT ar(e_i) \
                    AA bb(a_i) = lambda_i bb(a_i) \
$

#pb()
===== Funkce matic
Předpokládejme že $A$ je diagnoalizovatelná matice, a $D = diag(lambda_1, lambda_2, ..., lambda_n)$ je matice podobná $A$ s maticemi přechodu $TT$ a $inv(TT)$

$
  F(AA) & = sum_(j=0)^infinity f_j AA^j \
  F(AA) & = sum_(j=0)^infinity f_j (TT DD TT^(-1))^j \
  F(AA) & = sum_(j=0)^infinity f_j TT DD^j TT^(-1) \
  F(AA) & = TT (sum_j f_j DD^j) TT^(-1) = TT F(DD) TT^(-1) \
$

prostě si tu matici vyjádřím vzhledem k jiné bázi kde je tato matice diagonální, umocním a vyjádřím zpátky k původní bázi...

====== Příklad
mějme funkci matic:

$
  F(AA) & = sum_(j=0)^infinity f_j A^j \
        & = sum_(j=0)^infinity f_j TT DD^j inv(TT) \
        & = TT (sum_(j=0)^infinity f_j D^j) inv(TT) \
        & = TT FF(DD) inv(TT) \
$

kde

$
  DD = mat(
    F(lambda_1), , 0;
    , dots.down, ;
    0, , F(lambda_n);
  )
$

co bude

$
  F(AA) bb(a)_1
$

kde $bb(a)_1$ je vlastní vektor?

$
  & F(AA) bb(a)_1 \
  & = TT F(DD) inv(TT) bb(a)_1 \
  & = TT F(DD) inv(TT) TT e_1 \
  & = TT F(lambda_1) e_1 \
  & = F(lambda_1) bb(a)_1 \
$

#pb()
==== Přechod k operátorům(symetrickým operátorům)
- *symetrický operátor* - invariantní vůči transpozici
$
  AA = AA^T
$

pak vlastní vektory $AA$ tvoří ortogonální bázi(docela pochopitelné z geometrické představy o vlastních vektorech)

- *ortogonální báze* - $(a_k, a_l) ~ delta_(k l)$
  - skalární součin úměrný kroneckerovu delta
- *ortogonální bázi* vytvoříme přeškálováním...

===== Funkce operátorů(symetrických) 💀

$
  F(AA) ar(a)_k = F(lambda_k) ar(a)_k
$

např. diferenciální operátor - dává asi derivace idk

mějme obecný vektor $ar(v)$, chceme

$
  & F(AA) ar(v) \
  & = F(AA) sum_k v^k ar(a)_k "kde " ar(a)_k "je vlastní vektor operátoru" \
  & = sum_k v^k F(lambda_k) ar(a)_k \
  & = sum_k w^k ar(a)_k = ar(w) \
$

#pb()
===== Příklady
====== Výpočet obecného členu Fibonacciho posloupnosti
$
  a_n = a_(n-1) + a_(n-2)
$

definujeme:
$
  f_j = vec(a_(j+1), a_j)
$
např.
$
  f_0 = vec(1, 0); sq f_1 = vec(1, 1); sq f_2 = vec(2, 1)
$

chceme nějakou matici $FF$, aby

$
  f_j & = FF f_(j-1) \
   FF & = mat(
          1, 1;
          1, 0
        ) \
  f_j & = FF^2 f_(j-2) \
$

a tedy obecně

$
  f_j & = FF^j f_0 \
$

asi si tedy chceme $FF$ diagonalizovat -> vlastní čísla a vlastní vektory

$FF$ podobné $DD$ kde $DD = mat(
  lambda_1_+, 0;
  0, lambda_2_-
)$

$
  tr DD = lambda_1_+ + lambda_2_- = tr FF = 1
$
a
$
  det DD = lambda_1_+ dot.op lambda_2_- = det FF = -1
$

máme dvě rovnice o dvou neznámých, a tedy
$
  lambda_plus.minus = (1 plus.minus sqrt(5))/2
$

chci vlastní vektory
$
  F bb(a)_+ = lambda_+ bb(a)_+\
  F bb(a)_- = lambda_- bb(a)_-\
$

$
  FF & = TT DD inv(TT) \
  FF & = TT mat(
         (1 + sqrt(5))/2, 0;
         0, (1 - sqrt(5))/2
       ) inv(TT) \
  FF & = matcol(bb(a)_+, bb(a)_-) mat(
         (1 + sqrt(5))/2, 0;
         0, (1 - sqrt(5))/2
       ) inv(matcol(bb(a)_+, bb(a)_-)) \
$

tedy obecně
$
  FF^j & = TT DD^j inv(TT) \
  FF^j & = 1/sqrt(5) mat(
           lambda_+^(j+1) -= lambda_-^(j+1), lambda_+^j - lambda_-^j;
           lambda_+^j - lambda_-^j, lambda_+^(j+1) - lambda_-^(j+1);
         )
$

====== Systém pružin
Mějme $n$ spojených pružin zavěšených mezi pevnými stěnami.
$
  F = -k Delta x\
$

Zkoumáme vychýlení z rovnovážných poloh

$
  dtt(x_k) + omega^2(2x_k - x_(k-1) - x_(k+1))\
$

Přepíšeme do maticové podoby

$
  vec(dtt(x_1), dtt(x_2), dots.v, dtt(x_n)) + omega^2 mat(
    2, -1;
    -1, 2, -1;
    , -1, 2;
    , , , , dots.down
  ) vec(x_1, x_2, dots.v, x_n)
$

máme tedy něco ve formě - vypadá jako LHO

$
  dtt(x) + Omega^2 dot.op x\
$

tedy

$
  XX(t) = cos(Omega t) XX_0 + inv(Omega) sin(Omega t) dot.op v_0\
$

podíváme se vlastní čísla a vlastní vektory $Omega$

$
         Omega m_k & = omega_k m_k \
      F(Omega) m_k & = F(omega_k) m_k \
       Omega^2 m_k & = omega_k^2 m_k \
  cos(Omega t) m_k & = cos(omega_k t) m_k \
$

kde $omega_k$ je tzv. *vlastní frekvence* a $m_k$ je tzv. *vlastní mód*.

Hodí se vyjádřit vstupní parametry vzhledem k bázi tvořené vlastními módy - dostaneme jen superpozici harmonických osciátorů.

$
  x_0 & = sum_k x_0^k m_k \
  v_0 & = sum_k v_0^k m_k \
$

a tedy
$
  XX(t) & = sum_(k) (cos(omega_k t) x_0^k + 1/omega_k sin(omega_k t)v_0^k)m_k
$

#pb()
např. pro $n = 2$

$
                    Omega^2 & = mat(
                                2, -1;
                                -1, 2
                              ) omega^2 \
      omega_+^2 + omega_-^2 & = 4 omega^2 \
      omega_+^2 + omega_-^2 & = 3 omega^4 \
                            & mat(
                                omega_+^2, 0;
                                0, omega_-^2
                              ) \
                  omega_-^2 & = omega^2 \
  Omega^2 m_+ = omega_+ m_+ & -> m_+ = 1/sqrt(2) vec(1, -1) \
                            & -> m_- = 1/sqrt(2) vec(1, 1) \
$

#pb()
==== Rotace

$
  (ar(a), M ar(b)) & = (M^T ar(a), ar(b)) \
$

chci operace které zachovávají skalární součin:

$
  (R ar(a), R ar(b)) & = (ar(a), ar(b)) = (R^T R ar(a), ar(b)) \
        "tedy: " R^T & = inv(R) \
     "a " R^T inv(R) & = E \
$

tedy matice splnňuje následující vztah
$
  sum_i R^(T a)_i R^i_b & = delta_b^a \
$

===== Rotace ve 2 dimenzích
$
            ar(b) & = R_alpha ar(a) \
  R_alpha ar(e)_1 & = cos alpha ar(e)_1 + sin alpha ar(e)_2 \
  R_alpha ar(e)_2 & = -sin alpha ar(e)_1 + cos alpha ar(e)_2 \
          R_alpha & = mat(
                      cos alpha, -sin alpha;
                      sin alpha, cos alpha
                    )
$

aplikována na bázové vektory $e_1 -> e_1'$ a $e_2 -> e_2'$ tvoří otočenou ortonormální bázi

Matice přechodu

$
                  B & = (ar(e)_1, ar(e)_2) \
                  B & = (R_alpha ar(e)_1, R_alpha ar(e)_2) \
  vec(e_1 ', e_2 ') & = mat(
                        cos alpha, sin alpha;
                        -sin alpha, cos alpha
                      ) vec(e_1, e_2)
$

Vlastnosti rotace

$
  R_alpha compose R_beta & = R_(alpha + beta) \
                     R_0 & = E \
$

otočení o malý úhel $dif alpha, R_(dif alpha)$

$
  cos dif alpha & = 1 + sigma(dif alpha^2) \
  sin dif alpha & = dif alpha + sigma(dif alpha^3) \
                \
  R_(dif alpha) & = mat(
                    1, -dif alpha;
                    dif alpha, 1;
                  ) + sigma(dif alpha^2) \
                \
  R_(dif alpha) & = E_2 + dif alpha mat(
                    0, -1;
                    1, 0;
                  ) + sigma(dif alpha^2) \
                \
  R_(dif alpha) & = E_2 + dif alpha cal(E) + dots \
$

#pb()
vlastnosti $cal(E)$

mocniny
$
  cal(E)^2 & = mat(0, -1; 1, 0) dp mat(0, -1; 1, 0) = mat(-1, 0; 0, -1) = -E_2 \
  cal(E)^3 & = - cal(E) \
  cal(E)^4 & = E_2 \
  cal(E)^5 & = cal(E) \
$

stejné chování jako komplexní jednotka $i$!!!

no dobře no, jdeme tu matici narvat do $exp$...

$
  exp(alpha cal(E)) & = E cos alpha + cal(E) sin alpha \
                    & = R_alpha = mat(
                        cos alpha, - sin alpha;
                        sin alpha, cos alpha
                      ) \
$

opravdu:

$
  exp(alpha cal(E)) & = sum_(n=0)^infinity 1/(n!) alpha^n cal(E)^n \
$

sudé mocniny:
$
  exp(alpha cal(E)) & = sum_(k=1)^infinity 1/((2k)!) alpha^(2k) cal(E)^(2k) = cos alpha \
        cal(E)^(2k) & = (-1)^k E_2 \
$

liché mocniny:
$
  exp(alpha cal(E)) & = sum_(k=0)^infinity 1/((2k+1)!) alpha^k cal(E)^k = sin alpha \
      cal(E)^(2k+1) & = (-1)^k cal(E) \
$

Co je $cal(E)$? - otočení o $pi/2$

tedy $R_alpha ar(a) = ar(a) + dif a cal(E) ar(a)$

hesla - Liova grupa, Liova algebra, exponenciální mapa, tečný prostor


#pb()
===== Rotace ve 3D

*antisymetrická matice* - $A^T = - A$

např.

$
  Omega = mat(
    0, -omega_3, omega_2;
    omega_3, 0, -omega_1;
    -omega_2, omega_1, 0
  )
$

nese 3 informace, HMMMM, to taky nese vektor v $RR^3$, tedy přenesu na vektor

$
  Omega & = cal(E)_omega \
  omega & = vec(omega_1, omega_2, omega_3) \
$

$
         bb(b) & = cal(E)_omega bb(a) = mat(
                   -omega_3 a_1 + omega_2 a_3;
                   omega_3 a_1 - omega_1 a_3;
                   -omega_2 a_1 + omega_1 a_2;
                 ) \
  cal(E)_omega & = omega times
$

jiný zápis

$
  b^i & = sum_(k l) epsilon^i_(k l) omega^k a^l \
$

kde $epsilon^i_(k l)$ je tzv. *Levi-Civitův* symbol

$
  epsilon^i_(k l) = cases(
    +1 sq & "sudá permutace "(1,2,3),
    -1 sq & "lichá permutace "(1,2,3),
    0 sq & "není permutace "(1,2,3),
  )
$

př. $b^1$

$
  b^1 = sum_(k l) epsilon^1_(k l) omega^k a^l = epsilon^1_(2 3) omega^2 a^3 + epsilon^1_(3 2)omega^3 a^2 dots
$

Parametrizace rotace ve 3D - osa, úhel

$
  alpha & = dots degree \
  ar(o) & = dots; abs(ar(o)) = 1 \
$

vektor se pohybuje na plášti kužele ..., dalo by se říct že při projekci do vhodné roviny se otačí v rovině

$
  R_(ar(o); alpha) ar(a) & = R_(ar(o); alpha) ar(a_(parallel)) + R_(ar(o); alpha) ar(a_(perp)) = ar(a_(parallel)) + R_(ar(o); alpha) ar(a_(perp))\
  &= ar(a)_parallel + cos(alpha) ar(a)_perp + sin(alpha) ar(o) times ar(a)_perp
$

chceme operaci která nám rozloží vektor na kolou a rovnoběžnou složku k ose...

$
  R_(ar(o); alpha) ar(a) & = [P^parallel_ar(o) + cos(alpha) P^perp_ar(o) + sin(alpha) cal(E)_ar(o)] ar(a) \
$

rotace ve 3D nejsou komutativní...

#pb()

==== Časový vývoj a změna v čase
===== Pro jednu soustavu
- křivka v $RR -> EE^3 <=> X(t)$
- tečný vektor křivky
  $
    ar(v) = (dif X)/(dif t) = lim_(epsilon -> 0) (X(t+epsilon) - X(t))/epsilon
  $
  - klid $equiv$ identifikace bodů v různých časech
- vztažná soustava
  $
    S: & attach(0, tl: S) dots "počátek" \
       & attach(ar(e), tl: S)_(1,2,3) dots "osy - ortonormální" \
  $
- klid vzhledem k soustavě
  $
                (attach(dif, tl: S))/(dif t) attach(0, tl: S) & = 0 \
    (attach(dif, tl: S))/(dif t) attach(ar(e), tl: S)_(1,2,3) & = 0 \
  $

===== Pro dvě soustavy
- máme dvě soustavy $I$ a $N$
  $
                attach(O, tl: I) & = O \
    attach(ar(e), tl: I)_(1,2,3) & = attach(ar(e), tl: I)_(1,2,3) \
                attach(O, tl: N) & = P \
    attach(ar(e), tl: N)_(1,2,3) & = ar(f)_(1,2,3)
  $
- jaký je vztah $I$ a $N$?
- rotace
  $
    ar(f)_i = sum_j ar(e)_j R_i^j
  $
  - ortonormalita
    $
      delta_(i,j) = (ar(f)_i, ar(f)_j) = sum_k R_i^k R_j^l (ar(e)_k, ar(e)_j) = sum_k R_i^k R_j^k = R R^T = bb(1) = E
    $
  - posun
    $
      P = O + ar(R) = O + sum_i X^i ar(e)_i
    $

#pb()
===== Transformace souřadnic
- vektor $ar(a)$ můžeme zapsat:
$
  ar(a) & = sum_i ar(e)_i attach(a, tl: I)^i = sum_j ar(f)_j attach(a, tl: N)^j = sum_(j,i) ar(e)_i R_j^i attach(a, tl: N)^j\
  attach(a, tl: I)^i & = R_j^i attach(a, tl: N)^j \
$

- transformace bodu
$
  X & = O + attach(ar(r), tl: I) = P + attach(ar(r), tl: N) \
  & "kde" \
  attach(ar(r), tl: I) & = ar(R) + attach(ar(r), tl: N) \
  & "tedy" \
  & = O + sum_i ar(e)_i attach(x, tl: I)^j = O + sum_i ar(e)_i X^i + sum_(i,j) ar(e)_i R_j^i attach(x, tl: N)^j
  \
  &"tedy posun a otočení"\
  attach(x, tl: I)^i &= X^i + sum_(i,j) R^i_j attach(x, tl: N)^j\
$

===== Otáčení $N$ vůči $I$
máme vektor $ar(c)$ který je konstantní v $N$, chci popsat změnu v soustavě $I$

$
                             ar(c) & = sum_j attach(c, tl: N)^j ar(f)_j \
  attach(dif, tl: N)/(dif t) ar(c) & = 0 \
                          -> ar(c) & "se mění v I díky rotaci N kolem I" \
  attach(dif, tl: I)/(dif t) ar(c) & = attach(dif, tl: I)/(dif t) (sum_(k,j) ar(e)_k R^k_j attach(c, tl: N)^j) \
                                   & = sum_(k,j) ar(e)_k dt(R^k_j) attach(c, tl: N)^j \
                                   & = sum_(i,j,k) ar(f)_i inv(R)^i_k dt(R^k_j) attach(c, tl: N)^j \
                                   & = sum_(i,j,k) ar(f)_i Omega_j^i attach(c, tl: N)^j \
$

$
    bb(Omega) & = inv(RR) dp dt(RR) \
  bb(Omega)^T & = (inv(RR) dp dt(RR))^T = dt(RR)^T dp inv(RR)^T = - RR^T dp dt(RR) = - bb(Omega) \
$

$bb(Omega)$ je *antisymetrická*

$
  bb(Omega) & = cal(E)_omega = dmat(
                0, -omega^3, omega^2;
                omega^3, 0, -omega^1;
                -omega^2, omega^1, 0
              ) \
            & -> ar(omega) = sum_i ar(f)_i omega^i \
$
#pb()
$
  attach(dif, tl: I)/(dif t) ar(c) = sum_(i,j) ar(f)_i (cal(ar(omega)))_j^i attach(c, tl: N)^j = ar(omega) times ar(c)
$

$
  ar(c)(t + dif t) & = ar(c)(t) + (attach(dif, tl: I) ar(c))/(dif t) dif t = ar(c)(t) + ar(omega) times ar(c) dif t \
$

===== Vzájemně pohybující se soustavy
$N$ vůči $I$
- $P = P(t)$
- $X^i = X^i (t)$
- $ar(f)_i = ar(f)_i (t)$
- $R^i_j = R^i_j (t)$

====== Rychlost posunutí $N$ vůči $I$

$
  ar(V) & = attach(dif, tl: I)/(dif t) P = attach(dif, tl: I)/(dif t) (O + sum_i X^i ar(e)_i) = sum_i dt(X)^i ar(e)_i \
$


$
  attach(ar(v), tl: I) &= (attach(dif, tl: I) X)/(dif t)= (attach(dif, tl: I) attach(ar(r), tl: I))/(dif t) = sum_i attach(dt(x), tl: I)^i ar(e)_i\
  attach(ar(v), tl: N) &= (attach(dif, tl: N) X)/(dif t)= (attach(dif, tl: N) attach(ar(r), tl: N))/(dif t) = sum_i attach(dt(x), tl: N)^i ar(f)_i\
$

====== Derivace obecného vektoru v $N$ vůči $I$

$
  (attach(dif, tl: I) ar(b))/(dif t) & = (attach(dif, tl: I))/(dif t) (sum_i ar(f)_i attach(b, tl: N)^i) = sum_i ar(f)_i attach(dt(b), tl: N)^i + sum_i (attach(dif, tl: I) ar(f)_i)/(dif t) attach(b, tl: N)^i = (attach(dif, tl: N) ar(b))/(dif t) + ar(omega) times ar(b)\
$

*vývoj bodu*

$
  (attach(dif, tl: I) X)/(dif t) =attach(dif, tl: I)/(dif t) (P + attach(ar(r), tl: N)) = ar(V) + attach(ar(v), tl: N) + ar(omega) times attach(ar(r), tl: N)
$

*zrychlení*
$
  attach(ar(a), tl: I) &= (attach(dif, tl: I) attach(ar(v), tl: I))/(dif t) = (attach(dif, tl: I) ar(V))/(dif t) + (attach(d, tl: I) attach(ar(v), tl: N))/(dif t) + attach(dif, tl: I)/(dif t) (ar(omega) times attach(ar(r), tl: N))\
  &= ar(A) + attach(ar(a), tl: N) + 2 ar(omega) times attach(ar(v), tl: N) + ar(alpha) times attach(ar(r), tl: N) + ar(omega) times (ar(omega) times attach(ar(r), tl: N))\
$

Popis v inerciální soustavě
$
  m attach(ar(a), tl: N) = ar(F)^"pravé"
$
Popis v neinerciální soustavě
$
  m attach(ar(a), tl: N) = ar(F)^"pravé" - m(ar(A) + attach(ar(a), tl: N) + 2 ar(omega) times attach(ar(v), tl: N) + ar(alpha) times attach(ar(r), tl: N) + ar(omega) times (ar(omega) times attach(ar(r), tl: N)))
$

#pb()
== Zase Krtouš - pokračujeme
=== Počítáme délku křivky

$
               A & = A(xi) \
  A(xi + dif xi) & = A(xi) + (dif ar(A))/(dif ar(s)) \
           dif s & = abs(dif ar(s)) \
       dif ar(s) & = ar(t) dif xi \
           dif s & = abs(t) dif xi
$

a pak délka křivky

$
  s & = integral dif s = integral_(xi_1)^(xi_2) abs(ar(t)) dif xi
$


==== např. obvod elipsy

$
  x & = a cos psi \
  y & = b sin psi \
$

vypočítáme tečný vektor

$
  t^x & = (dif x)/(dif psi) = - a sin psi \
  t^y & = (dif y)/(dif psi) = b cos psi \
$

a tedy
$
  abs(ar(t)) & = sqrt(a^2 sin^2 psi + b^2 cos^2 psi) = b sqrt(1- (a^2/b^2 -1) sin^2 psi)
$

pak délka elipsy

$
  integral_0^(2pi) abs(ar(t)) dif psi & = integral_0^(2pi) b sqrt(1- (a^2/b^2 -1) sin^2 psi) dif psi
$

jo a tohle nejde vypočítat btw 😁

asi vyjádřeno nějak tabulkově nebo co
$
  = 4 b E(1-a^2/b^2)
$

#pb()

==== spirála

popisujeme v polárních souřadnicích
$
  rho & = rho_0 exp(t/tau) \
  psi & = omega t \
$

pak v kartézských
$
  x & = rho cos phi \
  y & = rho sin phi \
$

$
  v^x & = (dif x)/(dif t) = dt(x) = dt(rho) cos phi + rho dt(cos) phi = 1/tau rho cos phi - omega rho sin phi \
  v^y & = dt(y) = dt(rho) sin phi + rho dt(sin) phi = 1/tau rho sin phi + omega rho cos phi \
$

$
  abs(ar(v)) & = sqrt(rho^2/tau^2 (cos^2 phi + sin^2 phi) + omega^2 rho^2 (sin^2 phi + sin^2 phi))
  &= rho sqrt(tau^(-2) + omega^2)
$

tedy délka:
$
  s & = integral_(-infinity)^t abs(ar(v)) dif t \
    & = sqrt(tau^(-2) + omega^2) rho integral_(-infinity)^t exp(t/tau) dif t \
    & = sqrt(tau^(-2) + omega^2) rho tau [exp(t/tau)]_(-infinity)^t \
    & = sqrt(1 + (omega tau)^2) rho(t) \
$

#pb()
==== Práce
Máme v prostoru silové pole $ar(F)$. Skrz pole vede křivka $A = A(xi)$. Jakou práci $W$ vykonáme na této dráze?

$
  dif W & = ar(F) dp dif ar(s) = ar(F) dp ar(t) dif xi \
$

pak celková práce:

$
  delta W &= integral ar(F) dif ar(s) = integral_(xi_1)^(xi_2) ar(F) dp ar(t) dif xi = integral_(t_1)^(t_2) ar(F) dp ar(v) dif t\
$

v případě že

$
  ar(F) & = ar(nabla) Phi
$

pak

$
  integral ar(F) dif ar(s) &= integral_(xi_1)^(xi_2) (ar(nabla) Phi) dp ar(t) dif xi &= integral_(xi_1)^(xi_2) (dif Phi)/(dif xi) dif xi = [Phi]_(x_2)^(x_1)\
$

#pb()
=== 2D(Plošné) integrálky ✨✨✨
Nejprve parametrizace plochy

*(1.)*
$
  A & = A(xi^1, xi^2)
$

*(2.)*

hledáme ekvipotenciálu $xi = "konst"$

máme tečné vektory $ar(t)_1, ar(t)_2$ ve dvou směrech kde to parametrizuji

tedy normála bude
$
  ar(nu) = (ar(t)_1 times ar(t)_2)/(abs(ar(t)_1 times ar(t)_2)) = (ar(nabla) xi)/(abs(ar(nabla) xi))
$

pro danou normálu chceme elementární ploška kolem normály a víme, že ploška elementárního kosodélníku bude $dif S &= abs(dif ar(s)_1 times dif ar(s)_2)$, kde $dif ar(s)_n = ar(t)_n dif xi^n$

tedy

$
  dif S & = abs(ar(t)_1 times ar(t)_2) dif xi^1 dif xi^2 \
  dif ar(S) & = ar(nu) dif S \
  dif ar(S) & = (ar(t)_1 times ar(t)_2)/(abs(ar(t)_1 times ar(t)_2)) abs(ar(t)_1 times ar(t)_2) dif xi^1 dif xi^2 = (ar(t)_1 times ar(t)_2) dif xi^1 dif xi^2 = dif ar(s)_1 times dif ar(s)_2\
$

a pak tedy integrace funkce na ploše:

$
  integral_S f dif S & = integral.double_"meze integrace" f dp (ar(t)_1 times ar(t)_2) dif xi^1 dif xi^2 \
$

pro "průtok" plochou
$
  integral_S ar(E) dif ar(S) & = integral.double_"meze integrace" ar(E) dp (ar(t)_1 times ar(t)_2) dif xi^1 dif xi^2 \
$

==== Jednodušší případ - ortogonální parametrizace
v každém bodě plochy platí $ar(t)_1 perp ar(t)_2$ a dostávám obdélníčky, tedy

$
  dif S & = dif s_1 dif s_2 = abs(t)_1 abs(t)_2 dif xi^1 dif xi^2 \
$

#pb()

===== např. - Plocha kruhu

$z & = "konst"$, parametrizujeme $rho, phi$, jelikož pracujeme v ortogonálních souřadnicích(lokálně), můžeme zapsat

$
  dif S & = dif s_rho dif s_phi = abs(ar(t)_rho) abs(ar(t)_phi) dif rho dif phi = rho dif rho dif phi \
$
tedy plocha:

$
  S & = integral_0^(rho_0) integral_0^(2pi) rho dif rho dif phi = 2pi integral_0^(rho_0) rho dif rho = (2pi)/2[rho^2]_0^(rho_0) = pi rho_0^2\
$

===== např. - Plocha sféry

$r = "konst"$
$
  dif S & = dif s_theta dif s_phi = abs(ar(t)_1) abs(ar(t)_2) dif theta dif rho = r^2 sin theta dif theta dif phi
$

plocha tedy:

$
  S & = integral_0^(2pi) integral_0^pi r^2 sin theta dif theta dif phi = r^2 2pi integral sin theta dif theta = r^2 2pi [-cos theta]_0^pi = 4pi r_0^2\
$

===== např. - Plocha kužele
$theta &= theta_0 = "konst"$

$
  integral dif S &= integral_0^r_0 integral_0^(2pi) r sin theta_0 dif r dif theta = pi sin theta_0 [r^2]_0^(r_0) = pi r_0^2 sin theta_0\
$

===== např. - Plocha elipsy
$
  x^2/a^2 + y^2/b^2 & = 1 \
                  x & = a cos psi \
                  y & = b sin psi \
$

$
  dif S & = dif x dif y \
$

$
  S & = integral dif S = integral.double dif x dif y = integral_(-a)^a integral_(-sqrt(b(1-x^2/a^2)))^sqrt(1-x^2/a^2) dif y dif x = integral_(-a)^a 2b sqrt(1- x^2/a^2) dif x\
  \
  &"substituce"\
  x/a &= sin alpha\
  (dif x)/a &= cos alpha dif alpha\
  \
  &= 2b integral_(-pi/2)^(pi/2) cos^2 alpha a dif alpha\
  &= 2b integral_(-pi/2)^(pi/2) (1 + cos 2 alpha)/2 a dif alpha = a b [alpha + 1/2 sin 2 alpha]_(-pi/2)^(pi/2) = pi a b\
$

#pb()
nebo také

$
     x & = zeta a cos psi \
     y & = zeta b sin psi \
  zeta & in (0,1) \
   psi & in (0, 2pi)
$

tedy
$
                       dif S & = dif s_zeta dif s_phi = abs(ar(t)_zeta times ar(t)_psi) dif zeta dif psi \
                  ar(t)_zeta & = (dif x)/(dif zeta) ar(e)_y = a cos psi ar(e)_x + b sin psi ar(e)_y \
                   ar(t)_psi & = - zeta a sin psi ar(e)_x + zeta b cos psi ar(e)_y \
  ar(t)_zeta times ar(t)_psi & = dots = a b zeta ar(e)_z \
                       dif S & = a b zeta dif zeta dif psi \
$

$
  S & = integral_0^1 integral_0^(2 pi) a b zeta dif psi dif zeta = 2 pi a b integral_0^1 zeta dif zeta = 2 pi a b [1/2 zeta^2]_0^1 = pi a b
$

#pb()
=== Tenzory i guess

Jednotkový tenzor v kartézských souřadinicích

$
  ts(I) = ar(e)_x ar(e)_x + ar(e)_y ar(e)_y + ar(e)_z ar(e)_z
$

=== Gradient vektorového pole

$
  dif/(dif alpha) ar(A) & = ar(t) dp ar(nabla) ar(A) \
        ar(nabla) ar(a) & = pt(A^i)/pt(x^i) \
$

kde

$
  ar(nabla) (f ar(A)) = (ar(nabla) f) ar(A) + f ar(nabla) ar(A)
$

#pb()
=== Diferenciální operátory
==== Divergence
$
  ar(nabla) dp ar(a) = "div" ar(a) = pt(a)^x/pt(x) +pt(a)^y/pt(y) + pt(a)^z/pt(z) = tr (ar(nabla) ar(a))
$

kde platí:
$
  ar(nabla) dp (ar(A) + ar(B)) & = ar(nabla) dp ar(A) + ar(nabla) dp ar(B) \
        ar(nabla) dp (f ar(A)) & = (ar(nabla) f) dp ar(A) + f ar(nabla) dp ar(A) \
$

př:

$
         ar(nabla) ar(e) & = tr ts(I) = 3 \
    ar(nabla) dp ar(e)_r & = 1/r (tr ts(I) - ar(e)_r dp ar(e)_r) = 2/r \
  ar(nabla) dp ar(e)_rho & = - 1/rho ar(e)_rho dp ar(e)_rho = 0 \
$

př(důležitý):

$
        "máme následující" & "radiální pole:" \
                     ar(E) & = f(r) ar(e)_r \
       "a máme podmínku" 0 & = ar(nabla) dp ar(E) \
  ar(nabla) dp (f ar(e)_r) & = (ar(nabla) f) dp ar(e)_r + f ar(nabla) dp ar(E) \
                           & = f'(r) ar(nabla)_r dp ar(e)_r + f(r) 2/r \
                         0 & = f'(r) + f(r) 2/r \
                    1/f f' & = -2/r \
                    ln(f)' & = -2/r \
                     ln(f) & = -2 ln r + ln k \
                         f & = k/r^2 \
                     ar(E) & = k/r^2 ar(e)_r \
$

#pb()
==== Gaussova-Ostrogradského věta

máme hydrodynamickou představu o vektorovém poli(rychlost $ar(v)$ a hustota $rho$):
$
  ar(E) & = rho ar(v) \
$

chceme průtok normálovou ploškou...

průtok za $dif t$
$
  rho dif V & = rho dif S dif L = rho dif S dif v_perp dif t \
            & = rho ar(v) dp ar(n) dif S dif t = ar(E) dp dif ar(S) dif t \
$

kde tedy $ar(E) dp ar(S)$ je rychlost průtoku skrz plošku $dif ar(S)$

formulace Gaussovy-Ostrogradského věty

#theorem(title: "Gaussova-Ostrogradského")[
  $
    integral_pt(V) ar(E) dif ar(S) = integral_V ar(nabla) dp ar(E) dif V\
  $

  aditivní vůči oblasti - tam kde se dva objemy stýkají je opačná orientace normály a tím pádem se divergence odečte
]

#proof[
  pro důkaz pro velkou oblast stačí důkaz pro nějakou malou oblast a pak díky aditivitě poskládáme...
]

==== Rotace - $ar(nabla) times$

Z vektorového pole vytvoří vektorové pole
$
  ar(nabla) times ar(B) equiv "rot" ar(B) equiv "curl" ar(B)\
$

obecně v kartézských souřadnicích pomocí Levi-Cevitova symbolu...

$
  (ar(nabla) times ar(B))^k & = epsilon^k_(i,j) nabla^i B^j \
  (ar(nabla) times ar(B))^i & = ar(nabla)^2 ar(B)^3 - ar(nabla)^3 ar(B)^2
$


#pb()
#theorem(title: "Stokesova")[
  Cirkulace - máme plošku $S$ ohraničenou křivkou $gamma$.

  Chceme integrovat vektorové pole $ar(B)$ ve směru(podél) $gamma$

  $
    integral_gamma ar(B) dp dif ar(s) & = integral_S (ar(nabla) times ar(B)) dif ar(S) \
  $

  $(ar(nabla) times ar(B)) dp dif ar(S)$ je zdroj rotace - vír

  a tedy cirkulace je něco jako hustota vírů???
]

#proof[
  naser si
]
