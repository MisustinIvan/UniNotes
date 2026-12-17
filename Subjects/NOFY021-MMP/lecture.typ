#import "@preview/cetz:0.5.2"
#import "@preview/cetz-plot:0.1.4": plot
#import "@local/mod:0.1.0": *

#show: boilerplate

#title[Mechanika a molekulová fyzika - přednáška - František Chmelík]
= Úvod do mechaniky
- Zabývá se mechanickým pohybem, změnami velikosti a tvaru těles.
- Axiomatická - např. kinematické veličiny mají vektorovou povahu, Newtonovy zákony...

== Rozdělení
- Kinematika
- popis pohybu bez popisu jeho příčiny
- Dynamika
- zkoumání příčin pohybu

- další rozdělení
- tuhé těleso
- hydromechanika - kapaliny, plyny

- další rozložení - podle aproximace reálného tělesa
- hmotný bod
- soustava hmotných bodů
- tuhé těleso
- kontinua - pohyb i deformace, ale bere látku jako spojité prostředí

- ještě další rozdělení - podle f. zákonů
- klasická mechanika
- relativistická mechanika
- speciální
- obecná
- kvantová mechanika


#pb()
= Klasická mechanika
== Absolutní prostor a souřadnicové systémy
- homogení, izotropní, nezávislý na tělesech v něm. Máme v něm Euklidovskou metriku na měření vzdáleností.

Zavádíme souřadnicovou soustavu vzhledem k nějakému vztažnému tělesu - klasicky zavádíme pravotočivý kartézský systém.

Pak definuji polohu těles jak polohový vektor vzhledem k vztažnému tělesu/počátku souřadnicového systému.

$
  ar(r_a) & = vec(x_a, y_a, z_a) \
$

samotná skalární vzdálenost je pak:
$
  abs(ar(r_a)) & = sqrt(x_a^2 + y_a^2 + z_a^2) \
$

mohu také samozřejmě používat jiné SS
- cylindrické souřadnice
- sférické souřadnice

#important[
  převody mezi nimi a jejich detailnější popis byly probrány na cvičení...
]

== Čas
Klasická mechanika vidí jen jako absolutní veličinu, která udává průběh událostí, dobu trvání etc...

== Látka vs Pole
== Oblast zájmu klasické mechaniky
Normální délky, normální rychlosti, normální hmotnosti a gravitační působení...

#pb()
== Kinematika hmotného bodu
- popis pohybu

#image("./photo_2026-09-30_10-03-12.jpg", width: 20em)

$
  ar(r) & = ar(r) (t) \
$

průměrná rychlost:
$
  accent(v, -) & = (s_2-s_1)/(t_2 - t_1) \
$
okamžitá rychlost jako derivace polohy:
$
  ar(v) & = (d ar(r))/(d t) = dt(ar(r)) \
$
rychlost jako vektor:
$
  ar(v) & = vec(v_x, v_y, v_z) = vec(dt(r_x), dt(r_y), dt(r_z))
$

nebo jinak:
$
    dif ar(r) & = d s dot.op tau_0 \
  norm(tau_0) & = 1 \
            v & = (d s)/(d t) \
  ar(tau_0) v & = (d s ar(tau_0))/(d t) \
            v & = (d ar(r))/(d t) \
$

#pb()
nebo zase jinak:
$
            ar(r) & = x ar(i) + y ar(j) + z ar(k) \
  (d ar(r))/(d t) & = (d x)/(d t) ar(i) + (d y)/(d t) ar(j) + (d z)/(d t) ar(k) \
                  & = v_x ar(i) + v_y ar(j) + v_z ar(k) \
$

velikost rychlosti:
$
  v & = norm(ar(v)) \
$

úhly s osami - *směrové kosiny*

$
  cos alpha & = v_x/v \
   cos beta & = v_y/v \
  cos gamma & = v_z/v \
$

*zrychlení*
- prostě 2. derivace polohy bro

$
  ar(a) = dtt(ar(x))\
$

tečné vs normálové zrychlení
- tečné zrychlení mění velikost rychlosti
- normálové zrychlení mění její směr

$
          ar(a) & = ar(a_t) + ar(a_n) \
        ar(a_t) & = (ar(a) dot.op ar(v))/(norm(ar(v))) dot.op ar(v)/norm(ar(v)) \
        ar(a_n) & = ar(a) - ar(a_t) \
  norm(ar(a_n)) & = v^2/R \
         "kde " & R " je poloměr oskulační kružnice ať to je co to je"
$

#pb()
= Klasifikace pohybů
(přímočarý, křivočarý) $times$ (rovnoměrný, zrychlený)

== Rovnoměrný přímočarý pohyb
$
  x & = x(t) \
  x & = v t + x_0 \
$

== Přímočarý rovnoměrně zrychlený
$
  a & = "konst" \
  x & = 1/2 a t^2 + v_0 t + s_0 \
  v & = a t + v_0 \
  a & = a \
$

== Lineární harmonický pohyb - po přímce
časová závislost polohy je dána goniometrickou funkcí $sin$ nebo $cos$

klasický harmonický oscilátor

$
  x(t) & = A sin(omega t + phi) + x_0 \
  v(t) & = A omega cos(omega t + phi) \
  a(t) & = - A omega^2 sin(omega t + phi) = bold(-omega^2 (x-x_0)) \
$

#important(caption: "nový vzorec!")[$
  a(t) & = -omega^2 (x(t)-x_0)
$]

== Rovnoměrný pohyb po kružnici
$
    x(t) & = R cos(omega t + phi) + x_0 \
    y(t) & = R sin(omega t + phi) + y_0 \
         \
  v_x(t) & = - R omega sin(omega t + phi) \
  v_y(t) & = R omega cos(omega t + phi) \
       v & = omega R \
         \
  a_x(t) & = - R omega^2 cos(omega t + phi) \
  a_y(t) & = - R omega^2 sin(omega t + phi) \
       a & = omega^2 R \
$

== Rovnoměrný pohyb po šroubovici
$
  x(t) & = R cos(omega t + phi) + x_0 \
  y(t) & = R sin(omega t + phi) + y_0 \
  z(t) & = k t + z_0 \
$

== Nerovnoměrný pohyb po kružnici
$
  phi(t) & : RR -> RR \
       x & = R cos phi(t) \
       y & = R sin phi(t) \
$

$
    ar(omega) & = (d ar(phi))/(d t) \
  ar(epsilon) & = (d^2 ar(phi))/(d t) = (d ar(omega))/(d t) \
$

i guess?
$
  ar(v) & = ar(omega) times ar(r) \
$

zrychlení je součet normálového a tečného zrychlení

$
  ar(a) = d/(d t) (ar(omega) times ar(r)) = (d ar(omega))/(d t) times ar(r) + ar(omega) times (d ar(r))/(d t) = ar(epsilon) times ar(r) + ar(omega) times ar(v) = ar(a_t) + ar(a_n)\
$

== Otáčivý souřadnicový systém
mám 2 souřadnicové systémy $S$ a $S'$ které se překrývají, jeden se otáčí kolem osy $z$ druhého s konstantní úhlovou rychlostí. V otáčivém systému mám vektor $r$\

$
   (d ar(r))/(d t) & = ar(v) = ar(omega) times ar(r) \
  (d' ar(r))/(d t) & = 0 \
$
derivace se liší o faktor:
$
  (d ar(r))/(d t) - (d' ar(r))/(d t) & = ar(omega) times ar(r) \
$

obecně $ar(B)$
$
  (d ar(B))/(d t) - (d' ar(B))/(d t) & = ar(omega) times ar(B) \
$

= Dynamika hmotného bodu
Sílu si zavádíme jako příčinu pohybu. Síla má statický(deformační) nebo dynamický(měnící pohybový stav těles/hmotných bodů) účinek.
#image("./photo_2026-10-01_14-12-00.jpg")

- Síla je vektor. super.
- Síla působící na hmotný bod je vektor vázaný na bod.

#pb()
== Tření
Statické vs dynamické(kinetické)

Koeficient statického tření je výrazně vyšší než koeficient kinetického tření.

smykové tření:
$
  F_t = mu F_n\
$

== Moment síly
$
    abs(M) & = F r sin alpha \
  => ar(M) & = ar(r) times ar(F) \
$

Vektor $ar(M)$ je z definice kolmý na rovinu definovanou vektory $ar(r)$ a $ar(F)$, je tedy *totožný s osou rotace*.

= Newtonovy zákony
Klasická(Newtonovská) mechanika je založena na třech zákonech.
== Zákon setrvačnosti
Každé těleso setrvává ve stavu klidu nebo rovnoměrného přímočarého pohybu, není-li vnějšími silami nuceno tento stav změnit.

yap yap yap yap

Bude existovat soustava souřadná, kde se těleso jeví jako v klidu a další soustavy kde se těleso jeví v rovnoměrném přímočarém pohybu. Takové soustavy nazýváme inerciálními vztažnými soustavami.

== Zákon síly
Klasikaaa

$
  ar(a) & = ar(F)/m \
$

$
  ar(p) & = m ar(v) \
$

$
  ar(F) & = (d ar(p))/(d t) \
$

setrvačná hmotnost:
$
        F & = m_1 a_1 \
        F & = m_2 a_2 \
  m_1/m_2 & = a_2/a_1 \
$

== Zákon akce a reakce
Pokud těleso 1 působí na těleso 2 silou, působí také těleso 2 na těleso 1 stejně velkou silou opačného směru.
$
  F_(1,2) & = - F_(2,1\)
$

Tyto síly nemůžeme sčítat, jelikož působí na rozdílná tělesa. Tyto síly také spolu vznikají a zanikají.

== Tíha tělesa
Tíha tělesa je síla kterou tělesa podléhají v gravitačním poli Země.
$
  ar(G) & = m ar(g) \
$

Kde $ar(g)$ je *tíhové zrychlení* - vektor mířící přibližně do středu Země.

$
  m_1/m_2 & = G_1/G_2 \
$

#pb()
= Zákon síly znovu

Pohybová rovnice:
$
  ar(F) & = m ar(a) = m (d^2 ar(r))/(d t^2) \
  m a_x & = m (d^2 x)/(d t^2) = F_x \
  m a_y & = m (d^2 y)/(d t^2) = F_y \
  m a_z & = m (d^2 z)/(d t^2) = F_z \
$

Jsou to očividně *diferenciální rovnice druhého řádu*, dobrý no

Pro obecné řešení potřebuji stanovit *počáteční podmínky*, v tomto případě počáteční polohu a počáteční rychlost.


= Silové působení při relativním pohybu
- Mějme soustavu $S$ a $S'$ která se vůči $S$ pohybuje přímočaře
- tedy $ar(r) = ar(r') + ar(R)$

- z toho plyne
$
  ar(v) & = (d ar(r))/(d t) = (d ar(r'))/(d t) + (d ar(R))/(d t) \
  ar(v) & = ar(v') + ar(u) \
$

kde $ar(u)$ je tzv. *unášivá rychlost* - rychlost soustavy $S'$ vůči $S$

a kde $ar(v)$ je tzv. *absolutní rychlost* a $ar(v')$ je *relativní rychlost*

a také:

$
  ar(a) = ar(a') + ar(a_u)
$

a kde $ar(a)$ je tzv. *absolutní zrychlení* a $ar(a')$ je *relativní zrychlení*

#pb()
== Pro interciální $S'$
$S'$ je inerciální pokud $ar(u) = "konst"$

Transformace souřadnic je tedy Galileova Transformace:
$
  ar(r) = ar(r') + ar(u) t\
$

Derivace zrychlení

$
  (d^2 ar(r))/(d t^2) & = (d^2 ar(r'))/(d t^2) \
$

a tedy:

$
  m ar(a) = m ar(a') = ar(F)\
$

Z toho plyne že Newtonovy zákony jsou vůči galileově transformaci *invariantní*.

== Pro neinerciální $S'$
$S'$ je neinerciální pokud $ar(v_u) != "konst"$ a tedy $ar(a_u) != 0$

$
     ar(a) & = ar(a') + ar(a_u) \
    ar(a') & = ar(a) - ar(a_u) \
  m ar(a') & = m ar(a) - m ar(a_u) \
    ar(F') & = ar(F) + ar(F^*) \
$

kde $ar(F^*) = -m ar(a_u)$ je síla *zdánlivá* nebo také síla *setrvačná*

Vidíme že Newtonovy zákony *neplatí* v neinerciální vztažné soustavě.

=== Příklad 1.
Mějme vozík na kterém je závaží na pružině

Vozík zrychluje se zrychlením $ar(a)$ a tím pádem na pružinu působí síla $m ar(a)$ v inerciální soustavě(pohled zvenčí), což dává smysl...

V soustavě spojené s vozíkem pozorujeme zdánlivou sílu $-m ar(a)$ - pružina se natáhne nebo smrští

#pb()
=== Příklad 2. - v otáčivé soustavě
Mějme soustavu(neinerciální) otáčející se kolem počátku jiné soustavy(inerciální):

Popíšeme zdánlivou sílu/zrychlení(odstředivé):

$S'$ rotuje kolem počátku $S$, tedy $O equiv O'$

$
  ar(v) & = ar(omega) times ar(r) \
  ar(r) & = ar(r') \
  ar(v) & = ar(v') + ar(u) = ar(v') + ar(omega) times ar(r) \
  (d ar(r))/(d t) & = (d 'r)/(d t) + ar(omega) times ar(r) \
  (d ar(v'))/(d t) & = (d 'v')/(d t) + ar(omega) times ar(v') \
  (d ar(v'))/(d t) & = ar(a') + ar(omega) times ar(v') \
  ar(a') & = (d ar(v'))/(d t) - ar(omega) times ar(v') \
  ar(v') & = ar(v) - ar(omega) times ar(r) \
  ar(a') & = d/(d t) (ar(v) - ar(omega) times ar(r)) - ar(omega) times ar(v') \
  ar(a') & = (d ar(v))/(d t) - ar(epsilon) times ar(r)- ar(omega) times ar(v) - ar(omega) times ar(v') \
  ar(F') &= m ar(a') - m(ar(epsilon) times ar(r)) - m ar(a) times (ar(omega) times ar(r)) - 2m ar(omega) times ar(v')\
$

máme tedy 3 zdánlivé síly:

(1)
$
  ar(F^*) = -m ar(epsilon) times ar(r) = - m ar(a_u)\
$

je li úhlová rychlost, tato síla vymizí

(2)
$
  ar(F_o) = -m ar(omega) times (ar(omega) times ar(r))\
$

toto je *odstředivá síla*

(3)
$
  ar(F_c) = - 2m (ar(omega) times ar(v'))
$
toto je *Coriolisova síla* kde $ar(F_c) = 0$ pokud $ar(omega) parallel ar(v')$

#pb()
= Odvozené mechanické veličiny
Práce, energie, hybnost, impulz, moment hybnosti
- zkoumám účinek síly dle dráhy a dle času

== Dráhový účinek síly
$
                                 m ar(a) & = m (d ar(v))/(d t) = ar(F) \/ dot.op d ar(r) \
        m (d ar(r))/(d t) dot.op d ar(v) & = ar(F) d ar(r) \
                  m ar(v) dot.op d ar(v) & = ar(F) d ar(r) \
                                   ar(v) & = v ar(tau_0) \
                    ar(v) dot.op d ar(v) & = v ar(tau_0) dot.op d(v ar(tau_0)) \
                          d(v ar(tau_0)) & = d v ar(tau_0) + v d ar(tau_0) \
                    ar(v) dot.op d ar(v) & = v d v + v^2 ar(tau_0) dot.op d ar(tau_0) \
  bold(m v d v & = ar(F) dot.op d ar(r)) \
$

Integruji idk

mějme $ar(r_1); ar(v_1)$ a $ar(r_2); ar(v_2)$

$
  integral_ar(v_1)^ar(v_2) m v d v & = [1/2 m v^2]_(v_1)^(v_2) = integral_ar(r_1)^ar(r_2) ar(F) dot.op d ar(r) \
     1/2 m (v_2)^2 - 1/2 m (v_1)^2 & = A_(1,2) \
                 E_(k 1) - E_(k 2) & = A_(1,2) = W_(1,2) \
$

A tedy

$
  E_(k 1) - E_(k 2) & = A_(1,2) = integral_ar(r_1)^ar(r_2) ar(F) dot.op d ar(r) \
                d a & = ar(F) d ar(r) \
                d a & = ar(F) ar(tau_0) d s \
                d a & = F d s cos alpha \
$

Z čehož plyne fakt že práci koná jen *tečná* složka síly.

#pb()
== Silová(vektorová) pole
- např. tíhové pole - uvažujeme $ar(G) = m ar(g) = "konst"$

#figure(
  cetz.canvas(length: 1.1cm, {
    import cetz.draw: *

    // Standard right-handed physics orientation:
    // x: right (+u)
    // y: top (+v)
    // z: outwards from page (projected down-left at 225 deg: -u, -v)
    let proj(x, y, z) = (
      x - 0.55 * z,
      y - 0.40 * z,
    )

    let o = proj(0, 0, 0)
    let p1 = proj(1.8, 3.4, 1.2)
    let p2 = proj(5.2, 1.2, 0.6)
    let pm = proj(3.4, 2.3, 0.9)

    // Coordinate Axes
    line(o, proj(6.2, 0, 0), stroke: 0.6pt, mark: (end: ">")) // x-axis
    line(o, proj(0, 4.2, 0), stroke: 0.6pt, mark: (end: ">")) // y-axis
    line(o, proj(0, 0, 2.6), stroke: 0.6pt, mark: (end: ">")) // z-axis

    content(proj(6.4, 0, 0), $x$, anchor: "west")
    content(proj(0, 4.4, 0), $y$, anchor: "south")
    content(proj(0, 0, 2.8), $z$, anchor: "north-east")
    content(o, $O$, anchor: "north-east", padding: 0.1)

    // Projections of points 1 and 2 to the y-axis
    let py1 = proj(0, 3.4, 0)
    let py2 = proj(0, 1.2, 0)
    line(p1, py1, stroke: (dash: "dashed", paint: luma(120), thickness: 0.5pt))
    line(p2, py2, stroke: (dash: "dashed", paint: luma(120), thickness: 0.5pt))
    circle(py1, radius: 0.04, fill: luma(100))
    circle(py2, radius: 0.04, fill: luma(100))
    content(py1, $y_1$, anchor: "east", padding: 0.08)
    content(py2, $y_2$, anchor: "east", padding: 0.08)

    // Position vectors r_1 and r_2
    line(o, p1, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    line(o, p2, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    content(proj(0.9, 1.8, 0.6), $ar(r)_1$, anchor: "south-east", padding: 0.06)
    content(proj(2.6, 0.6, 0.3), $ar(r)_2$, anchor: "north-west", padding: 0.06)

    // Trajectory path (Bézier curve)
    bezier(
      p1,
      p2,
      proj(2.6, 3.0, 1.6),
      proj(4.2, 1.8, 0.4),
      stroke: (paint: black, thickness: 0.9pt),
    )

    // Endpoints 1 and 2
    circle(p1, radius: 0.05, fill: black)
    circle(p2, radius: 0.05, fill: black)
    content(p1, $1$, anchor: "south-east", padding: 0.08)
    content(p2, $2$, anchor: "south-west", padding: 0.08)

    // State point on the trajectory
    circle(pm, radius: 0.05, fill: red.darken(20%))

    // Force vectors at pm:
    // Downward gravity vector G along -y direction
    let g-len = 1.3
    let p-g = proj(3.4, 2.3 - g-len, 0.9)

    // Normalized tangent direction along descending trajectory: ~ (+0.92, -0.38, 0)
    // Angle alpha between -y and tangent vector tau (~ 67 deg)
    let t-len = g-len * 0.40
    let p-gt = proj(3.4 + t-len * 0.92, 2.3 - t-len * 0.38, 0.9)

    // Vector G
    line(pm, p-g, stroke: (paint: red.darken(10%), thickness: 1pt), mark: (end: ">"))
    content(p-g, $ar(G)$, anchor: "north")

    // Tangential vector G_t
    line(pm, p-gt, stroke: (paint: red.darken(10%), thickness: 1pt), mark: (end: ">"))
    content(p-gt, $G cos alpha$, anchor: "west", padding: 0.08)

    // Dotted orthogonal projection from G onto tangent line
    line(p-g, p-gt, stroke: (dash: "dotted", paint: luma(120), thickness: 0.5pt))

    // Angle alpha arc visualization
    let r-arc = 0.45
    arc(
      (pm.at(0), pm.at(1) - r-arc),
      start: -90deg,
      stop: -23deg,
      radius: r-arc,
      stroke: 0.5pt,
    )
    content((pm.at(0) + 0.16, pm.at(1) - 0.32), $alpha$, anchor: "north-west")
  }),
)

Práce v tíhovém poli

$
  A_(1,2) & = - integral_1^2 G d s cos alpha \
          & = -G integral_1^2 d s cos alpha \
          & = - G integral_(y_1)^(y^2) d y \
          & = - G [y]_(y_1)^(y_2) \
          & = G y_1 - G y_2 \
          \
          & = m g y_1 - m g y_2 \
$
#important[$
  & = E_(p 1) - E_(p 2) \
$]

kde *$m g y = E_p$* je potenciální energie

a tedy

$
            A_(1 2) & = E_(p 1) - E_(p 2) = E_(k 2) - E_(k 1) \
  E_(k 1) + E_(p 1) & = E_(k 2) + E_(p 2) = E = "konst" \
$

tedy se v tomto případě zachovává mechanická energie.

#pb()
- Mějme uzavřenou křivku v tomto poli

#import "@preview/cetz:0.5.2"

#figure(
  cetz.canvas(length: 1.1cm, {
    import cetz.draw: *

    // Projection adhering to convention: x -> right, y -> top, z -> outwards (down-left)
    let proj(x, y, z) = (
      x - 0.55 * z,
      y - 0.40 * z,
    )

    let o = proj(0, 0, 0)

    // Points on the closed curve (z = 0 plane)
    let p1 = proj(1.8, 3.6, 0)
    let p2 = proj(4.6, 1.4, 0)

    // Coordinate Axes
    line(o, proj(5.8, 0, 0), stroke: 0.6pt, mark: (end: ">")) // x-axis
    line(o, proj(0, 4.4, 0), stroke: 0.6pt, mark: (end: ">")) // y-axis
    line(o, proj(0, 0, 2.2), stroke: 0.6pt, mark: (end: ">")) // z-axis

    content(proj(6.0, 0, 0), $x$, anchor: "west")
    content(proj(0, 4.6, 0), $y$, anchor: "south")
    content(proj(0, 0, 2.4), $z$, anchor: "north-east")
    content(o, $O$, anchor: "north-east", padding: 0.08)

    // Smooth closed trajectory in the xy-plane passing through states 1 and 2
    catmull(
      p1,
      proj(3.2, 4.1, 0),
      proj(4.8, 3.2, 0),
      p2,
      proj(3.5, 0.8, 0),
      proj(1.5, 1.2, 0),
      proj(1.1, 2.4, 0),
      close: true,
      stroke: (paint: black, thickness: 0.9pt),
    )

    // Projections of points 1 and 2 to the y-axis
    let py1 = proj(0, 3.6, 0)
    let py2 = proj(0, 1.4, 0)

    line(p1, py1, stroke: (dash: "dashed", paint: luma(120), thickness: 0.5pt))
    line(p2, py2, stroke: (dash: "dashed", paint: luma(120), thickness: 0.5pt))

    circle(py1, radius: 0.04, fill: luma(100))
    circle(py2, radius: 0.04, fill: luma(100))

    content(py1, $y_1$, anchor: "east", padding: 0.08)
    content(py2, $y_2$, anchor: "east", padding: 0.08)

    // Endpoints 1 and 2
    circle(p1, radius: 0.05, fill: black)
    circle(p2, radius: 0.05, fill: black)

    content(p1, $1$, anchor: "south-east", padding: 0.08)
    content(p2, $2$, anchor: "north-west", padding: 0.08)
  }),
)

- V tomto poli pak pro pohyb z $1$ do $2$ a pak z $2$ do $1$ platí:

$
  A = A_(1 2) + A_(2 1) = E_(p 1) - E_(p 2) + E_(p 2) - E_(p 1) = bold(0)
$

- z toho plyne důležitá podmínka pro tzv. *konzervativní* silová pole:

#important[$
  integral.cont ar(F) d ar(r) = 0
$]

- tedy integrál síly na uzavřené křivce je roven nule
- a tedy zásadní vlastností konzervativních silových polí je to, že respektují zákon zachování mechanické energie
- opakem konzervativních silových polí jsou pole dissipativní, kde tento zákon neplatí
- např. vlivem třecích sil

== Výkon
- Výkonem označujeme časovou derivaci práce

$
  P = (d A)/(d t) = dt(A) = (ar(F) d ar(r))/(d t) = ar(F) ar(v)
$

a tedy

$
  A = P t
$

#pb()
== Stokesova věta vektorové analýzy
- Silové pole nazýváme konzervativní, jestliže pro něj platí:
$
  integral.cont ar(F) d ar(r) = 0
$

- Silové pole nazýváme dissipativní, jestliže pro něj platí:
$
  integral.cont ar(F) d ar(r) != 0
$

- Tento integrál se dá také zapsat jako:

$
  integral.cont ar(F) d ar(r) = integral.double "rot" ar(F) dot.op d ar(s) = integral.double nabla times ar(F) dot.op d ar(s)\
$

kde

$
  nabla times ar(F) = vec((partial F_z)/(partial y) - (partial F_y)/(partial z), (partial F_x)/(partial z) - (partial F_z)/(partial x), (partial F_y)/(partial x) - (partial F_x)/(partial y))\
  nabla times ar(F) = det mat(
    accent(i, hat), accent(j, hat), accent(k, hat);
    partial/(partial x), partial/(partial y), partial/(partial z);
    F_x, F_y, F_z;
  )\
$

== Intenzita a potenciál silového pole

$
    E_p & = E_p(x,y,z) "    hledáme diferenciál " d E_p \
  d E_p & = (partial E_p)/(partial x) d x + (partial E_p)/(partial y) d y + (partial E_p)/(partial z) d z \
  d E_p & = - d A = - ar(F) dot.op d ar(r) = - (F_x dif x + F_y dif y + F_z d z) \
    F_x & = -(partial E_p)/(partial x) \
    F_y & = -(partial E_p)/(partial y) \
    F_z & = -(partial E_p)/(partial z) \
        \
  ar(F) & =- vec((partial E_p)/(partial y), (partial E_p)/(partial y), (partial E_p)/(partial z)) = - nabla dot.op E_p \
$

#pb()
=== Základní charakteristiky silového pole
- pro porovnání polí zavádíme tzv. *intentzitu*
- síla působící na jednotkovou hmotnost
$
  ar(I) = ar(F)/m "    " [N dot.op k g^-1]
$

- a dále zavádíme tzv. *potenciál*

$
  V & = (E_p)/m "    " [J dot.op k g^-1] \
$

kde

#important[$
  ar(I) & = - nabla dot.op V \
$]

#pb()
== Časový účinek síly
$
  (d ar(p))/(d t) & = ar(F) \/ dot.op d t \
          d ar(p) & = ar(F) d t \
$

#important(caption: "impulz síly")[$
  ar(p_2) - ar(p_1) = integral_(t_1)^(t_2) ar(F) d t = ar(cal(I))
$]

#important()[$
  ar(cal(I)) = ar(F) (t_2 - t_1)
$]

== Moment hybnosti
$
                        m ar(a) & = m (d ar(v))/(d t) = ar(F) \/ times ar(r) \
  m (d ar(v))/(d t) times ar(r) & = ar(F) times ar(r) = ar(M) \
  m d/(d t) (ar(r) times ar(v)) & = d/(d t) (ar(r) times m ar(v)) = d/(d t) (ar(r) times ar(p)) = (d ar(b))/(d t) = ar(M) \
$

- kde $ar(b)$ je moment hybnosti

#important[$
  ar(M) = (d ar(b))/(d t)
$]

#pb()
= Gravitační pole
$
  F = kappa.alt (m_1 m_2)/r^2
$

kde $kappa.alt = (6.6743 plus.minus 0.0002) dot.op 10^(-11) m^3 k inv(g) s^(-2)$

#figure(
  cetz.canvas(length: 1.1cm, {
    import cetz.draw: *

    // Orientation convention: x -> right, y -> top, z -> outwards (down-left)
    let proj(x, y, z) = (
      x - 0.55 * z,
      y - 0.40 * z,
    )

    let o = proj(0, 0, 0)

    // Positions placed in distinct quadrants relative to origin to ensure clear vector separation:
    // m1: high on y, close to xz-plane
    // m2: far along x, low on y, displaced in z
    let p1 = proj(1.2, 4.2, 0.4)
    let p2 = proj(5.4, 1.3, 1.2)

    // Coordinate Axes
    line(o, proj(6.4, 0, 0), stroke: 0.6pt, mark: (end: ">")) // x-axis
    line(o, proj(0, 4.8, 0), stroke: 0.6pt, mark: (end: ">")) // y-axis
    line(o, proj(0, 0, 2.2), stroke: 0.6pt, mark: (end: ">")) // z-axis

    content(proj(6.6, 0, 0), $x$, anchor: "west")
    content(proj(0, 5.0, 0), $y$, anchor: "south")
    content(proj(0, 0, 2.4), $z$, anchor: "north-east")
    content(o, $O$, anchor: "north-east", padding: 0.08)

    // Position vectors r_1 and r_2 (clearly separated)
    line(o, p1, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    line(o, p2, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    content(proj(0.6, 2.1, 0.2), $ar(r)_1$, anchor: "east", padding: 0.08)
    content(proj(2.7, 0.65, 0.6), $ar(r)_2$, anchor: "north", padding: 0.08)

    // Connecting line of interaction (distance r)
    line(p1, p2, stroke: (dash: "dashed", paint: luma(120), thickness: 0.6pt))

    // Distance label r placed centrally along the dashed segment
    let p-mid = proj(3.3, 2.75, 0.8)
    content(p-mid, $r$, anchor: "south-west", padding: 0.08)

    // Relative displacement vector from m1 to m2:
    // delta = (4.2, -2.9, 0.8), length ~ 5.166
    // Unit vector: u ~ (0.813, -0.561, 0.155)
    let f-mag = 1.3
    let f-dx = f-mag * 0.813
    let f-dy = f-mag * (-0.561)
    let f-dz = f-mag * 0.155

    // Gravitational force on m_1 directed toward m_2: F_1
    let p1-f = proj(1.2 + f-dx, 4.2 + f-dy, 0.4 + f-dz)
    line(p1, p1-f, stroke: (paint: red.darken(15%), thickness: 1.1pt), mark: (end: ">"))
    content(p1-f, $ar(F)_1$, anchor: "north-west", padding: 0.08)

    // Gravitational force on m_2 directed toward m_1: F_2 (equal and opposite)
    let p2-f = proj(5.4 - f-dx, 1.3 - f-dy, 1.2 - f-dz)
    line(p2, p2-f, stroke: (paint: red.darken(15%), thickness: 1.1pt), mark: (end: ">"))
    content(p2-f, $ar(F)_2$, anchor: "south-east", padding: 0.08)

    // Masses m_1 and m_2
    circle(p1, radius: 0.09, fill: black)
    circle(p2, radius: 0.13, fill: black)

    content(p1, $m_1$, anchor: "south", padding: 0.12)
    content(p2, $m_2$, anchor: "north-west", padding: 0.12)
  }),
)

#important[$
  F_(2 1) = - kappa.alt (m_1 m_2)/norm(ar(r_2) - ar(r_1))^2 dot.op (ar(r_1) - ar(r_2))/norm(ar(r_2) - ar(r_1))\
  F_(1 2) = - kappa.alt (m_2 m_1)/norm(ar(r_1) - ar(r_2))^2 dot.op (ar(r_2) - ar(r_1))/norm(ar(r_1) - ar(r_2))\
$]

#pb()
#figure(
  cetz.canvas(length: 1.15cm, {
    import cetz.draw: *

    // x: right, y: top, z: outwards (down-left)
    let proj(x, y, z) = (
      x - 0.55 * z,
      y - 0.40 * z,
    )

    let o = proj(0, 0, 0)

    // Axes
    line(o, proj(6.2, 0, 0), stroke: 0.6pt, mark: (end: ">"))
    line(o, proj(0, 5.0, 0), stroke: 0.6pt, mark: (end: ">"))
    line(o, proj(0, 0, 2.2), stroke: 0.6pt, mark: (end: ">"))

    content(proj(6.4, 0, 0), $x$, anchor: "west")
    content(proj(0, 5.2, 0), $y$, anchor: "south")
    content(proj(0, 0, 2.4), $z$, anchor: "north-east")

    // Trajectory defined via cubic Bezier
    // B(t) = (1-t)^3 P0 + 3(1-t)^2 t P1 + 3(1-t) t^2 P2 + t^3 P3
    let p0 = (1.2, 4.4, 0.3)
    let c1 = (2.6, 4.5, 0.4)
    let c2 = (4.6, 3.8, 0.2)
    let p3 = (5.4, 2.2, 0.1)

    // State 1 and State 2 vectors
    let p1-2d = proj(..p0)
    let p2-2d = proj(..p3)

    line(o, p1-2d, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    line(o, p2-2d, stroke: (paint: blue.darken(20%), thickness: 0.9pt), mark: (end: ">"))
    content(proj(0.6, 2.3, 0.15), $ar(r)_1$, anchor: "east", padding: 0.08)
    content(proj(3.0, 1.2, 0.05), $ar(r)_2$, anchor: "north-west", padding: 0.08)

    // Draw trajectory
    bezier(
      p1-2d,
      p2-2d,
      proj(..c1),
      proj(..c2),
      stroke: (paint: black, thickness: 0.9pt),
    )

    // Endpoints
    circle(p1-2d, radius: 0.05, fill: black)
    circle(p2-2d, radius: 0.05, fill: black)
    content(p1-2d, $1$, anchor: "south-east", padding: 0.08)
    content(p2-2d, $2$, anchor: "west", padding: 0.1)

    // Exact evaluation at t = 0.48 so m is guaranteed ON the path
    let t = 0.48
    let omt = 1.0 - t
    let bz(i) = (
      calc.pow(omt, 3) * p0.at(i)
        + 3 * calc.pow(omt, 2) * t * c1.at(i)
        + 3 * omt * calc.pow(t, 2) * c2.at(i)
        + calc.pow(t, 3) * p3.at(i)
    )
    let pm-3d = (bz(0), bz(1), bz(2))
    let pm = proj(..pm-3d)

    // Position vector r(t) to mass m on the path
    line(o, pm, stroke: (dash: "dashed", paint: luma(110), thickness: 0.7pt), mark: (end: ">"))
    content(
      proj(pm-3d.at(0) * 0.55, pm-3d.at(1) * 0.55, pm-3d.at(2) * 0.55),
      $ar(r)$,
      anchor: "south-east",
      padding: 0.06,
    )

    // Gravitational attractive force F pointing directly from m toward origin M
    let r-len = calc.sqrt(calc.pow(pm-3d.at(0), 2) + calc.pow(pm-3d.at(1), 2) + calc.pow(pm-3d.at(2), 2))
    let f-mag = 1.45
    let p-f = proj(
      pm-3d.at(0) - f-mag * (pm-3d.at(0) / r-len),
      pm-3d.at(1) - f-mag * (pm-3d.at(1) / r-len),
      pm-3d.at(2) - f-mag * (pm-3d.at(2) / r-len),
    )
    line(pm, p-f, stroke: (paint: red.darken(15%), thickness: 1.1pt), mark: (end: ">"))
    content(p-f, $ar(F)$, anchor: "east", padding: 0.08)

    // Mass m on trajectory
    circle(pm, radius: 0.08, fill: black)
    content(pm, $m$, anchor: "south-west", padding: 0.1)

    // Central mass M at origin (drawn last so axes don't clip through it awkwardly)
    circle(o, radius: 0.18, fill: gray.darken(40%))
    content(o, $M$, anchor: "north-west", padding: 0.22)
  }),
)

Pro velké(hmotné) těleso v počátku(např. slunce)

$
  ar(I) = ar(F)/m\
  \
  A_(1,2) = integral_ar(r_1)^ar(r_2) m ar(I) d ar(r)\
  A_(1,2) = integral_ar(r_1)^ar(r_2) ar(F) d ar(r)\
  A_(1,2) = integral_ar(r_1)^ar(r_2) - kappa.alt (m M)/norm(ar(r))^2 dot.op ar(r)/norm(r) d ar(r)\
  A_(1,2) = - kappa.alt m M integral_ar(r_1)^ar(r_2) 1 /norm(ar(r))^2 dot.op ar(r)/norm(r) d ar(r)\
  A_(1,2) = - kappa.alt m M integral_(r_1)^(r_2) 1 /r^2 d r\
  A_(1,2) = kappa.alt m M [1/r]_(r_1)^(r_2)\
  A_(1,2) = kappa.alt m M (1/r_2 - 1/r_1)\
$

Tím pádem stanovím nulovou hladinu gravitační potenciální energie $E_p$ do $r = infinity$


#pb()

Práce v gravitačním poli a potenciální energie

$
  E_(p 2) - E_(p 1) = - A_(12) & = -kappa.alt m M (1/r_2 - 1/r_1) \
         - (E_(p 1) - E_(p 2)) & = kappa.alt m M (1/r_1 - 1/r_2) \
                       E_(p 2) & = 0 \
                           r_2 & = infinity \
                           E_p & = -(kappa.alt m M)/r \
$

Potenciál gravitačního pole

$
  V & = E_p/m \
  V & = -(kappa.alt M)/r \
  V & = -(kappa.alt M)/sqrt(x^2 + y^2 + z^2) \
$

A jelikož

$
  ar(F) = - nabla E_p\
  ar(I) = - nabla V\
$

#pb()
= Příklad(moc ne no)
#theorem(title: [Gaussova-Ostrogradského věta])[
  $
    "objem " V " v prostoru ohraničen plochou "S\
    \
    integral.surf ar(F) dot.op d ar(S) = integral.triple nabla dot.op ar(F) d V\
    "kde " nabla dot.op ar(F) "je divergence"\
  $
]

kámo pro gravitační pole nebo tak něco:

$
  integral.surf ar(I) dot.op d ar(S) = -4 pi kappa.alt sum_(i in V) m_i
$

#pb()
= Příklad(asi nějakej co můžeme i vyřešit)
Intenzita gravitačního pole na kulové ploše.

mějme $m; space r;$

$
                                   I & = I(r) \
  integral.surf ar(I) dot.op d ar(S) & = I integral.surf_(ar(S)(V)) d S \
                                     & = 4 pi r^2 I \
$

použiju gaussovu-ostrogradského větu???

$
  4 pi r^2 I & = - 4 pi kappa.alt m \
       r^2 I & = - kappa.alt m \
           I & = - (kappa.alt m)/(r^2) \
$

#pb()
= Příklad(tentokrát prosím ať je to něco normálního)
Mějme homogenní kouli o poloměru $R$, bla bla bla není co počítat - nahradíme hmotným bodem

#pb()
= Příklad(nějaký počítání třeba pls pls?)
Intenzita ve vzdálenosti $r$ od středu homogenní koule kde $r < R$
$
  4 pi r^2 I(r) & = -4 pi kappa.alt (4/3 pi r^3)/(4/3 pi R^3) M \
           I(r) & = - kappa.alt M r/R^3 \
$

= Příklad(Agartha)
Uvnitř intenzita 0

#pb()
= Pohyb v zemském tíhovém poli
$
  - kappa.alt M_z ar(r)/r^3 -> - (kappa.alt M_z ar(r_0))/(R_z)^2
$

a pak 2. newtonův zákon
$
  m ar(g) = - kappa.alt (m M_z)/(R_z)^2 dot.op ar(r_0)\
  g = (kappa.alt M_z)/(R_z)^2 dot.op\
$

== Pohybové rovnice

=== Zrychlení

$
  cancel(m) (dif^2 x)/(dif t^2) & = 0 \
  cancel(m) (dif^2 y)/(dif t^2) & = -g \
  cancel(m) (dif^2 z)/(dif t^2) & = 0 \
$

=== Rychlost

$
  (dif x)/(dif t) & = v_0_x \
  (dif y)/(dif t) & = v_0_y - g t \
  (dif z)/(dif t) & = v_0_z \
$

#pb()
=== Poloha

$
  x & = v_0_x t + x_0 \
  y & = v_0_y t - 1/2 g t^2 + y_0 \
  z & = v_0_z t + z_0 \
$

obecně

$
  ar(r) = ar(r_0) + ar(v_0) t + 1/2 ar(g) t^2\
$

pak pro šikmý vrh

$
  x & = v_0 t cos alpha \
  y & = v_0 t sin alpha \
$

#cetz.canvas({
  import cetz.draw: *

  let ang = 48.37deg

  line((-1, 0), (9.5, 0), mark: (end: ">"), name: "xaxis")
  line((0, -0.5), (0, 3.4), mark: (end: ">"), name: "yaxis")
  content("xaxis.end", [x], anchor: "west", padding: 0.1)
  content("yaxis.end", [y], anchor: "south", padding: 0.1)

  let pts = range(41).map(i => {
    let t = i / 40
    (8 * t, 9 * t - 9 * t * t)
  })
  line(..pts, stroke: blue.darken(20%))

  circle((0, 0), radius: 0.06, fill: black)

  let v0 = (1.66, 1.87)
  line((0, 0), v0, mark: (end: ">"), name: "v0")
  content("v0.end", [$v_0$], anchor: "north-west", padding: 0.1)

  arc((0, 0), start: 0deg, stop: ang, radius: 0.9)
  content((1.05, 0.47), [$alpha$], anchor: "center")

  let P = (6, 1.6875)
  let V = (7.568, 0.805)
  circle(P, radius: 0.05, fill: black)
  line(P, V, mark: (end: ">"), name: "v")
  content("v.end", [$v$], anchor: "east", padding: 0.1)
  line(P, (V.at(0), P.at(1)), stroke: (dash: "dashed", paint: gray))
  line((V.at(0), P.at(1)), V, stroke: (dash: "dashed", paint: gray))
  content((6.8, 1.6875), [$v_x$], anchor: "south", padding: 0.08)
  content((7.65, 1.25), [$v_y$], anchor: "west", padding: 0.08)

  line((6.5, 3.2), (6.5, 2.4), mark: (end: ">"), name: "g")
  content("g.end", [$g$], anchor: "west", padding: 0.12)
})

#pb()
= Keplerovy zákony
#definition(title: [Centrální silové pole])[
  $
    ar(F)(ar(r)) = f(r) dot.op ar(r)/r
  $
]

#claim[
  $ar(M) = 0$   $(dif ar(B))/(dif t) = 0$ tím pádem $ar(B) = "konst."$

  $(dif ar(b))/(dif t) = 0$ tím pádem $ar(b) = "konst."$
]

#proof[
  $ar(M) = ar(r) times ar(F) = ar(r) times f(r) ar(r)/r = 0$


  $
                              ar(I) = ar(b_0) & = "konst." \
    norm(ar(b_0)) = norm(ar(r) times m ar(v)) & = m r v sin alpha \
                                      ar(b_0) & perp ar(r), ar(v) \
                                              & "pohyb je rovinný" \
  $
]

#cetz.canvas({
  import cetz.draw: *

  let ea = 4.8
  let eb = 3.2
  let P = (3.677, 2.057)
  let R = (3.212, 2.378)
  let v-end = (5.556, 0.564)

  let orbit-pts = range(13).map(i => {
    let t = (40 + 5 * i) * calc.pi / 180
    (ea * calc.cos(t), eb * calc.sin(t))
  })
  line(..orbit-pts, name: "orbit")

  circle(P, radius: 0.09, fill: black, stroke: none)

  line((0, 0), P, mark: (end: ">"), name: "r")
  line(P, v-end, mark: (end: ">"), name: "v")
  line(R, P, mark: (end: ">"), name: "dr")

  arc(P, start: -38.5deg, stop: 29.2deg, radius: 1.2, name: "alpha")

  circle((0, 0), radius: 0.18, fill: black, stroke: none)

  content((0, -0.3), [$M$], anchor: "north")
  content("r.mid", [$r$], anchor: "south", padding: 0.15)
  content("v.end", [$v$], anchor: "east", padding: 0.12)
  content((rel: (0.23, 0.33), to: "dr.mid"), [$dif r$], anchor: "south-west", padding: 0.05)
  content((5.15, 1.94), [$alpha$], anchor: "center")
})

$
  dif S = 1/2 norm(ar(r) times dif ar(r)) & = 1/2 r dif r sin alpha \
                    v_p = (dif S)/(dif t) & = 1/2 r v sin alpha = b_0/(2 m) = "konst." \
$

plošná rychlost je konstantní, dává smysl - tedy 2. Keplerův zákon

$
  m (dif^2 r)/(dif t^2) & = - kappa.alt (m M)/(r^2) ar(r) \
$

#pb()
platí ZZME, ZZMH

- pohyb rovinný, použijeme polární souřadnice

$
  x & = R cos phi \
  y & = R sin phi \
$

celková energie:

$
  E & = E_k + E_p = 1/2 m v^2 - kappa.alt (M m)/r \
$

musíme určit vektor rychlosti

$
  (dif x)/(dif t) & = (dif r)/(dif t) cos phi - r sin phi (dif phi)/(dif t) \
  (dif y)/(dif t) & = (dif r)/(dif t) sin phi + r cos phi (dif phi)/(dif t) \
  v^2 & = v_x^2 + v_y^2 \
  v_x^2 & = ((dif r)/(dif t))^2 cos^2 phi - 2 cos phi sin phi r (dif r)/(dif t) (dif phi)/(dif t) + ((dif phi)/(dif t))^2 r^2 sin^2 phi ((dif phi)/(dif t))^2 \
  v_y^2 & = ((dif r)/(dif t))^2 sin^2 phi + 2 cos phi sin phi r (dif r)/(dif t) (dif phi)/(dif t) + ((dif phi)/(dif t))^2 r^2 cos^2 phi ((dif phi)/(dif t))^2\
  v^2 &= ((dif r)/(dif t))^2 + r^2 ((dif phi)/(dif t))^2\
$

a

$
  ar(b_0) = ar(r) times m ar(v) = x m v_y - y m v_x\
  ar(b_0) = m(r cos phi ((dif r)/(dif t) sin phi + r cos phi (dif phi)/(dif t))) - m (r sin phi ((dif r)/(dif t) - r sin phi (dif phi)/(dif t)))\
  ar(b_0) = m r (r cos^2 phi (dif phi)/(dif t) + r sin^2 phi (dif phi)/(dif t))\
  abs(ar(b_0)) = m r^2 (dif phi)/(dif t)\
$

a zpět:

$
                  E & = E_k + E_p = 1/2 m v^2 - kappa.alt (m M)/r \
                    & = 1/2 m (((dif r)/(dif t))^2 + r^2 ((dif phi)/(dif t))^2) - kappa.alt (m M)/r = E_0 \
                    \
                b_0 & = m r^2 (dif phi)/(dif t) \
  (dif phi)/(dif t) & = (b_0)/(m r^2) \
                    \
                  E & = 1/2 m (((dif r)/(dif t))^2 + (b_0^2)/(m^2 r^2) ) - kappa.alt (m M)/r \
                  E & = 1/2 m (((dif r)/(dif t))^2 + (b_0^2)/(m^2 r^2) ) - alpha/r \
                    \
        "kde" alpha & = kappa.alt m M \
$

#pb()
= Kmitavý pohyb
- Nejednodušší lineární harmonický oscilátor
== Netlumený harmonický kmit

$
  F = - k x\
$

je vratná síla

a pohybové rovnice jsou:

$
       m (dif^2 x)/(dif t^2) & = -k x \
  m(dif^2 x)/(dif t^2) + k x & = 0 \
$

lineární diferenciální rovnice s konstantními koeficienty
- odhadneme řešení jako funkci která je nulová po derivaci idk

$
  x = c e^(lambda t)\
$

$
  (dif^2)/(dif t^2) c e^(lambda t) = c e^(lambda t) lambda^2\
$

$
  m c lambda^2 e^(lambda t) + k c e^(lambda t) & = 0 \
                                m lambda^2 + k & = 0 \
                                        lambda & = plus.minus i sqrt(k/m) \
$

$
         y_H(t) & = c_1 e^(t i sqrt(k/m)) + c_2 e^(t -i sqrt(k/m)) \
         y_H(t) & = c_1 (cos(sqrt(k/m) t) + i sin(sqrt(k/m)) t) + c_2 (cos(sqrt(k/m) t) - i sin(sqrt(k/m)t))) \
         y_H(t) & = c_1 cos(sqrt(k/m) t) + c_1 i sin(sqrt(k/m) t) + c_2 cos(sqrt(k/m)t) - c_2 i sin(sqrt(k/m)t) \
         y_H(t) & = (c_1+c_2) cos(sqrt(k/m) t) + i (c_1 - c_2) sin(sqrt(k/m)t) \
      c_1 + c_2 & = A sin alpha \
  i (c_1 - c_2) & = A cos alpha \
         y_H(t) & = A sin alpha cos(sqrt(k/m) t) + A cos alpha sin(sqrt(k/m)t) \
         y_H(t) & = A sin (sqrt(k/m) t + alpha) \
$

#pb()
kde

$
  omega = sqrt(k/m)
$

a $alpha = phi$ je fázový posun(počáteční fáze)

tj.

$
  x(t) & = A sin (sqrt(k/m) t + phi) \
$

#pb()
=== Energie harmonických kmitů
$
              x_0 & = 0 \
             x(t) & = A sin(omega t + phi) \
  (dif x)/(dif t) & = omega A cos(omega t + phi) \
             v(t) & = omega A cos(omega t + phi) \
              E_k & = 1/2 m v^2 \
          E_k (t) & = 1/2 m omega^2 A^2 cos^2(omega t + phi) \
$

$
      E_p & = - A_(0 x) \
  E_p (x) & = - integral_x_0^(x) F d t \
  E_p (x) & = - integral_x_0^(x) - k x dif x \
  E_p (x) & = integral_x_0^(x) k x dif x \
  E_p (x) & = k integral_x_0^(x) x dif x \
  E_p (x) & = k [1/2 x^2]_(x_0)^(x) \
  E_p (x) & = k 1/2 x^2 \
$
#important[$
  E_p (t) & = 1/2 k A^2 sin^2(omega t + phi) \
  E_p (t) & = 1/2 m omega^2 A^2 sin^2(omega t + phi) \
$]

#important[$
  E (t) & = 1/2 m omega^2 A^2 sin^2(omega t + phi) + 1/2 m omega^2 A^2 cos^2(omega t + phi) \
  E (t) & = E_p (t) + E_k (t) \
$]



#cetz.canvas({
  import cetz.draw: *

  let n = 200
  let tmax = 2 * calc.pi
  let amp = 1.5

  let ek-pts = range(n + 1).map(i => {
    let t = tmax * i / n
    (t, amp * calc.cos(t) * calc.cos(t))
  })
  let ep-pts = range(n + 1).map(i => {
    let t = tmax * i / n
    (t, amp * calc.sin(t) * calc.sin(t))
  })

  line((-0.35, 0), (7.0, 0), mark: (end: ">"), name: "xax")
  line((0, -0.35), (0, 2.15), mark: (end: ">"), name: "yax")

  content("xax.end", [$t$], anchor: "north-east", padding: 0.12)
  content("yax.end", [$E$], anchor: "south-east", padding: 0.12)

  for (k, lab) in ((1, [$pi/2$]), (2, [$pi$]), (3, [$3 pi/2$]), (4, [$2 pi$])) {
    let tx = k * calc.pi / 2
    line((tx, 0), (tx, -0.1))
    content((tx, -0.14), lab, anchor: "north", padding: 0.05)
  }

  line((0, amp), (tmax, amp), stroke: (paint: gray, thickness: 1pt, dash: "dashed"), name: "etot")
  content((0, amp), [$E$], anchor: "east", padding: 0.12)

  line(..ek-pts, stroke: (paint: blue.darken(25%), thickness: 1.3pt), name: "ek")
  line(..ep-pts, stroke: (paint: red.darken(20%), thickness: 1.3pt), name: "ep")

  content((calc.pi / 2, amp), [$E_p$], anchor: "north-east", padding: 0.15)
  content((calc.pi, amp), [$E_k$], anchor: "north-east", padding: 0.15)
})


#pb()
== Tlumené harmonické kmity

$
  F_v & = - k_v dot.op v \
  k_v & > 0 \
$

pak pohybová rovnice:
$
                                      m (dif^2 x)/(dif t^2) & = - k x - k_v (dif x)/(dif t) \
                                        (dif^2 x)/(dif t^2) & = - k/m x - k_v/m (dif x)/(dif t) \
        (dif^2 x)/(dif t^2) + k/m x + k_v/m (dif x)/(dif t) & = 0 \
                                                        k/m & = omega_0^2 "frekvence netlumených kmitů" \
                                                      k_v/m & = 2 delta \
  (dif^2 x)/(dif t^2) + 2 delta (dif x)/(dif t) + x omega^2 & = 0 \
                      lambda^2 + 2 delta lambda + omega_0^2 & = 0 "charakteristická rovnice" \
                                               lambda_(1,2) & = (-2 delta plus.minus sqrt(4 delta^2 -4 omega^2))/2 \
                                               lambda_(1,2) & = -delta plus.minus sqrt(delta^2 -omega^2) \
$

máme 3 skupiny řešení...

=== "Velké" tlumení $delta^2 > omega_0^2$

$
             D & = sqrt(delta^2 -omega^2) \
  lambda_(1,2) & = -delta plus.minus D \
          x(t) & = c_1 e^(t(-delta + D)) + c_2 e^(t(-delta - D)) \
$

zjištujeme jestli výchylka může nabýt hodnoty $0$

$
  c_1 e^(t(-delta + D)) + c_2 e^(t(-delta - D)) & = 0 \
                                      e^(2 D t) & = - c_2/c_1 \
$

exponenciála je nezáporná na $D_f$...

#pb()
=== Mezní tlumení $delta^2 = omega_0^2$

$
                             lambda_(1,2) & = -delta \
  c_1 e^(- delta t) + c_2 t e^(- delta t) & = 0 \
              (c_1 + c_2 t) e^(- delta t) & = 0 \
                                  c_1/c_2 & = -t \
$

tedy podmínka:

$
  c_1/c_2 < 0\
$

#cetz.canvas({
  import cetz.draw: *

  let n = 121
  let tmax = 6.0
  let over = range(n).map(i => {
    let t = tmax * i / (n - 1)
    (t, 2 * (-0.5 * calc.exp(-0.4 * t) + 1.5 * calc.exp(-1.6 * t)))
  })
  let crit = range(n).map(i => {
    let t = tmax * i / (n - 1)
    (t, 2 * (1 - 1.5 * t) * calc.exp(-t))
  })

  line((-0.3, 0), (6.7, 0), mark: (end: ">"), name: "tax")
  line((0, -1.2), (0, 2.6), mark: (end: ">"), name: "xax")
  content("tax.end", [$t$], anchor: "north", padding: 0.15)
  content("xax.end", [$x(t)$], anchor: "south-west", padding: 0.15)

  line(..over, stroke: blue.darken(15%))
  line(..crit, stroke: red.darken(15%))

  circle((0.9155, 0), radius: 0.055, fill: blue.darken(15%), stroke: none)
  circle((0.6667, 0), radius: 0.055, fill: red.darken(15%), stroke: none)

  line((3.3, 1.95), (3.9, 1.95), stroke: blue.darken(15%))
  content((4.0, 1.95), text(size: 9pt)[aperiodický \ $delta > omega_0$], anchor: "west")

  line((3.3, 0.95), (3.9, 0.95), stroke: red.darken(15%))
  content((4.0, 0.95), text(size: 9pt)[mezní aperiodický \ $delta = omega_0$], anchor: "west")
})


#pb()

==== Balistická metoda
zkoumáme balistický oscilátor - střílíme do hmoty na závěsu

$
  x & = x_0 = 0 \
  v & = v_0 \
  t & = t_0 \
  v & = v(t) \
$

zderivujeme řešení rovnice podle času

$
  (dif x)/(dif t) & = c_2 e^(-delta t) - delta (c_1 + c_2t)e^(-delta t) \
$

dosadíme počáteční podmínky

$
    0 & = c_1 \
  v_0 & = c_2 - delta c_1 = c_2 \
    x & = v_o t e^(-delta t) \
$

maximální výchylka oscilátoru
$
    0 & = (dif x)/(dif t) = v_0 e^(-delta t) (1 - delta t) \
  t_m & = 1/delta \
  x_m & = v_0/(e delta) \
$

hybnost před rázem je $m_s v_s$

po rázu je $(m_s + m) v_0$

vypočítáme $v_0$ a $x_m$

$
  v_0 & = (m_s v_s)/(m_s + m) \
  x_m & = (m_s v_s)/((m_s + m) e delta) \
  v_s & = (x_m e delta(m_s + m))/m_s \
$

#pb()
=== "Malé tlumení" $delta^2 - omega_0^2 < 0$
$
  lambda_(1,2) & = - delta plus.minus i sqrt(delta^2 - omega_0^2) \
         omega & = sqrt(delta^2 - omega_0^2) \
  lambda_(1,2) & = - delta plus.minus i omega \
          x(t) & = c_1 e^((-delta + i omega)t) + c_1 e^((-delta - i omega)t) \
          x(t) & = e^(-delta t) (c_1 e^(i omega t) + c_2 e^(-i omega t)) \
$

máme zase periodický pohyb, jen úhlová rychlost je menší a výchylka se zmenšuje

$
  x(t) & = A e^(-delta t) sin(omega t + phi) \
$

#cetz.canvas({
  import cetz.draw: *

  let d-val = 0.25
  let w-val = 2
  let amp = 1
  let tmax = 10
  let n = 240

  let curve = range(n + 1).map(i => {
    let t = tmax * i / n
    (t, amp * calc.exp(-d-val * t) * calc.sin(w-val * t))
  })
  let upper = range(n + 1).map(i => {
    let t = tmax * i / n
    (t, amp * calc.exp(-d-val * t))
  })
  let lower = range(n + 1).map(i => {
    let t = tmax * i / n
    (t, -amp * calc.exp(-d-val * t))
  })

  line((-0.4, 0), (10.9, 0), mark: (end: ">"), name: "tax")
  line((0, -1.35), (0, 1.35), mark: (end: ">"), name: "xax")

  content((rel: (0, 0.12), to: "tax.end"), [$t$], anchor: "south", padding: 0.1)
  content((rel: (0.12, 0), to: "xax.end"), [$x(t)$], anchor: "west", padding: 0.1)

  line(..upper, stroke: (paint: blue.darken(20%), dash: "dashed", thickness: 0.6pt))
  line(..lower, stroke: (paint: blue.darken(20%), dash: "dashed", thickness: 0.6pt))

  line(..curve, stroke: blue.darken(25%))

  content((2.4, 0.62), [$A e^(-delta t)$], anchor: "south", padding: 0.1)
  content((7.9, -0.78), [$x(t) = A e^(-delta t) sin(omega t + phi)$], anchor: "north", padding: 0.1)
})

platí:

$
         x_(1m) & = A e^(-delta t_m) sin(omega t_m + phi) \
         x_(2m) & = A e^(-delta (t_m + T)) sin(omega (t_m + T) + phi) \
  x_(1m)/x_(2m) & = e^(delta T) \
          gamma & = ln e^(delta T) = delta T "logaritmický dekrement" \
$

#pb()
== Nucené harmonické kmity

$
            m (dif^2 x)/(dif t^2) + k_v (dif x)/(dif t) + k x & = F_0 sin(Omega t) \
  (dif^2 x)/(dif t^2) + 2 delta (dif x)/(dif t) + omega_0^2 x & = F_0/m sin(Omega t) \
                                                         x(t) & = x_H (t) + x_P (t) \
$

kde

$
  2 delta = k_v/m
$

chceme partikulární řešení ve tvaru $B sin(Omega t + phi)$

homogenní řešení už známe...

$
  x_H (t) & = A e^(-delta t) sin(omega t + alpha) + B sin(Omega t + phi) \
$

přechodové řešení - když první člen ještě má význam

ustálené řešení - první člen je blízký nule

$
  x(t) = B sin(Omega t + phi)
$

přejdeme na komplexní reprezentaci

$
  A sin(omega t + alpha) & = Im A e^(i (omega t + alpha)) \
     F_0/m sin (Omega t) & = F_0/m Im e^(i Omega t) \
   B sin (Omega t + phi) & = B Im e^(i(Omega t + phi)) \
$

a tedy

$
      (dif x)/(dif t) & = i B Omega e^(i Omega t + phi) \
  (dif^2 x)/(dif t^2) & = - B Omega^2 e^(i(Omega t + phi)) \
$

dosadíme do původní rovnice

$
  - B Omega^2 Im e^(i(Omega t + phi)) + i 2 delta B Omega e^(i(Omega t + phi)) + omega_0^2 B e^(i(Omega t + phi)) &= F_0/m e^(i Omega t)\
  B(-Omega^2 + omega_0^2 + i 2 delta Omega) &= F_0/m e^(-i phi)\
  kappa &= (omega_0^2 - Omega^2) + i(2 delta Omega)\
  kappa &= abs(kappa) e^(i beta)\
  abs(kappa) &= sqrt((omega_0^2 - Omega^2)^2 + 4 delta^2 Omega^2)\
  tg(beta) &= (2 delta Omega)/(omega_0^2 - Omega^2)\
  B abs(kappa) e^(i beta) &= F_0/m e^(-i phi)\
  B abs(kappa) &= F_0/m\
  beta &= - phi\
  B &= (F_0/m)/abs(kappa) = (F_0/m)/sqrt((omega_0^2 - Omega^2) + 4 delta^2 Omega^2)\
  tg phi &= - tg beta \
  (-2 delta Omega)/(omega_0^2 - Omega^2) &= (2 delta Omega)/(omega_0^2 - Omega^2)\
$

a tedy

$
  x(t) = (F_0/m)/sqrt((omega_0^2 - Omega^2) + 4 delta^2 Omega^2) sin(Omega t + arctan((2 delta Omega)/(Omega^2 - omega_0^2)))
$

hledáme hodntu maximální hodnotu $B$ - amplituda asi

zderivuji, najdu kde derivace nabývá hodnoty $0$

$
  (dif B)/(dif Omega) = (-F_0/m (-4( omega_0^2 - Omega^2)Omega + 8 delta^2 Omega))/(2((omega_0^2 - Omega^2) + 4 delta^2 Omega^2))^(3/2)
$

$
  (-F_0/m (-4( omega_0^2 - Omega^2)Omega + 8 delta^2 Omega))/(2((omega_0^2 - Omega^2) + 4 delta^2 Omega^2))^(3/2) = 0
$

limitní případy - $Omega = 0, sq Omega = infinity$

$
  -F_0/m (-4( omega_0^2 - Omega^2)Omega + 8 delta^2 Omega) & = 0 \
             -F_0/m (-4( omega_0^2 - Omega^2) + 8 delta^2) & = 0 \
                       4( omega_0^2 - Omega^2) - 8 delta^2 & = 0 \
                       4 omega_0^2 - 4 Omega^2 + 8 delta^2 & = 0 \
                           omega_0^2 - Omega^2 + 2 delta^2 & = 0 \
                                                   Omega^2 & = omega_0^2 - 2 delta^2 \
                                                   omega_0 & > delta sqrt(2) \
$

#cetz.canvas({
  import cetz.draw: *

  let w0 = 1.0
  let xmax = 3.0
  let ymax = 6.0
  let sx = 1.5
  let sy = 0.75
  let eps = 0.00000001

  let amp(d, om) = {
    let a = w0 * w0 - om * om
    1 / calc.sqrt(a * a + 4 * d * d * om * om + eps)
  }

  line((0, 0), (xmax * sx + 0.35, 0), mark: (end: ">"))
  line((0, 0), (0, ymax * sy + 0.35), mark: (end: ">"))
  content((xmax * sx + 0.4, 0), [$Omega$], anchor: "west", padding: 0.05)
  content((0, ymax * sy + 0.4), [$B$], anchor: "south", padding: 0.05)

  for v in (1, 2, 3) {
    line((v * sx, 0), (v * sx, -0.1))
    content((v * sx, -0.12), [#v], anchor: "north", padding: 0.04)
  }

  for v in (1, 2, 3, 4, 5, 6) {
    line((0, v * sy), (-0.1, v * sy))
    content((-0.12, v * sy), [#v], anchor: "east", padding: 0.04)
  }

  line((sx, 0), (sx, ymax * sy), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
  content((sx, ymax * sy + 0.05), [$omega_0$], anchor: "south", padding: 0.05)

  let deltas = (0.0, 0.1, 0.2, 0.35, 0.6)
  let cols = (blue, green, orange, red, purple)

  let build-segments(pts, ylim) = {
    let result = pts.fold((segs: (), cur: (), prev: none), (acc, p) => {
      let prev = acc.prev
      if p.at(1) <= ylim {
        let cur = if prev != none and prev.at(1) > ylim {
          let t = (ylim - prev.at(1)) / (p.at(1) - prev.at(1))
          ((prev.at(0) + t * (p.at(0) - prev.at(0)), ylim),)
        } else {
          acc.cur
        }
        (segs: acc.segs, cur: cur + (p,), prev: p)
      } else {
        if acc.cur.len() > 0 {
          let q = acc.cur.last()
          let cur2 = if q.at(1) < ylim - 0.0001 {
            let t = (ylim - q.at(1)) / (p.at(1) - q.at(1))
            acc.cur + ((q.at(0) + t * (p.at(0) - q.at(0)), ylim),)
          } else {
            acc.cur
          }
          (segs: if cur2.len() > 1 { acc.segs + (cur2,) } else { acc.segs }, cur: (), prev: p)
        } else {
          (segs: acc.segs, cur: (), prev: p)
        }
      }
    })
    if result.cur.len() > 1 { result.segs + (result.cur,) } else { result.segs }
  }

  for (d, col) in deltas.zip(cols) {
    let pts = range(301).map(i => {
      let om = xmax * i / 300
      (om * sx, amp(d, om) * sy)
    })
    for seg in build-segments(pts, ymax * sy) {
      line(..seg, stroke: (paint: col, thickness: 1pt))
    }
    if d > 0 {
      let op = calc.sqrt(calc.max(0, w0 * w0 - 2 * d * d))
      circle((op * sx, amp(d, op) * sy), radius: 0.055, fill: col, stroke: none)
    }
  }

  for (i, (d, col)) in deltas.zip(cols).enumerate() {
    let y = 4.85 - i * 0.42
    let dstr = if d == 0 { "0" } else { str(d) }
    line((5.2, y), (5.7, y), stroke: (paint: col, thickness: 1pt))
    content((5.8, y), [$delta = #dstr$], anchor: "west", padding: 0.05)
  }
})

#pb()
== Princip superpozice
Mějme dvě rovnice...
$
  m (dif^2 x_1)/(dif t^2) + k_v (dif x_1)/(dif t) + k x_1 & = F_1(t) \
  m (dif^2 x_2)/(dif t^2) + k_v (dif x_2)/(dif t) + k x_2 & = F_2(t) \
$

Rovnice sečteme

$
  m dif^2/(dif t^2) (x_1 + x_2) + k_v dif/(dif t) (x_1 + x_2) + k (x_1 + x_2) & = F_1(t) + F_2(t) \
$


== Skládání stejnosměrných kmitů se stejnou frekvencí $omega$

$
  x_1(t) & = A_1 sin(omega t + phi_1) \
  x_2(t) & = A_2 sin(omega t + phi_2) \
$
kde
$
    A_1 & != A_2 \
  phi_1 & != phi_2 \
$

v komplexních číslech - tzv. *fázory* v Gaussově rovině

$
  x_1 -> accent(A_1, hat) (t) sq x_2 -> accent(A_2, hat) (t)
$

#cetz.canvas({
  import cetz.draw: *

  // Parameters
  let len1 = 2.8
  let len2 = 1.9
  let ang1 = 22deg
  let ang2 = 72deg

  // Phasor endpoints
  let p1 = (len1 * calc.cos(ang1), len1 * calc.sin(ang1))
  let p2 = (len2 * calc.cos(ang2), len2 * calc.sin(ang2))
  let ps = (p1.at(0) + p2.at(0), p1.at(1) + p2.at(1))

  // Exact resultant angle
  let angs = calc.atan2(ps.at(0), ps.at(1))

  // Coordinate Axes
  line((-0.5, 0), (4.8, 0), mark: (end: ">", fill: black), stroke: 0.8pt)
  line((0, -0.5), (0, 3.8), mark: (end: ">", fill: black), stroke: 0.8pt)
  content((5.0, 0), [$frak(R)$], anchor: "west")
  content((0, 4.0), [$frak(I)$], anchor: "south")

  // Parallelogram dashed lines
  line(p1, ps, stroke: (paint: gray, dash: "dashed", thickness: 0.75pt))
  line(p2, ps, stroke: (paint: gray, dash: "dashed", thickness: 0.75pt))

  // Phase Arcs centered strictly at (0, 0)
  // anchor: "origin" forces the center of the arc's circle to (0, 0)
  let r1 = 0.9
  let rs = 1.4
  let r2 = 1.9

  arc((0, 0), start: 0deg, stop: ang1, radius: r1, anchor: "origin", stroke: 0.6pt + luma(80))
  arc((0, 0), start: 0deg, stop: angs, radius: rs, anchor: "origin", stroke: 0.6pt + luma(80))
  arc((0, 0), start: 0deg, stop: ang2, radius: r2, anchor: "origin", stroke: 0.6pt + luma(80))

  // Angle labels: placed at the midpoint of each arc
  let l_r1 = r1 + 0.22
  let l_rs = rs + 0.22
  let l_r2 = r2 + 0.22

  content((l_r1 * calc.cos(ang1 * 0.5), l_r1 * calc.sin(ang1 * 0.5)), [$phi.alt_1$], anchor: "center")
  content((l_rs * calc.cos(angs * 0.6), l_rs * calc.sin(angs * 0.6)), [$phi.alt$], anchor: "center")
  content((l_r2 * calc.cos(ang2 * 0.72), l_r2 * calc.sin(ang2 * 0.72)), [$phi.alt_2$], anchor: "center")

  // Phasor Vectors
  line((0, 0), p1, mark: (end: ">", fill: blue.darken(20%)), stroke: 1.3pt + blue.darken(20%))
  line((0, 0), p2, mark: (end: ">", fill: blue.darken(20%)), stroke: 1.3pt + blue.darken(20%))
  line((0, 0), ps, mark: (end: ">", fill: red.darken(20%)), stroke: 1.5pt + red.darken(20%))

  // Phasor Labels
  content((p1.at(0) + 0.15, p1.at(1)), [$hat(A)_1$], anchor: "west")
  content((p2.at(0) - 0.15, p2.at(1) + 0.1), [$hat(A)_2$], anchor: "east")
  content((ps.at(0) + 0.15, ps.at(1) + 0.1), [$hat(A) = hat(A)_1 + hat(A)_2$], anchor: "south-west")
})

$
  A^2 & = A_1^2 + A_2^2 - 2 A_1 A_2 cos(pi (alpha_2 - alpha_1)) \
$

=== Kmity ve fázi

$
  alpha_2 - alpha_1 & = 0 => A = A_1 + A_2 \
$

=== Kmity v protifázi

$
  alpha_2 - alpha_1 & = pi => A = A_1 - A_2 \
$

=== Fáze výsledných kmitů

$
  tg alpha &= ("průmět " accent(A, hat) "na osu y")/("průmět " accent(A, hat) "na osu x") = (A_1 sin alpha_1 + A_2 sin alpha_2)/(A_1 cos alpha_1 + A_2 cos alpha_2)
$

=== Stejnosměrné kmity
$
  x_1 (t) & = A sin(omega_1 t + alpha) \
  x_2 (t) & = A sin(omega_2 t + alpha) \
$

sečtu

$
  sin(Phi) + sin(Psi) & = 2 sin ((Phi + Psi)/2) cos ((Phi - Psi)/2) \
$

a tedy

$
  x = x_1 + x_2 = 2A cos(((omega_1 t - omega_2) t)/2) sin(((omega_1 + omega_2)t)/2 + alpha)
$

vznikají rázy ig

#cetz.canvas({
  import cetz.draw: *

  let t-max = 10
  let n = 400
  let w1 = 3.0
  let w2 = 3.6
  let wm = (w1 + w2) / 2
  let wd = (w1 - w2) / 2

  let amp = 0.8
  let y1 = 5.2
  let y2 = 2.6
  let y3 = -1.4

  let ts = range(n + 1).map(i => t-max * i / n)

  line((0, y1), (t-max + 0.5, y1), stroke: gray)
  line((0, y1 - 1.0), (0, y1 + 1.0), stroke: gray, mark: (end: ">"))
  line(..ts.map(t => (t, y1 + amp * calc.sin(w1 * t))), stroke: blue.darken(20%))
  content((rel: (-0.3, 0), to: (0, y1)), [$x_1 (t)$], anchor: "east")

  line((0, y2), (t-max + 0.5, y2), stroke: gray)
  line((0, y2 - 1.0), (0, y2 + 1.0), stroke: gray, mark: (end: ">"))
  line(..ts.map(t => (t, y2 + amp * calc.sin(w2 * t))), stroke: green.darken(30%))
  content((rel: (-0.3, 0), to: (0, y2)), [$x_2 (t)$], anchor: "east")

  line((0, y3), (t-max + 0.5, y3), stroke: gray)
  line((0, y3 - 2.0), (0, y3 + 2.0), stroke: gray, mark: (end: ">"))
  line(..ts.map(t => (t, y3 + 2 * amp * calc.cos(wd * t))), stroke: (paint: red.darken(20%), dash: "dashed"))
  line(..ts.map(t => (t, y3 - 2 * amp * calc.cos(wd * t))), stroke: (paint: red.darken(20%), dash: "dashed"))
  line(..ts.map(t => (t, y3 + 2 * amp * calc.cos(wd * t) * calc.sin(wm * t))), stroke: blue.darken(20%))
  content((rel: (-0.3, 0), to: (0, y3)), [$x(t) = x_1 + x_2$], anchor: "east")

  content((rel: (0.15, 0.12), to: (0, y3 + 2 * amp)), text(size: 8pt)[obálka], anchor: "south-west")
  content((rel: (0.15, 0.15), to: (t-max, y3)), [$t$], anchor: "south-west")
})

==== Rázy
$
  (omega_1 - omega_2)/2 << (omega_1 + omega_2)/2
$

nechť

$
  a(t) & = 2A sin(((omega_1 - omega_2)t)/2 + alpha) \
$

pak
$
  x(t) & = a(t) sin(((omega_1 + omega_2)t)/2 + alpha) \
$

amplituda se mění s velkou frekvencí

#pb()
== Kmitání ve dvou souřadnicích
mějme
$
  x(t) & = A_1 sin omega t \
  x(t) & = A_2 sin omega (omega t + alpha) \
$

vyjádříme $t$
$
  sin omega t &= x(t)/A_1\
  y(t) & = A_2(sin omega t cos alpha + cos omega t sin alpha)\
  y(t) & = A_2(x(t)/A_1 cos alpha + cos omega t sin alpha)\
  y(t)/A_2 - x(t)/A_1 cos alpha &= cos omega t sin alpha\
  (y(t)/A_2)^2 - 2 y(t)/A_2 x(t)/A_1 cos alpha + (x(t)/A_1 cos alpha)^2 &= (1 - sin^2 omega t)sin^2 alpha\
  (y(t)/A_2)^2 - 2 (x(t) y(t) cos alpha)/(A_1 A_2) + ((x(t)/A_1)^2 cos^2 alpha + (x(t)/A_1)^2 sin^2 alpha) &= sin^2 alpha\
  (y(t)/A_2)^2 - 2 (x(t) y(t) cos alpha)/(A_1 A_2) + (x(t)/A_1)^2 &= sin^2 alpha
$

=> Rovnice pootočené elipsy v kartézských souřadnicích...

#cetz.canvas({
  import cetz.draw: *
  let a-len = 2.4
  let b-len = 1.3
  let ang = 30deg
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let pts = range(73).map(i => {
    let t = 2 * calc.pi * i / 72
    let u = a-len * calc.cos(t)
    let v = b-len * calc.sin(t)
    (u * ca - v * sa, u * sa + v * ca)
  })
  line(..pts, close: true, fill: blue.lighten(88%), stroke: blue.darken(30%))
  line((-3.4, 0), (3.6, 0), mark: (end: ">"), name: "xax")
  line((0, -2.7), (0, 3.0), mark: (end: ">"), name: "yax")
  content("xax.end", [\(x\)], anchor: "south-west", padding: 0.08)
  content("yax.end", [\(y\)], anchor: "south-east", padding: 0.08)
  line((0, 0), (3.3 * ca, 3.3 * sa), stroke: (paint: gray, dash: "dashed"), mark: (end: ">"), name: "xp")
  line((0, 0), (-2.2 * sa, 2.2 * ca), stroke: (paint: gray, dash: "dashed"), mark: (end: ">"), name: "yp")
  content("xp.end", [\(x'\)], anchor: "south-west", padding: 0.08)
  content("yp.end", [\(y'\)], anchor: "south-east", padding: 0.08)
  arc((0, 0), start: 0deg, stop: 30deg, radius: 0.85)
  content((1.12 * calc.cos(15deg), 1.12 * calc.sin(15deg)), [$phi$], anchor: "south-west", padding: 0.05)
  content((1.55 * ca + 0.16, 1.55 * sa - 0.28), [$A_1$], anchor: "north", padding: 0.05)
  content((-0.95 * sa - 0.28, 0.95 * ca - 0.16), [$A_2$], anchor: "east", padding: 0.05)
  circle((0, 0), radius: 0.045, fill: black)
})

nalézt úhel $phi$ který určuje pootočení elipsy je ponecháno jako zábavný domácí úkol pro čtenáře


=== $alpha = 0$\
$
  (y(t)/A_2)^2 - 2 (x(t) y(t) cos alpha)/(A_1 A_2) + (x(t)/A_1)^2 & = sin^2 alpha \
            (y(t)/A_2)^2 - 2 (x(t) y(t))/(A_1 A_2) + (x(t)/A_1)^2 & = 0 \
                                          (y(t)/A_2 - x(t)/A_1)^2 & = 0 \
                                              y(t)/A_2 - x(t)/A_1 & = 0 \
                                                         y(t)/A_2 & = x(t)/A_1 \
                                                             y(t) & = x(t) A_2/A_1 \
$

Rovnice přímky procházející 1. a 3. kvadrantem

=== $alpha = pi/2$
$
  x(t) & = A_1 sin omega t \
  y(t) & = A_2 sin omega t + pi/2 \
       \
  x(t) & = A_1 sin omega t \
  y(t) & = A_2 cos omega t \
$

Pravotočivý pohyb po elipse

=== $alpha = pi$
$
  y(t) & = - x(t) A_2/A_1 \
$

Rovnice přímky procházející 2. a 4. kvadrantem

=== $alpha = 3/2 pi$
$
  x(t) & = A_1 sin omega t \
  y(t) & = A_2 sin omega t + 3/2 pi \
       \
  x(t) & = A_1 sin omega t \
  y(t) & = - A_2 cos omega t \
$

Levotočivý pohyb po elipse

#pb()
== Pro rozdílné frekvence kolmých kmitů
Výsledné kmity jsou omezené obdélníkem daným amplitudami jednotlivých kmitů.

Pokud $omega_1/omega_2 = m/n; sq m,n in ZZ$ dostáváme tzv. Lissajousovy obrazce.

Tvar těchto obrazců závisí hlavně na volbě poměru úhlových frekvencí $omega_1/omega_2$ a fázového posunu $alpha$.

#cetz.canvas({
  import cetz.draw: *
  let amp = 1.0
  let n = 300
  let phases = (0, calc.pi / 4, calc.pi / 2)
  let ratios = ((1, 2), (2, 3))
  let cx = (0, 3.0, 6.0)
  let cy = (0, -3.4)
  for (r, pair) in ratios.enumerate() {
    let (fa, fb) = pair
    for (c, ph) in phases.enumerate() {
      let ox = cx.at(c)
      let oy = cy.at(r)
      let pts = range(n + 1).map(i => {
        let t = 2 * calc.pi * i / n
        (ox + amp * calc.sin(fa * t + ph), oy + amp * calc.sin(fb * t))
      })
      line(..pts, stroke: blue.darken(25%))
    }
  }
  let heads = ([$delta = 0$], [$delta = pi/4$], [$delta = pi/2$])
  for (c, lbl) in heads.enumerate() {
    content((cx.at(c), 1.45), lbl, anchor: "south")
  }
  content((-1.7, cy.at(0)), [$omega_1 \/ omega_2 = 1\/2$], anchor: "east")
  content((-1.7, cy.at(1)), [$omega_1 \/ omega_2 = 2\/3$], anchor: "east")
})


#pb()
= Mechanika soustavy hmotných bodů a tuhého tělesa
== Popis soustavy hmotných bodů a tuhého tělesa
Soustavou hmotných bodů rozumíme $N$ hmotných bodů které mohou mezi sebou interagovat.
Každý bod má tzv. 3 *stupně volnosti* - tj 3 souřadnice, kterými popíšeme jeho polohu $ar(r_i)$.

Rozdělujeme na dva typy:
+ *Volná* soustava hmotných bodů, vektory $ar(r_i)$ jsou na sobě nezávislé - $3N$ stupňů volnosti
+ *Tuhá* soustava hmotných bodů, vzdálenosti $abs(ar(r_i) - ar(r_j))$ jsou konstantní - $6$ *stupňů volnosti* - vybereme $3$ body jejichž polohy svážeme $3$ rovnicemi

Zavedeme pojem *tuhé těleso* - abstrakce reálného tělesa - stejné rozložení hmoty, konstantní geometrie.

Pro tuhé těleso definujeme hustotu $rho = rho(ar(r)) != 0$ jako funkci souřadnic, kde

$
  rho = lim_(V->0) M/V = (dif M)/(dif V)
$

Tuhé těleso má analogicky s tuhou soustavou hmotných bodů $6$ stupňů volnosti - stačí vybrat 3 body v tělese.

Dále definujeme tzv. *hmotný střed* tuhé soustavy hmotných bodů jako *vážený průměr*

#definition(title: "Hmotný střed tuhé soustavy hmotných bodů")[
  $
    ar(r_s) = (sum_(i=1)^N m_i ar(r_i))/(sum_(i=1)^N m_i)
  $
]

Analogicky zobecníme pro tuhé těleso

#definition(title: "Hmotný střed tuhého tělesa")[
  $
    ar(r_s) = (integral_V ar(r) rho(ar(r)) dif V)/(integral_V rho(ar(r)) dif V)
  $
]

#pb()
== Kinematika tuhého tělesa
Už víme, že tuhé těleso má $6$ stupňů volnosti, stanovíme tedy $6$ souřadnic. Zvolíme bod $A; sq ar(r_a) = vec(a_1, a_2, a_3)$, osu procházející tímto bodem $ar(o); sq ar(o) = vec(o_1, o_2, o_3); sq abs(ar(o)) = 1$, kde osu určíme pouze pomocí $2$ souřadnic díky podmínce na jednotkový vektor(přesná orientace osy nás nezajímá, řešíme jen přímku, kterou vymezuje). Posledním údajem je úhel $phi = phi(t)$ určující natočení kolem této osy.

=== Rotace tuhého tělesa kolem pevné osy
Vektor osy $ar(o)$ zůstává časově konstantní, stejně jako souřadnice bodů ležících na ose, tedy jediná časově proměnná souřadnice je úhel $phi = phi(t)$.
$
    omega & = (dif phi)/(dif t) \
  epsilon & = (dif omega)/(dif t) = (dif^2 phi)/(dif t^2) = dtt(phi)
$

=== Rotace tuhého tělesa kolem pevného bodu

Obecnějším pohybem je *rotace tuhého tělesa kolem pevného bodu*, kde se mění i vektor osy $ar(o)$. Ten ale můžeme v každém okamžiku popsat jako rotaci kolem pevné osy. Podle *Eulerovy věty* i v tomto případě:

$
  ar(v) & = ar(omega) times ar(r) \
$

=== Translace tuhého tělesa
Pohyb, při kterém všechny body tuhého tělesa mají stejný vektor rychlosti $ar(v_T)$ nazýváme *posuvným*, nebo *translačním* pohybem. Podle *Chaslesovy věty* lze libovolný pohyb tuhého tělesa vyjádřit jako kombinaci translace a rotace kolem pevéosy. Rychlost libovolného bodu je tedy dána vztahem:

$
  ar(v) = ar(v_T) + ar(omega) times ar(v)
$

== Dynamika tuhého tělesa
=== Princip akce a reakce asi

Součet vnitřních sil a momentů je nulový - nemají vliv na pohyb tuhého tělesa.

$
  sum_N ar(F)^I & = 0 \
  sum_N ar(M)^I & = 0 \
$
=== 1. Impulsová věta

$
              (dif ar(p_i))/(dif t) & = ar(F_i) = ar(F^I_i) + ar(F^E_i) \
  sum_(i=1)^n (dif ar(p_i))/(dif t) & = sum_(i=1)^n ar(F_i) = sum_(i=1)^n ar(F^I_i) + sum_(i=1)^n ar(F^E_i) \
    dif/(dif t) sum_(i=1)^n ar(p_i) & = 0 + sum_(i=1)^n ar(F^E_i) \
$
#important[$
  (dif ar(P))/(dif t) & = ar(F)^E \
$]

jiná formulace

$
  M ar(r_s) & = sum_(i=1)^n m_i ar(r_i) \
  M ar(a_s) & = sum_(i=1)^n m_i (dif^2 ar(r_i))/(dif t^2) \
  M ar(a_s) & = (dif ar(P))/(dif t) \
$
#important[$
  M ar(a_s) & = ar(F)^E \
$]

*Hmotný střed je působištěm tíhových sil - těžiště.*

$
  ar(F)^E & = sum_(i=1)^n m_i ar(g) \
  ar(M)^E & = sum_(i=1)^n ar(r_i) times ar(F_i)^E \
  ar(M)^E & = sum_(i=1)^n m_i ar(r_i) times ar(g) = M ar(r_s) times ar(g) = ar(r_s) times M ar(g) \
$

=== 2. Impulsová věta
$
              (dif ar(b_i))/(dif t) & = ar(M_i) = ar(M_i)^E + ar(M_i)^I \
  sum_(i=1)^n (dif ar(b_i))/(dif t) & = sum_(i=1)^n ar(M_i) = sum_(i=1)^n ar(M_i)^E + sum_(i=1)^n ar(M_i)^I \
  sum_(i=1)^n (dif ar(b_i))/(dif t) & = sum_(i=1)^n ar(M_i)^E \
$
#important[$
  (dif ar(B))/(dif t) & = ar(M)^E \
$]

#pb()
=== Energie soustavy hmotných bodů a tuhého tělesa
Kinetická energie:
$
  E_k = sum_(i=1)^n (m_i v_i^2)/2 = 1/2 sum_(i=1)^n m_i v_i^2
$

Práce:
$
  A_(1,2) & = sum_(i=1)^n integral_(ar(r_i)^1)^(ar(r_i)^2) ar(F_i) dif ar(r_i) \
$

Analogicky platí:
$
  A_(1,2) & = E_(k 2) - E_(k 1)
$

Pro konzervativní síly:
$
  A_(1,2) & = E_(p 1) - E_(p 2)
$

A tedy *ZZME*:
#corollary[
  $
    E_(k 1) + E_(p 1) = E_(k 2) + E_(p 2)
  $
]

#theorem(title: [Königova věta])[
  $
    E_k = 1/2 M v_s^2 + 1/2 sum_(i=1)^n m_i v_(i s)^2
  $
]

#proof[
  $
    ar(v_i) & = ar(v_s) + ar(v)_(i s) \
        E_k & = 1/2 sum_(i=1)^n m_i (ar(v)_s + ar(v)_(i s)) dot.op (ar(v)_s + ar(v)_(i s)) \
            & = 1/2 sum_(i=1)^n m_i (ar(v)_s^2 + 2 ar(v) dot.op ar(v)_(i s) + ar(v)_(i s)^2) \
            & = 1/2 M ar(v)_s^2 + 0 + 1/2 sum_(i=1)^n m_i ar(v)_(i s)^2 \
            & = 1/2 M ar(v)_s^2 + 1/2 sum_(i=1)^n m_i ar(v)_(i s)^2 \
  $
]

pro translační pohyb:

#important[$
  E_k & = 1/2 sum_(i=1)^n m_i ar(v)_i^2 = 1/2 M ar(v)_s^2 \
$]

#pb()
pro rotaci kolem pevné osy:
$
  E_k & = 1/2 sum_(i=1)^n m_i ar(v)_i^2 = 1/2 sum_(i=1) m_i ar(r)_i^2 omega^2 = 1/2 omega^2 sum_(i=1)^n m_i ar(r)_i^2 \
$
#important[$
  E_k & = 1/2 omega^2 J \
$]

kde $J$ je moment setrvačnosti
#important[$
  J & = sum_(i=1)^n m_i ar(r)_i^2 \
$]

A obecně tedy podle *Chaslesovy věty*:
$
  E_k & = 1/2 M ar(v)_T^2 + 1/2 J_0 omega^2
$

kde $J_0$ moment setrvačnosti je vůči těžišťové ose

==== Výpočet momentu setrvačnosti tuhého tělesa
$
  J_0 & = integral_m r^2 dif m \
$

pro osu $z$

$
  J & = integral_V (x^2 + y^2) rho dif V \
$

$
  J & = M R^2 \
  R & = sqrt(J/M)
$

kde $R$ je tzv. *gyrační poloměr* tělesa k dané ose

pro $a$ vzdálenost libovolné osy od těžišťové osy

$
  J & = integral (a+x)^2 + y^2 dif m = integral a^2 + a x + r^2 dif m
      J             & = a^2 integral d_m + integral r^2 d_m \
  J & = a^2 M + J_0 \
$

#definition(title: "Steinerova věta")[$
  J & = a^2 M + J_0 \
$]

#pb()
==== Moment setrvačnosti příklady
===== 1.
#cetz.canvas({
  import cetz.draw: *

  // the rod
  rect((0, -0.2), (6, 0.2), fill: blue.lighten(80%), stroke: blue.darken(30%), name: "rod")

  // rotation axis through the end of the rod, perpendicular to it
  line((0, -1.3), (0, 1.5), stroke: (dash: "dashed"), name: "axis")
  circle((0, 0), radius: 0.07, fill: black)

  // sense of rotation
  arc((1, 0), start: 20deg, stop: 160deg, radius: 1, mark: (end: ">"))

  // length dimension
  line((0, -0.9), (6, -0.9), mark: (start: ">", end: ">"), name: "dim")
  line((6, -0.9), (6, -0.25), stroke: (dash: "dotted"))

  content("dim.mid", [$l$], anchor: "south", padding: 0.1)
  content((3, 0.25), [$m, rho$], anchor: "south", padding: 0.05)
  content((0, 1.5), [osa $z$], anchor: "south", padding: 0.1)
  content((1, 1), [$omega$], anchor: "south-west", padding: 0.05)
})

homogenní tyč délky $l$, hmotnosti $m$ a lineární hustotou $rho = m/l$

osa v krajním bodě
$
  dif J & = x^2 dif m \
  dif J & = x^2 rho dif x \
  dif J & = x^2 m/l dif x \
      J & = integral_0^l x^2 m/l dif x \
      J & = m/l integral_0^l x^2 dif x \
      J & = m/l [x^3/3]_0^x \
      J & = m/l l^3/3 \
      J & = 1/3 m l^2 \
$
těžišťová osa
$
  J_0 & = 1/m [x^3/3]_(-l/2)^(l/2) \
  J_0 & = 1/12 m l^2 \
$
podle Steinerovy věty v krajním bodě
$
  J & = 1/12 m l^2 + m l^2 1/4 \
  J & = 1/3 m l^2 \
$

#pb()
===== 2.
Moment setrvačnosti tenkého homogenního kotouče vůči ose $z$

$M; sq R; rho = M/(pi R^2)$

$
  J_0 & = integral (x^2 + y^2) rho dif S \
$

rozdělíme na tenké prstence tloušťky $dif r; sq r in chevron 0, R chevron.r$

$
  dif S & = 2 pi r dif r \
        \
        \
    J_0 & = 2 M/R^2 [r^4/4]_0^R = 1/2 M R^2 \
        \
        \
        \
    J_0 & = 2 M/R^2 [r^4/4]_0^R = 1/2 M R^2 \
$

stejný výsledek pro homogenní válec

===== 3.
2D integrál

$
  J = integral (x^2 + y^2) M/(pi R^2) dif x dif y\
$

použijeme polární souřadnice

$
  x & = r cos phi \
  y & = r sin phi \
$

#theorem(title: [Věta o substituci])[
  $
    dif x dif y & = cal(J) dif phi dif r \
         cal(J) & = det mat(
                    (partial x)/(partial r), (partial x)/(partial phi);
                    (partial y)/(partial r), (partial y)/(partial phi)
                  ) = r cos^2 phi + r sin^2 phi = r \
  $
]

kde $cal(J)$ je tzv. *Jacobiho determinant*

a tedy podle *Fubiniovy věty* pro dvojitý integrál
$
  J & = integral_0^R integral_0^(2pi) r^2 M/(pi R^2) r dif r dif phi \
  J & = M/(pi R^2) integral_0^R r^3 dif r dot.op integral_0^(2 pi) dif phi \
  J & = M/(pi R^2) dot.op R^4/4 dot.op 2 pi = 1/2 M R^2 \
$

#pb()
===== Fubiniova věta pro dvojitý integrál
#theorem(title: "Fubiniova věta pro dvojitý integrál")[
  Mějme funkci 2 proměnných $f(x,y); sq f: RR^2 -> RR$ pro kterou platí:

  $f(x,y) >=0$ na intervalu $X times Y$ kde integrujeme, potom

  $
    integral_X integral_Y f(x,y) dif (x,y) = integral_X (integral_Y f(x,y) dif y) dif x = integral_Y (integral_X f(x,y) dif x) dif y\
  $
]

#pb()
===== 3.
Homogenní koule

$M; sq R; sq rho = M/(4/3 pi R^3) = (3M)/(4 pi R^3)$

ve sférických souřadnicích

$
  x & = r cos phi sin theta \
  y & = r cos phi cos theta \
  z & = r cos phi \
$

Jacobiho determinant

$
  cal(J) & = det mat(
             (partial x)/(partial r), (partial x)/(partial phi), (partial x)/(partial theta);
             (partial y)/(partial r), (partial y)/(partial phi), (partial y)/(partial theta);
             (partial z)/(partial r), (partial z)/(partial phi), (partial z)/(partial theta);
           ) = r^2 sin theta \
$

a tedy

$
  dif x dif y dif z & = r^2 sin theta dif r dif phi dif theta \
          x^2 + y^2 & = r^2 sin^2 theta \
$

zapíšeme tedy integrál

$
  J &= integral_0^R integral_0^(2pi) integral_0^(pi) r^2 sin^2 theta (3M)/(4pi R^3) r^2sin 2 theta dif r dif phi dif theta\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) dot.op integral_0^pi sin^3 theta dif theta\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) dot.op integral_0^pi sin theta (1- cos^2 theta) dif theta\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) dot.op integral_0^pi sin theta dif theta - integral_0^pi sin theta cos^2 theta dif theta\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) dot.op ([-cos theta]_0^pi + [(cos^3 theta)/3]_0^pi)\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) dot.op (1 + 1 - 1/3 - 1/3)\
  J &=(3M)/(4pi R^3)[r^5/5]_0^R [phi]_0^(2 pi) 4/3\
  J &= 2/5 M R^2\
$

#pb()
== Statika - hodnocení sil působících na tuhé těleso
#cetz.canvas({
  import cetz.draw: *

  let body-pts = range(61).map(i => {
    let ang = 2 * calc.pi * i / 60
    let rad = 2.6 + 0.35 * calc.cos(2 * ang) - 0.25 * calc.sin(3 * ang) + 0.15 * calc.cos(5 * ang)
    (1.3 * rad * calc.cos(ang), 0.9 * rad * calc.sin(ang))
  })
  line(..body-pts, close: true, fill: blue.lighten(85%), stroke: blue.darken(40%))
  content((-2.0, -1.3), [těleso], anchor: "north")

  let pt-t = (0, 0)
  let pt-q = (0.72, 0.96)
  let pt-p = (2.32, -0.24)
  let pt-p-prime = (-0.88, 2.16)
  let ray-start = (-2.48, 3.36)
  let ray-end = (4.72, -2.04)

  line(ray-start, ray-end, stroke: (dash: "dashed", paint: gray.darken(40%)), name: "ray")
  content("ray.start", [paprsek síly], anchor: "south-west", padding: 0.15)

  let s = 0.25
  let r1 = (pt-q.at(0) - 0.6 * s, pt-q.at(1) - 0.8 * s)
  let r2 = (r1.at(0) + 0.8 * s, r1.at(1) - 0.6 * s)
  let r3 = (pt-q.at(0) + 0.8 * s, pt-q.at(1) - 0.6 * s)
  line(r1, r2, r3, stroke: gray.darken(50%))

  line(pt-t, pt-q, stroke: (dash: "dotted", paint: black), name: "arm")
  content("arm.mid", [$d$], anchor: "south-east", padding: 0.08)

  line(pt-t, pt-p, mark: (end: ">"), stroke: gray.darken(30%), name: "r-vec")
  content("r-vec.mid", [$bold(r)$], anchor: "north", padding: 0.15)

  let f-end = (rel: (1.6, -1.2), to: pt-p)
  line(pt-p, f-end, mark: (end: ">"), stroke: 1.4pt + black, name: "F1")
  content("F1.end", [$bold(F)$], anchor: "south-west", padding: 0.1)

  let f-prime-end = (rel: (1.6, -1.2), to: pt-p-prime)
  line(pt-p-prime, f-prime-end, mark: (end: ">"), stroke: (paint: blue.darken(30%), dash: "solid"), name: "F2")
  content("F2.mid", [$bold(F)′$], anchor: "south-west", padding: 0.1)

  circle(pt-t, radius: 0.08, fill: black, name: "T")
  content("T.south-west", [$T$], anchor: "north-east", padding: 0.1)

  circle(pt-p, radius: 0.07, fill: black, name: "P")
  content("P.south-west", [$A$], anchor: "north-east", padding: 0.1)

  circle(pt-p-prime, radius: 0.07, fill: blue.darken(30%), stroke: blue.darken(30%), name: "P2")
  content("P2.south-west", [$A′$], anchor: "north-east", padding: 0.1)
})

Mějme šišku a sílu působící na šišku. K síle si zavedeme tzv. *paprsek síly*, směr, kterým síla působí. Působení síly se nemění když ji posouvám po paprsku(silové působení i moment)

#cetz.canvas({
  import cetz.draw: *
  let body-pts = range(61).map(i => {
    let ang = 2 * calc.pi * i / 60
    let rad = 2.5 + 0.3 * calc.cos(2 * ang) - 0.25 * calc.sin(3 * ang) + 0.12 * calc.cos(5 * ang)
    (1.3 * rad * calc.cos(ang), 0.9 * rad * calc.sin(ang) - 0.8)
  })
  line(..body-pts, close: true, fill: blue.lighten(85%), stroke: blue.darken(40%))
  content((-2.3, -2.5), [těleso], anchor: "north")
  let pt-p = (0, 1.5)
  let pt-a1 = (-1.6, -0.5)
  let pt-a2 = (1.6, -0.5)
  let v1 = (0.8, 1.0)
  let v2 = (-0.8, 1.0)
  let vr = (0, 2.0)
  line((-2.4, -1.5), (1.6, 3.5), stroke: (dash: "dashed", paint: gray.darken(40%)), name: "ray1")
  line((2.4, -1.5), (-1.6, 3.5), stroke: (dash: "dashed", paint: gray.darken(40%)), name: "ray2")
  line((0, -3.2), (0, 4.2), stroke: (dash: "dashed", paint: green.darken(30%)), name: "ray-r")
  content("ray-r.start", [paprsek výslednice], anchor: "north", padding: 0.15)
  let f1-end = (rel: v1, to: pt-a1)
  line(pt-a1, f1-end, mark: (end: ">"), stroke: 1.3pt + black, name: "F1")
  content("F1.mid", [$bold(F)_1$], anchor: "south-east", padding: 0.1)
  let f2-end = (rel: v2, to: pt-a2)
  line(pt-a2, f2-end, mark: (end: ">"), stroke: 1.3pt + black, name: "F2")
  content("F2.mid", [$bold(F)_2$], anchor: "south-west", padding: 0.1)
  let f1p-end = (rel: v1, to: pt-p)
  let f2p-end = (rel: v2, to: pt-p)
  let fr-end = (rel: vr, to: pt-p)
  line(f1p-end, fr-end, stroke: (dash: "dotted", paint: gray.darken(50%)))
  line(f2p-end, fr-end, stroke: (dash: "dotted", paint: gray.darken(50%)))
  line(pt-p, f1p-end, mark: (end: ">"), stroke: 1pt + blue.darken(30%), name: "F1p")
  content("F1p.end", [$bold(F)'_1$], anchor: "west", padding: 0.12)
  line(pt-p, f2p-end, mark: (end: ">"), stroke: 1pt + blue.darken(30%), name: "F2p")
  content("F2p.end", [$bold(F)'_2$], anchor: "east", padding: 0.12)
  line(pt-p, fr-end, mark: (end: ">"), stroke: 1.5pt + red.darken(20%), name: "FR")
  content("FR.end", [$bold(F)_R$], anchor: "south-west", padding: 0.12)
  let pt-a = (0, -1.6)
  let fr-shifted-end = (rel: vr, to: pt-a)
  line(pt-a, fr-shifted-end, mark: (end: ">"), stroke: 1.5pt + green.darken(30%), name: "FRs")
  content("FRs.mid", [$bold(F)'_R$], anchor: "west", padding: 0.15)
  circle(pt-a1, radius: 0.07, fill: black, name: "A1")
  content("A1.north-west", [$A_1$], anchor: "south-east", padding: 0.1)
  circle(pt-a2, radius: 0.07, fill: black, name: "A2")
  content("A2.north-east", [$A_2$], anchor: "south-west", padding: 0.1)
  circle(pt-p, radius: 0.08, fill: black, name: "P")
  content("P.west", [$P$], anchor: "east", padding: 0.15)
  circle(pt-a, radius: 0.07, fill: green.darken(30%), stroke: green.darken(30%), name: "A")
  content("A.east", [$A$], anchor: "west", padding: 0.15)
})

Pro různoběžné síly se paprsky protínají, přesuneme si síly do průsečíku, sečteme síly a výslednou sílu můžeme posouvat po jejím paprsku, účinek se nemění.

#cetz.canvas({
  import cetz.draw: *

  let body-pts = range(61).map(i => {
    let ang = 2 * calc.pi * i / 60
    let rad = 2.6 + 0.3 * calc.cos(2 * ang) - 0.2 * calc.sin(3 * ang) + 0.1 * calc.cos(5 * ang)
    (1.4 * rad * calc.cos(ang), 0.75 * rad * calc.sin(ang) + 0.2)
  })
  line(..body-pts, close: true, fill: blue.lighten(85%), stroke: blue.darken(40%))
  content((-2.8, 1.3), [těleso], anchor: "south")

  let pt-a1 = (-2.0, 0.0)
  let pt-a2 = (2.0, 0.0)
  let pt-a = (-0.4, 0.0)
  let pt-p = (-0.4, 2.4)

  let v-f1 = (0, -1.8)
  let v-f2 = (0, -1.2)
  let v-fn1 = (-1.2, 0)
  let v-fn2 = (1.2, 0)
  let v-r1 = (-1.2, -1.8)
  let v-r2 = (1.2, -1.2)
  let v-fr = (0, -3.0)

  line((-2.0, 2.6), (-2.0, -3.2), stroke: (dash: "dashed", paint: gray.lighten(20%)))
  line((2.0, 2.6), (2.0, -3.2), stroke: (dash: "dashed", paint: gray.lighten(20%)))
  line((-3.8, 0.0), (3.8, 0.0), stroke: (dash: "dashed", paint: gray.darken(20%)))

  line((0.2, 3.3), (-3.4, -2.1), stroke: (dash: "dashed", paint: gray.darken(50%)), name: "ray1")
  line((-1.2, 3.0), (3.4, -1.05), stroke: (dash: "dashed", paint: gray.darken(50%)), name: "ray2")

  line((-0.4, 3.2), (-0.4, -3.6), stroke: (dash: "dashed", paint: green.darken(30%)), name: "ray-r")
  content("ray-r.start", [paprsek výslednice], anchor: "south", padding: 0.12)

  let f1-end = (rel: v-f1, to: pt-a1)
  let fn1-end = (rel: v-fn1, to: pt-a1)
  let r1-end = (rel: v-r1, to: pt-a1)

  line(f1-end, r1-end, stroke: (dash: "dotted", paint: gray.darken(50%)))
  line(fn1-end, r1-end, stroke: (dash: "dotted", paint: gray.darken(50%)))

  line(pt-a1, f1-end, mark: (end: ">"), stroke: 1.3pt + black, name: "F1")
  content("F1.mid", [$bold(F)_1$], anchor: "west", padding: 0.1)

  line(pt-a1, fn1-end, mark: (end: ">"), stroke: 1.1pt + orange.darken(15%), name: "Fn1")
  content("Fn1.mid", [$bold(F)_n$], anchor: "south", padding: 0.1)

  line(pt-a1, r1-end, mark: (end: ">"), stroke: 1.3pt + blue.darken(30%), name: "R1")
  content("R1.end", [$bold(F)'_1$], anchor: "north-east", padding: 0.1)

  let f2-end = (rel: v-f2, to: pt-a2)
  let fn2-end = (rel: v-fn2, to: pt-a2)
  let r2-end = (rel: v-r2, to: pt-a2)

  line(f2-end, r2-end, stroke: (dash: "dotted", paint: gray.darken(50%)))
  line(fn2-end, r2-end, stroke: (dash: "dotted", paint: gray.darken(50%)))

  line(pt-a2, f2-end, mark: (end: ">"), stroke: 1.3pt + black, name: "F2")
  content("F2.mid", [$bold(F)_2$], anchor: "east", padding: 0.1)

  line(pt-a2, fn2-end, mark: (end: ">"), stroke: 1.1pt + orange.darken(15%), name: "Fn2")
  content("Fn2.mid", [$-bold(F)_n$], anchor: "south", padding: 0.1)

  line(pt-a2, r2-end, mark: (end: ">"), stroke: 1.3pt + blue.darken(30%), name: "R2")
  content("R2.end", [$bold(F)'_2$], anchor: "north-west", padding: 0.1)

  let fr-end = (rel: v-fr, to: pt-a)
  line(pt-a, fr-end, mark: (end: ">"), stroke: 1.6pt + red.darken(20%), name: "FR")
  content("FR.end", [$bold(F)_R$], anchor: "west", padding: 0.12)

  circle(pt-a1, radius: 0.07, fill: black, name: "A1")
  content("A1.north-east", [$A_1$], anchor: "south-west", padding: 0.08)

  circle(pt-a2, radius: 0.07, fill: black, name: "A2")
  content("A2.north-west", [$A_2$], anchor: "south-east", padding: 0.08)

  circle(pt-p, radius: 0.08, fill: black, name: "P")
  content("P.east", [$P$], anchor: "west", padding: 0.15)

  circle(pt-a, radius: 0.07, fill: red.darken(20%), stroke: red.darken(20%), name: "A")
  content("A.north-west", [$A$], anchor: "south-east", padding: 0.08)
})
Pro rovnoběžné síly stejného směru si k oběma přičtu kolmé síly s opačnými směry, dostanu dvě různoběžné síly které pak zase sečteme.

Pro libovolnou sílu $ar(F)$ působící v bodě $ar(r)$ vzhledem k bodu $O$ si můžeme tuto sílu nejprve po jejím paprsku přenést na kolmici k $O$ a dále doplnit dvojicí sil $ar(F)'; -ar(F)'$ se stejnou velikostí jako $ar(F)$, ale působící v bodě $O$. Tyto síly se odečtou, takže výsledný silový účinek je stále stejný, síla v bodě $O$ je ale $ar(F)'$ doplněná o moment dvojice sil $-ar(F)'$ a $ar(F)$. Tento moment je ale nezávislý na volbě vztažného bodu $O'$:

#proof[
  $
    ar(M) & = (ar(r)_1 times -ar(F)') + (ar(r_2) times ar(F)) \
          & = (ar(r)_1 times -ar(F)') + (ar(r_2) times ar(F)) \
          & = (ar(r)_1 - ar(r)_2) times ar(F) \
          & = ar(r) times ar(F) \
  $
]

Tento moment je tedy volný vektor, který můžeme přenést do libovolného bodu tělesa.

V dokonale tuhém tělese můžeme každou sílu přenést do bodu $O$, připojíme-li k ní *doplňkovou dvojici sil*, jejíž moment je roven momentu přenesené síly k bodu $O$.


#important(caption: "Výsledná síla k bodu O je tedy:")[$
  ar(R) & = sum_(i=1)^n ar(F)_i \
$]


#important(caption: "a doplňkový moment je:")[$
  ar(M) & = sum_(i=1)^n ar(r)_i times ar(F)_i \
$]

#pb()
=== Rovnováha tuhého tělesa

#definition(title: "Rovnováha")[
  Říkáme, že těleso je v *rovnováze*, jestliže je výslednice vnějších sil působících na těleso rovna nule:
  $
    sum_i^n ar(F)^E_i = ar(0) = ar(F)^E\
  $

  a výsledný vnější moment je také roven nule:

  $
    sum_i^n ar(M)^E_i = ar(0) = ar(M)^E\
  $
]

Rozlišujeme 3 typy rovnováhy:

(1.) *stálá(stabilní)* rovnovážná poloha
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Styles (CeTZ 0.5.2 compatible)
  let s-surf = (stroke: (paint: black, thickness: 1.4pt))
  let s-ghost = (stroke: (paint: gray.darken(20%), dash: "dashed", thickness: 0.8pt), fill: gray.lighten(85%))
  let s-fg = (
    stroke: (paint: blue.darken(20%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: blue.darken(20%)),
  )
  let s-fn = (
    stroke: (paint: green.darken(30%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: green.darken(30%)),
  )
  let s-fv = (
    stroke: (paint: red.darken(20%), thickness: 1.5pt),
    mark: (end: "stealth", scale: 1.0, fill: red.darken(20%)),
  )
  let s-guide = (stroke: (paint: gray.darken(30%), dash: "dotted", thickness: 0.7pt))

  // Surface parameters: y = a * x^2
  let a = 0.28
  let r = 0.48

  // 1. Shaded ground & parabolic trough
  let surf-pts = range(-30, 31).map(i => {
    let x = i * 0.1
    (x, a * x * x)
  })

  line(
    ..surf-pts,
    (3.0, -0.45),
    (-3.0, -0.45),
    close: true,
    fill: gray.lighten(88%),
    stroke: none,
  )
  line(..surf-pts, ..s-surf)

  // 2. Equilibrium position (bottom of trough, x0 = 0)
  let c0 = (0, r)
  circle(c0, radius: r, ..s-ghost, name: "ball-eq")
  circle(c0, radius: 0.04, fill: gray.darken(40%), stroke: none)

  // 3. Displaced position (x1 = 1.65)
  let x1 = 1.65
  let y1 = a * x1 * x1
  // Slope tan(alpha) = 2*a*x1; unit normal n = (-sin(alpha), cos(alpha))
  let slope = 2 * a * x1
  let alpha = calc.atan(slope)
  let nx = -calc.sin(alpha)
  let ny = calc.cos(alpha)

  // Center of displaced sphere: C1 = Contact + R * n
  let cx = x1 + r * nx
  let cy = y1 + r * ny
  let c1 = (cx, cy)

  circle(
    c1,
    radius: r,
    fill: blue.lighten(85%),
    stroke: (paint: blue.darken(40%), thickness: 1.1pt),
    name: "ball-disp",
  )

  // 4. Force vectors at displaced center of mass C1
  let fg-mag = 1.85
  let fn-mag = fg-mag * ny // F_N = F_G * cos(alpha)
  let fv-mag = fg-mag * (-nx) // F_v = F_G * sin(alpha)

  let pt-fg = (cx, cy - fg-mag)
  let pt-fn = (cx + fn-mag * nx, cy + fn-mag * ny)
  // Tangent unit vector pointing back toward equilibrium: t = (-cos(alpha), -sin(alpha))
  let tx = -ny
  let ty = nx
  let pt-fv = (cx + fv-mag * tx, cy + fv-mag * ty)

  // Parallelogram projection lines
  line(pt-fg, pt-fv, ..s-guide)
  line(pt-fn, pt-fv, ..s-guide)
  // Normal axis line through contact point
  line((x1, y1), pt-fn, ..s-guide)

  // Draw vectors: F_G (gravity), F_N (normal reaction), F_v (restoring resultant)
  line(c1, pt-fg, ..s-fg, name: "FG")
  content("FG.end", text(fill: blue.darken(20%))[$bold(F)_G$], anchor: "north", padding: 0.1)

  line(c1, pt-fn, ..s-fn, name: "FN")
  content("FN.end", text(fill: green.darken(30%))[$bold(F)_N$], anchor: "south-east", padding: 0.08)

  line(c1, pt-fv, ..s-fv, name: "Fv")
  content("Fv.end", text(fill: red.darken(20%))[$bold(F)_v$], anchor: "south-east", padding: 0.1)

  // Center of mass dot
  circle(c1, radius: 0.05, fill: black, stroke: none)

  // 5. Elevation increase Delta h and equilibrium axis
  line((0, -0.45), (0, 2.3), stroke: (paint: gray.darken(40%), dash: "dash-dotted", thickness: 0.6pt))
  content((0, 2.35), text(fill: gray.darken(50%), size: 0.85em)[$E_p = "min"$], anchor: "south")

  line((0, r), (cx + 0.9, r), ..s-guide)
  line((cx, cy), (cx + 0.9, cy), ..s-guide)
  line(
    (cx + 0.75, r),
    (cx + 0.75, cy),
    stroke: (paint: black, thickness: 0.6pt),
    mark: (start: "stealth", end: "stealth", scale: 0.6, fill: black),
    name: "dh",
  )
  content("dh.mid", [$Delta h > 0$], anchor: "west", padding: 0.1)
})
(2.) *vratká(labilní)* rovnovážná poloha
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Styles (CeTZ 0.5.2 compatible)
  let s-surf = (stroke: (paint: black, thickness: 1.4pt))
  let s-ghost = (stroke: (paint: gray.darken(20%), dash: "dashed", thickness: 0.8pt), fill: gray.lighten(85%))
  let s-fg = (
    stroke: (paint: blue.darken(20%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: blue.darken(20%)),
  )
  let s-fn = (
    stroke: (paint: green.darken(30%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: green.darken(30%)),
  )
  let s-fv = (
    stroke: (paint: red.darken(20%), thickness: 1.5pt),
    mark: (end: "stealth", scale: 1.0, fill: red.darken(20%)),
  )
  let s-guide = (stroke: (paint: gray.darken(30%), dash: "dotted", thickness: 0.7pt))

  // Surface parameters: y = h0 - a * x^2
  let h0 = 1.9
  let a = 0.25
  let r = 0.48

  // 1. Shaded ground & parabolic crest
  let surf-pts = range(-30, 31).map(i => {
    let x = i * 0.1
    (x, h0 - a * x * x)
  })

  line(
    ..surf-pts,
    (3.0, -0.55),
    (-3.0, -0.55),
    close: true,
    fill: gray.lighten(88%),
    stroke: none,
  )
  line(..surf-pts, ..s-surf)

  // 2. Equilibrium position (top of crest, x0 = 0)
  let c0 = (0, h0 + r)
  circle(c0, radius: r, ..s-ghost, name: "ball-eq")
  circle(c0, radius: 0.04, fill: gray.darken(40%), stroke: none)

  // 3. Displaced position (x1 = 1.35)
  let x1 = 1.35
  let y1 = h0 - a * x1 * x1
  // Slope dy/dx = -2*a*x1; downward angle beta = atan(2*a*x1) > 0
  // Outward unit normal n = (sin(beta), cos(beta))
  let beta = calc.atan(2 * a * x1)
  let nx = calc.sin(beta)
  let ny = calc.cos(beta)

  // Center of displaced sphere: C1 = Contact + R * n
  let cx = x1 + r * nx
  let cy = y1 + r * ny
  let c1 = (cx, cy)

  circle(
    c1,
    radius: r,
    fill: blue.lighten(85%),
    stroke: (paint: blue.darken(40%), thickness: 1.1pt),
    name: "ball-disp",
  )

  // 4. Force vectors at displaced center of mass C1
  let fg-mag = 1.85
  let fn-mag = fg-mag * ny // F_N = F_G * cos(beta)
  let fv-mag = fg-mag * nx // F_v = F_G * sin(beta)

  let pt-fg = (cx, cy - fg-mag)
  let pt-fn = (cx + fn-mag * nx, cy + fn-mag * ny)
  // Downward tangent unit vector pointing away from equilibrium: t = (cos(beta), -sin(beta))
  let tx = ny
  let ty = -nx
  let pt-fv = (cx + fv-mag * tx, cy + fv-mag * ty)

  // Parallelogram projection lines
  line(pt-fg, pt-fv, ..s-guide)
  line(pt-fn, pt-fv, ..s-guide)
  // Normal axis line through contact point
  line((x1, y1), pt-fn, ..s-guide)

  // Draw vectors: F_G (gravity), F_N (normal reaction), F_v (destabilizing resultant)
  line(c1, pt-fg, ..s-fg, name: "FG")
  content("FG.end", text(fill: blue.darken(20%))[$bold(F)_G$], anchor: "north", padding: 0.1)

  line(c1, pt-fn, ..s-fn, name: "FN")
  content("FN.end", text(fill: green.darken(30%))[$bold(F)_N$], anchor: "south-west", padding: 0.08)

  line(c1, pt-fv, ..s-fv, name: "Fv")
  content("Fv.end", text(fill: red.darken(20%))[$bold(F)_v$], anchor: "north-west", padding: 0.08)

  // Center of mass dot
  circle(c1, radius: 0.05, fill: black, stroke: none)

  // 5. Elevation drop Delta h < 0 and equilibrium axis
  line((0, -0.55), (0, 3.15), stroke: (paint: gray.darken(40%), dash: "dash-dotted", thickness: 0.6pt))
  content((0, 3.2), text(fill: gray.darken(50%), size: 0.85em)[$E_p = "max"$], anchor: "south")

  let x-dim = cx + 1.15
  line(c0, (x-dim + 0.15, h0 + r), ..s-guide)
  line(c1, (x-dim + 0.15, cy), ..s-guide)
  line(
    (x-dim, h0 + r),
    (x-dim, cy),
    stroke: (paint: black, thickness: 0.6pt),
    mark: (start: "stealth", end: "stealth", scale: 0.6, fill: black),
    name: "dh",
  )
  content("dh.mid", [$Delta h < 0$], anchor: "west", padding: 0.1)
})
(3.) *volná(indiferentní)* rovnovážná poloha
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Styles (CeTZ 0.5.2 compatible, matching the previous two diagrams)
  let s-surf = (stroke: (paint: black, thickness: 1.4pt))
  let s-ghost = (stroke: (paint: gray.darken(20%), dash: "dashed", thickness: 0.8pt), fill: gray.lighten(85%))
  let s-fg = (
    stroke: (paint: blue.darken(20%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: blue.darken(20%)),
  )
  let s-fn = (
    stroke: (paint: green.darken(30%), thickness: 1.2pt),
    mark: (end: "stealth", scale: 0.9, fill: green.darken(30%)),
  )
  let s-guide = (stroke: (paint: gray.darken(30%), dash: "dotted", thickness: 0.7pt))

  // Surface parameters: horizontal plane y = h0
  let h0 = 0.8
  let r = 0.48

  // 1. Shaded ground & flat surface
  line(
    (-3.0, h0),
    (3.0, h0),
    (3.0, -0.45),
    (-3.0, -0.45),
    close: true,
    fill: gray.lighten(88%),
    stroke: none,
  )
  line((-3.0, h0), (3.0, h0), ..s-surf)

  // 2. Initial equilibrium position (x0 = -0.8)
  let x0 = -0.8
  let c0 = (x0, h0 + r)
  circle(c0, radius: r, ..s-ghost, name: "ball-eq")
  circle(c0, radius: 0.04, fill: gray.darken(40%), stroke: none)

  // 3. Displaced equilibrium position (x1 = 1.1)
  let x1 = 1.1
  let c1 = (x1, h0 + r)

  circle(
    c1,
    radius: r,
    fill: blue.lighten(85%),
    stroke: (paint: blue.darken(40%), thickness: 1.1pt),
    name: "ball-disp",
  )

  // 4. Collinear opposing forces at C1 (F_N = -F_G, F_v = 0)
  let f-mag = 1.65
  let pt-fg = (x1, h0 + r - f-mag)
  let pt-fn = (x1, h0 + r + f-mag)

  line(c1, pt-fg, ..s-fg, name: "FG")
  content("FG.end", text(fill: blue.darken(20%))[$bold(F)_G$], anchor: "west", padding: 0.12)

  line(c1, pt-fn, ..s-fn, name: "FN")
  content("FN.end", text(fill: green.darken(30%))[$bold(F)_N$], anchor: "west", padding: 0.12)

  // Center of mass dot
  circle(c1, radius: 0.05, fill: black, stroke: none)

  // 5. Constant elevation line, displacement arrow Delta x, and labels
  line((-2.6, h0 + r), (2.7, h0 + r), ..s-guide)
  content((2.15, h0 + r + 0.12), [$Delta h = 0$], anchor: "south")

  // Displacement vector between centers
  line(
    (x0 + 0.12, h0 + r),
    (x1 - 0.12, h0 + r),
    stroke: (paint: gray.darken(50%), thickness: 0.8pt),
    mark: (end: "stealth", scale: 0.7, fill: gray.darken(50%)),
    name: "dx",
  )
  content("dx.mid", text(fill: gray.darken(60%), size: 0.9em)[$Delta x$], anchor: "south", padding: 0.08)

  // Energy and zero-resultant annotations
  content((-0.8, 2.55), text(fill: gray.darken(50%), size: 0.85em)[$E_p = "konst."$], anchor: "south")
  content((2.15, h0 + r - 0.35), text(fill: red.darken(20%), size: 0.9em)[$bold(F)_v = bold(0)$], anchor: "north")
})

#pb()
==== Příklad
Homogenní tyč opřená o zeď

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Styles (CeTZ 0.5.2 compatible)
  let s-wall = (stroke: (paint: black, thickness: 1.4pt))
  let s-fg = (
    stroke: (paint: blue.darken(20%), thickness: 1.4pt),
    mark: (end: "stealth", scale: 1.0, fill: blue.darken(20%)),
  )
  let s-fn = (
    stroke: (paint: green.darken(30%), thickness: 1.4pt),
    mark: (end: "stealth", scale: 1.0, fill: green.darken(30%)),
  )
  let s-ft = (
    stroke: (paint: red.darken(20%), thickness: 1.4pt),
    mark: (end: "stealth", scale: 1.0, fill: red.darken(20%)),
  )
  let s-guide = (stroke: (paint: gray.darken(30%), dash: "dotted", thickness: 0.7pt))

  // Geometry parameters: rod length L = 5.2, angle alpha = 52 deg
  let L = 5.2
  let angle = 40deg
  let xA = L * calc.cos(angle) // Floor contact A = (xA, 0)
  let yB = L * calc.sin(angle) // Wall contact B = (0, yB)
  let pt-a = (xA, 0.0)
  let pt-b = (0.0, yB)
  let pt-t = (xA / 2, yB / 2) // Center of mass T

  // 1. Shaded wall and floor blocks
  rect((-0.45, -0.45), (0.0, yB + 1.4), fill: gray.lighten(88%), stroke: none)
  rect((-0.45, -0.45), (xA + 1.8, 0.0), fill: gray.lighten(88%), stroke: none)
  line((0.0, yB + 1.4), (0.0, 0.0), (xA + 1.8, 0.0), ..s-wall)

  // Right-angle symbol at the corner O (0,0)
  line((0.0, 0.3), (0.3, 0.3), (0.3, 0.0), stroke: (paint: gray.darken(40%), thickness: 0.6pt))
  circle((0.15, 0.15), radius: 0.025, fill: gray.darken(40%), stroke: none)
  content((-0.15, -0.15), text(fill: gray.darken(50%), size: 0.85em)[$O$], anchor: "north-east")

  // 2. Helper dashed lines for moment arms / geometry
  line(pt-t, (xA / 2, 0.0), ..s-guide)
  line(pt-b, (xA, yB), ..s-guide)
  line(pt-a, (xA, yB), ..s-guide)

  // Angle alpha arc at contact point A
  arc(
    pt-a,
    start: 180deg,
    stop: 180deg - angle,
    radius: 0.85,
    anchor: "origin",
    stroke: (paint: black, thickness: 0.7pt),
  )
  content((xA - 0.58, 0.26), [$alpha$])

  // 3. The rod (drawn as a thick rounded bar so contact points sit cleanly on its axis)
  line(
    pt-a,
    pt-b,
    stroke: (paint: eastern.darken(30%), thickness: 6pt, cap: "round"),
  )
  line(
    pt-a,
    pt-b,
    stroke: (paint: eastern.lighten(60%), thickness: 3.6pt, cap: "round"),
  )

  // 4. Force vectors
  // Gravity F_G at center of mass T
  let fg-mag = 1.9
  line(pt-t, (rel: (0, -fg-mag), to: pt-t), ..s-fg, name: "FG")
  content("FG.end", text(fill: blue.darken(20%))[$bold(F)_G$], anchor: "west", padding: 0.12)

  // Floor normal reaction F_N1 (upward at A) and friction F_t1 (leftward toward wall at A)
  let fn1-mag = 1.65
  let ft1-mag = 0.95
  line(pt-a, (rel: (0, fn1-mag), to: pt-a), ..s-fn, name: "FN1")
  content("FN1.end", text(fill: green.darken(30%))[$bold(F)_(R 1)$], anchor: "west", padding: 0.1)

  line(pt-a, (rel: (-ft1-mag, 0), to: pt-a), ..s-ft, name: "Ft1")
  content("Ft1.end", text(fill: red.darken(20%))[$bold(F)_(t 1)$], anchor: "south", padding: 0.12)

  // Wall normal reaction F_N2 (rightward at B) and friction F_t2 (upward along wall at B)
  let fn2-mag = 0.95
  let ft2-mag = 0.85
  line(pt-b, (rel: (fn2-mag, 0), to: pt-b), ..s-fn, name: "FN2")
  content("FN2.end", text(fill: green.darken(30%))[$bold(F)_(R 2)$], anchor: "south", padding: 0.1)

  line(pt-b, (rel: (0, ft2-mag), to: pt-b), ..s-ft, name: "Ft2")
  content("Ft2.end", text(fill: red.darken(20%))[$bold(F)_(t 2)$], anchor: "east", padding: 0.12)

  // 5. Points A, B, T
  circle(pt-a, radius: 0.07, fill: black, stroke: none, name: "A")
  content("A", [$A$], anchor: "north-west", padding: 0.14)

  circle(pt-b, radius: 0.07, fill: black, stroke: none, name: "B")
  content("B", [$B$], anchor: "south-east", padding: 0.14)

  circle(pt-t, radius: 0.07, fill: black, stroke: none, name: "T")
  content("T", [$T$], anchor: "south-west", padding: 0.12)
})

podmínky rovnováhy:

$
  ar(F)_g + ar(F)_(t 1) + ar(F)_(t 2) + ar(F)_(R 1) + ar(F)_(R 2) = ar(0)\
$

v jednotlivých souřadnicích

$
            ar(F)_(R 1) + ar(F)_(R 2) & = 0 \
  ar(F)_(t 1) + ar(F)_(t 2) + ar(F)_g & = 0 \
$

a podmínka pro momenty, zvolíme např. bod působiště $ar(F)_(t 2); ar(F)_(R 2)$ - ty tedy mají nulový moment

$
  ar(F)_g times ar(r)_1 + ar(F)_(R 1) times ar(r)_2 + ar(F)_(t 2) times ar(r)_3 & = ar(0) \
$

#pb()
== Otáčení kolem pevné osy

$
  (dif ar(b))/(dif t) & = ar(M)^E \
$

mějme bod $A$ na ose $o$, $ar(r)_i$ vzdálenost bodů $A$ a $B$ a vzdálenost $ar(r)_i'$ vzdálenost bodu $B$ od osy a úhel $alpha$ který svírá $ar(r)_i$ s osou

$
  ar(b)_i & = ar(r)_i times m_i ar(v)_i \
$

$ar(b)_i$ rozložíme do kolmého a rovnoběžného směru s osou

$
  ar(M)^E & = ar(M)^K + ar(M)^R \
$

a tedy

$
  (dif ar(b))/(dif t) = dif/(dif t) sum_(i=1)^n ar(b)_i^K + dif/(dif t) sum_(i=1)^n ar(b)_i^R = ar(M)^K + ar(M)^R\
$

zkoumáme rovnoběžnou složku

$
  dif/(dif t) sum ar(b)_i^R & = ar(M)^R \
$

kde

$
  abs(ar(b)_i^R) & = abs(ar(b)_i) sin alpha \
                 & = abs(ar(r)_i times m_i ar(v)_i) sin alpha = abs(ar(r)_i) abs(ar(v)_i) m_i sin alpha \
        abs(v)_i & = abs(ar(r)_i) abs(ar(omega)) sin alpha \
  abs(ar(b)_i^R) & = ar(r)_i^2 omega m_i sin^2 alpha \
  abs(ar(b)_i^R) & = ar(r)_i^2' omega^2 m_i \
$

tedy

$
  dif(dif t) sum ar(b)_i^R & = dif/(dif t) sum (m_i r_i^2) ar(omega) \
                           & = dif/(dif t) sum J_i ar(omega) \
                           & = dif/(dif t) J ar(omega) = ar(M)^R = ar(M) \
$

#definition(title: "2. Věta Impulzová")[
  #important[$
    dif/(dif t) J ar(omega) = ar(M)^R = ar(M)
  $]

  $J = "konst"$ - $ar(M) = J ar(epsilon) = J dtt(ar(phi))$

  $J != "konst"$ - $ar(M) = 0$
]

#pb()
=== Příklad 1.
Valení homogenního válce po nakloněné rovině.

mějme $alpha$, $M$, $R$, určujeme $ar(a)_s$ zrychlení hmotného středu válce
$
  J & = 1/2 M R^2 \
  G & = g M \
$

Zapíšeme si obě dvě impulzové věty.

1.
$
  M ar(a)_s & = F - F_t \
  M ar(a)_s & = M g sin alpha - F_t \
$

kde $F_t$ je síla valivého tření

2.
$
        J epsilon & = M \
  1/2 M R^2 a_s/R & = F_t R \
$

dosadíme

$
  1/2 M R a_s & = M R(g sin alpha - a_s) \
      1/2 a_s & = g sin alpha - a_s \
      3/2 a_s & = g sin alpha \
          a_s & = 2/3 g sin alpha \
$

Nebo jinak přes ZZME

válec ve výšce $h$ - $E_(p 1) = M g h$, $E_(k 1) = 0$

tedy

$
  E_(p 1) & = E_(k 2) \
  E_(k 1) & = E_(p 2) \
    M g h & = E_(p 1) = M g s sin alpha = 1/2 M v_s^2 + 1/2 J omega^2 \
          & = 1/2 M v_s^2 + 1/2 M R^2 omega^2 = 3/4 M v_s^2 \
$

dosadíme
$
  M g 1/2 a_s t^2 sin alpha & = 3/4 M a_s^2 t^2 \
                        a_s & = 2/3 g sin alpha \
$

#pb()
=== Fyzické a matematické kyvadlo

$
          M & = - m g a sin alpha \
  J epsilon & = J dtt(alpha) = - m g a sin alpha \
$
tedy
$
  dtt(alpha) + (m g a)/J sin alpha = 0\
$

počítáme výchylku do $5 degree$ 🤫, tedy $sin alpha approx alpha$

a tedy dostáváme
$
  dtt(alpha) + (m g a)/J alpha = 0\
$

netlumený lineární harmonický oscilátor, kde

$
  omega & = sqrt((m g a)/J) \
      T & = (2 pi)/omega = 2 pi sqrt(J/(m g a)) \
$

zobecníme na matematické kyvadlo s délkou $l$ na nehmotném závěsu...

a tedy
$
  T = 2 pi sqrt(J/(m g a)) = 2 pi sqrt((m l^2)/(m g l)) = 2pi sqrt(l/g)\
$

redukovaná délka $l_r$...

$
    T & = 2 pi sqrt(l_r/g) \
  l_r & = J/(m a) \
$

#pb()
== Rotace kolem pevného bodu
=== Inerciální soustava
bod $O$ v počátku soustavy, $ar(r) = vec(x, y, z)$

pak píšeme
$
  ar(r)_i & = ar(omega) times ar(r)_i \
        J & = ar(r)_i times m_i ar(v)_i \
        J & = ar(r)_i times m_i (ar(omega) times ar(r)_i) \
    ar(B) & = sum_(i=1)^n m_i ar(r)_i times (ar(omega) times ar(r)_i) \
$

složený vektorový součin
$
  ar(a) times (ar(b) times ar(c)) & = (ar(a) dp ar(c)) ar(b) - (ar(a) dp ar(b)) ar(c) \
$

a tedy

$
        ar(B) & = sum_(i=1)^n m_i (r_i^2 ar(omega) - (ar(omega) dp ar(r)_i) ar(r)_i) \
  "kde" ar(B) & parallel.not ar(omega) sq !!! \
$

využijeme poznatek z LA

$
      ar(B) & = vec(B_x, B_y, B_z) \
  ar(omega) & = vec(omega_x, omega_y, omega_z) \
$

$
  I = mat(
    sum_(i=1)^n m_i (y_i^2 + z_i^2), sum_(i=1)^n - m_i x_i y_i, sum_(i=1)^n - m_i x_i z_i;
    sum_(i=1)^n - m_i x_i y_i, sum_(i=1)^n m_i (x_i^2 + z_i^2), sum_(i=1)^n - m_i y_i z_i
    ;
    sum_(i=1)^n - m_i x_i z_i, sum_(i=1)^n - m_i y_i z_i, sum_(i=1)^n m_i (x_i^2 + y_i^2)
  )
$

$
  ar(B) & = I ar(omega) \
$

kde $ar(B), ar(r)_i, ar(omega)$ jsou funkce času 😭 a $I$ je veličina tenzorové povahy...

#pb()
Označíme $I$ $ts(J)$ přenesené do soustavy spojené s tělesem i guess

$
  ts(J) = mat(
    J_(x' x'), J_(x' y'), J_(x' z');
    J_(y' x'), J_(y' y'), J_(y' z');
    J_(z' x'), J_(z' y'), J_(z' z')
  )
$

A označíme dále

$
      ar(B) & = vec(B_x', B_y', B_z') \
  ar(omega) & = vec(omega_x', omega_y', omega_z') \
    ar(M)^E & = vec(M^E_x', M^E_y', M^E_z') \
$

Přepis 2. impulzové věty

$
  (dif ar(B))/(dif t) & = ar(M)^E \
$
#important(caption: "Eulerova rovnice")[$
  (dif ar(B))/(dif t) & = (dif' ar(B))/(dif t) + ar(omega) times ar(B) = ar(M)^E \
$]

po složkách
$
  (dif B_x')/(dif t) + omega_y' B_z' - omega_z' B_y' & = M^E_x' \
  (dif B_y')/(dif t) + omega_z' B_x' - omega_x' B_z' & = M^E_y' \
  (dif B_z')/(dif t) + omega_x' B_y' - omega_y' B_x' & = M^E_y' \
$

#pb()
Struktura toho zasranýho tenzoru

#important[$
  ts(J) = dmat(
    sum_(i=1)^n m_i (y_i '^2 + z_i '^2), sum_(i=1)^n - m_i x_i ' y_i ', sum_(i=1)^n - m_i x_i ' z_i ';
    sum_(i=1)^n - m_i x_i ' y_i ', sum_(i=1)^n m_i (x_i '^2 + z_i '^2), sum_(i=1)^n - m_i y_i ' z_i '
    ;
    sum_(i=1)^n - m_i x_i ' z_i ', sum_(i=1)^n - m_i y_i ' z_i ', sum_(i=1)^n m_i (x_i '^2 + y_i '^2)
  )
$]

Je to zasraný *symetrický tenzor druhého řádu*...

Charakteristika rozložení hmoty v tělese

Diagonální členy charakterizují rozložení hmoty při jednotlivých osách

Nediagonální členy vyjadřují tzv *Deviační momenty*

=== Transformace tenzoru...

$
  T_(i j) ' & = sum_(k = 1)^3 sum_(l = 1)^3 a_(i k) a(j l) T_(k l) \
     ts(T)' & = A ts(T) A^T \
$

=== Hlavní osy tenzoru
Jestli existují nějaké osy kdy můžeme nahradit tenzor skalárem
$
        ts(J) ar(omega) & = J ar(omega) \
  (ts(J) - J) ar(omega) & = 0 \
  dmat(
    J_(x' x') - J, dots, dots;
    dots, J_(y' y') - J, dots;
    dots, dots, J_(z' z') - J;
  ) ar(omega)           & = 0 \
$

$
  det(ts(J) - J) & = 0 \
$

kubická rovnice pro $J$, bez důkazu má 3 reálné kořeny - vlastní čísla.

Ke každému vlastnímu číslu nalezneme vlastní vektor určující směr osy otáčení.

Tedy

$
  J_1 != J_2 != J_3 => gamma_1 perp gamma_2 perp gamma_3\
$

Máme hlavní momenty setrvačnosti a hlavní osy. V homogenním tělese odpovídají osám symetrie

#pb()
=== Počtítání s tenzorovými veličinami
==== Lagrangeův popis
Popisujeme polohy jednotlivých bodů kontinua.

V souladu s literaturou používáme následující značení pro souřadnice:
$
  x sq dots sq x_1\
  y sq dots sq x_2\
  z sq dots sq x_3\
$

Polohový vektor v čase $t=0$ zapisujeme následovně
$
  ar(r) = vec(x_1, x_2, x_3)\
$
Polohový vektor v obecném čase $t$ zapisujeme následovně. Tato parametrická rovnice charakterizuje trajektorii pohybu daného bodu.
$
  ar(sql(r)) = ar(sql(r)) (ar(r), t)\
  ar(r)^~ = vec(x_1^~, x_2^~, x_3^~)\
$

==== Eulerův popis
Místo popisu polohy jednotlivých bodů popisujeme jejich rychlosti proměnným vektorovým polem v daném čase.
$
  ar(v) = ar(v)(ar(sql(r)), t)\
$

mohu v zakreslit tzv. *proudnice* - křivky, jejichž tečny jsou vektory rychlosti

*proudnice* jsou popsané parametrickou rovnicí

$
                ar(sql(r)) & = ar(sql(r))(s) \
  (dif ar(sql(r)))/(dif s) & = k ar(v) \
$

#pb()
= Mechanika kontinua
Co je to vůbec kontinuum? Kontinuum si můžeme představit jako spojité deformovatelné prostředí, kde se můžou měnit vzdálenosti mezi "částicemi".
== Translační pohyb kontinua
poloha:
$
  ar(sql(r)) & = ar(sql(r)) (ar(r),t) = ar(sql(r))(t) + ar(r) \
$

tvar trajektorie pro všechny částice stejný

pak rychlost je:
$
  ar(v) & = (dif ar(sql(r)))/(dif t) \
$

== Rotace kontinua jako celku
rotace kolem $x_3 equiv z$ o úhel $phi(t)$ kde $dt(phi) = omega$

poloha:
$
  sql(x)_1 & = sqrt(x_1^2 + x_2^2) dp cos phi(t) \
  sql(x)_2 & = sqrt(x_1^2 + x_2^2) dp sin phi(t) \
  sql(x)_3 & = x_3 \
$

pak rychlost:
$
  v_1 & = -sqrt(x_1^2 + x_2^2) sin phi(t) dt(phi) \
  v_2 & = sqrt(x_1^2 + x_2^2) cos phi(t) dt(phi) \
  v_3 & = 0 \
$

nebo také
$
  v_1 & = -R sin phi(t) dt(phi) = - sql(x)_2 dt(phi) \
  v_2 & = R cos phi(t) dt(phi) = sql(x)_1 dt(phi) \
  v_3 & = 0 \
$

vypočteme všechny parciální derivace typu:
$
  (partial v_i)/(partial sql(x)_j)
$

kde $i in {1 dots 3}; sq j in {1 dots 3}$

#pb()
tedy
$
  (partial v_1)/(partial sql(x)_1) &= 0 sq (partial v_1)/(partial sql(x)_2) &= - dt(phi) sq (partial v_1)/(partial sql(x)_3) &= 0\
  (partial v_2)/(partial sql(x)_1) &= dt(phi) sq (partial v_2)/(partial sql(x)_2) &= 0 sq (partial v_2)/(partial sql(x)_3) &= 0\
  (partial v_3)/(partial sql(x)_1) &= 0 sq (partial v_3)/(partial sql(x)_2) &= 0 sq (partial v_3)/(partial sql(x)_3) &= 0\
$

Tedy výrazy následujícího typu:
$
  (partial v_i)/(partial sql(x)_j) - (partial v_j)/(partial sql(x)_i)
$
jsou nenulové jen pro dvě kombinace $i,j$

zkoumáme hodnotu těchto výrazů:
$
  (partial v_1)/(partial sql(x)_2) - (partial v_2)/(partial sql(x)_1) & = -2 dt(phi) = -2 omega \
  (partial v_2)/(partial sql(x)_1) - (partial v_1)/(partial sql(x)_2) & = -2 dt(phi) = -2 omega \
$

pozn. - lze ukázat že výše uvedené vztahy platí pro libovolnou rotaci kontinua jako celku

#pb()
== Změny vzdálenosti mezi částicemi
Nyní uvažujme případ kdy bude docházet ke změně vzdálenosti mezi částicemi.

Je li $ar(v)(ar(sql(r)), t)$ rychlost částice v bodě $ar(sql(r))$, pak rychlost v $ar(sql(r)) + dif ar(sql(r))$ bude $ar(v)(ar(sql(r)) + dif ar(sql(r)), t)$


zapíšeme si po jednotlivých složkách

$
  v_1 (ar(sql(r)) + dif ar(sql(r)), t) = v_1(ar(sql(r)), t) + (partial v_1)/(partial x_1) dif sql(x)_1+ (partial v_1)/(partial x_2) dif sql(x)_2 + (partial v_1)/(partial x_3) dif sql(x)_3\
  v_2 (ar(sql(r)) + dif ar(sql(r)), t) = v_2(ar(sql(r)), t) + (partial v_2)/(partial x_1) dif sql(x)_1+ (partial v_2)/(partial x_2) dif sql(x)_2 + (partial v_2)/(partial x_3) dif sql(x)_3\
  v_3 (ar(sql(r)) + dif ar(sql(r)), t) = v_3(ar(sql(r)), t) + (partial v_3)/(partial x_1) dif sql(x)_1+ (partial v_3)/(partial x_2) dif sql(x)_2 + (partial v_3)/(partial x_3) dif sql(x)_3\
$

Toto se dá souhrnně napsat pomocí matic:

$
  ar(v)(ar(sql(r)) + dif ar(sql(r)), t) = ar(v)(ar(sql(r)), t) + dmat(
    (partial v_1)/(partial sql(x)_1), (partial v_1)/(partial sql(x)_2), (partial v_1)/(partial sql(x)_3);
    (partial v_2)/(partial sql(x)_1), (partial v_2)/(partial sql(x)_2), (partial v_2)/(partial sql(x)_3);
    (partial v_3)/(partial sql(x)_1), (partial v_3)/(partial sql(x)_2), (partial v_3)/(partial sql(x)_3)
  ) dp vec(dif sql(x)_1, dif sql(x)_2, dif sql(x)_3)
$


Tedy výsledek pro $i$-tou složku vektoru rychlosti bude:

$
  v_i (ar(sql(r)) + dif ar(sql(r)), t) = v_i (ar(sql(r)),t)+ sum_(j=1)^3 (partial v_i)/(partial x_j) dp dif sql(x_j)
$

$
  (partial v_i)/(partial sql(x)_j) = 1/2((partial v_i)/(partial sql(x)_j) + (partial v_j)/(partial sql(x)_i)) + 1/2((partial v_i)/(partial sql(x)_j) - (partial v_j)/(partial sql(x)_i))
$

dosadíme do původní rovnice

dostáváme *1. Helmholtzovu větu*
#theorem(title: "1. Helmholtzova")[
  $
    v_i (ar(sql(r))+ dif ar(sql(r)), t) = v_i (ar(sql(r)), t) + sum_(j=1)^3 1/2 ((partial v_i)/(partial sql(x)_j) - (partial v_j)/(partial sql(x)_i)) + sum_(j=1)^3 1/2 ((partial v_i)/(partial sql(x)_j) + (partial v_j)/(partial sql(x)_i)) dif sql(x)_j
  $

  První člen odpovídá rychlosti translace kontinua jako celku.

  Druhý člen odpovídá rychlosti rotace kontinua jako celku.

  Poslední člen odopovídá rychlosti, s jakou se mění vzdálenost mezi částicemi kontinua kolem bodu $ar(sql(r))$, tedy rychlost deformace v okolí tohoto bodu.
]


#pb()
== Tenzor Deformace
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // ---- Geometry (edit these to change the deformation) ----
  let O = (0, 0)
  let A = (3.2, 1.2)
  let B = (3.0, 4.2)
  let uA = (5.8, -0.3)
  let uB = (6.2, 0.1) // uB != uA  =>  Δr̃ differs from Δr (real deformation)
  let At = (A.at(0) + uA.at(0), A.at(1) + uA.at(1))
  let Bt = (B.at(0) + uB.at(0), B.at(1) + uB.at(1))

  let blue = rgb("#2b2bb0")
  set-style(stroke: (paint: blue, thickness: 1pt), mark: (fill: blue))
  let draw-arrow(a, b, ..args) = line(a, b, mark: (end: "stealth", scale: 0.8), ..args)

  // ---- Coordinate axes ----
  draw-arrow(O, (0, 6.2))
  draw-arrow(O, (10.2, 0))
  draw-arrow(O, (-2.6, -2.6))
  content((-0.5, 6.1), $x_2$)
  content((10.2, -0.5), $x_1$)
  content((-2.9, -2.9), $x_3$)

  // ---- Position vectors ----
  draw-arrow(O, A)
  draw-arrow(O, B)
  content((1.8, 0.25), $arrow(r)_A$)
  content((1.0, 2.5), $arrow(r)_B$)

  // ---- Relative vectors Δr (reference) and Δr̃ (deformed) ----
  draw-arrow(A, B)
  draw-arrow(At, Bt)
  content((3.7, 2.7), $Delta arrow(r)$)
  content((At.at(0) + 0.9, 2.7), $Delta tilde(arrow(r))$)

  // ---- Displacement vectors ----
  draw-arrow(B, Bt)
  draw-arrow(A, At)
  content((6.2, B.at(1) + 0.5), $arrow(u)_B$)
  content((6.0, A.at(1) - 0.5), $arrow(u)_A$)

  // ---- Points ----
  for (p, lbl, off) in (
    (A, $A$, (0.3, -0.3)),
    (B, $B$, (0.3, 0.3)),
    (At, $tilde(A)$, (0.4, -0.3)),
    (Bt, $tilde(B)$, (0.4, 0.0)),
  ) {
    circle(p, radius: 0.06, fill: blue, stroke: none)
    content((p.at(0) + off.at(0), p.at(1) + off.at(1)), lbl)
  }

  // ---- Relation ----
  content((6.5, -2.2), $Delta tilde(arrow(r)) = Delta arrow(r) + arrow(u)_B - arrow(u)_A$)
})

Uvažujme dva body kontinua $A$ a $B$ s polohami $ar(r)_A$ a $ar(r)_b$. Tyto jsou od sebe vzdáleny $Delta ar(r)$. Bod $A$ se posune o $ar(u)_A$ a bod $B$ se posune o $ar(u)_B$. Nová vzdálenost bodů $A$ a $B$ bude $Delta ar(sql(r))$.

tedy
$
  Delta ar(r) & = ar(r)_B - ar(r)_A = vec(x_1, x_2, x_3) \
$

vektory posunutí bodů jsou
$
  ar(u)_A & = ar(u) (ar(r)_A) \
  ar(u)_B & = ar(u) (ar(r)_B) \
$

pro vzdálenost bodů po deformaci platí:
$
  Delta ar(sql(r)) & = Delta ar(r) + ar(u)_B - ar(u)_A = Delta ar(r) + ar(u) (ar(r)_B) - ar(u) (ar(r)_A) \
$

Pro výpočet vyjádříme pomocí diferenciálu:
$
  Delta ar(r) -> dif ar(r)\
  Delta ar(sql(r)) -> dif ar(sql(r))\
$

Tedy pro rozdíl vektorů posunutí platí:
$
  ar(u) (ar(r)_B) - ar(u) (ar(r)_A) -> ar(u) (ar(r)_A + dif ar(r)) - ar(u) (ar(r)_A) &= (partial ar(u))/(partial x_1) dif x_1 + (partial ar(u))/(partial x_2) dif x_2 + (partial ar(u))/(partial x_3) dif x_3\
  &= sum_(j=1)^3 (partial ar(u))/(partial x_j) dif x_j\
$

máme tedy:
$
  dif ar(sql(r)) = dif ar(r) + sum_(j=1)^3 (partial ar(u))/(partial x_j) dif x_j\
$

připomeneme *Kroneckerovo delta*

$
  delta_(i, j) = cases(
    1 sq & i = j,
    0 sq & i != j
  )
$

rozepíšeme $i$-tou složku
$
  dif sql(x)_i = dif x_i + sum_(j=1)^3 (partial u_i)/(partial x_j) dp dif x_j
$

zapíšeme $i$-tou složku pomocí $delta_(i,j)$
$
  dif sql(x)_i = sum_(j=1)^3 (delta_(i,j) + (partial u_i)/(partial x_j)) dp dif x_j\
$

Pro popis deformace se užívá druhá mocnina vzdálenosti $abs(dif ar(sql(r)))^2$, což je druhá mocnina bodů $A,B$.

Počítáme $abs(dif ar(sql(r)))^2$

$
  abs(dif ar(sql(r)))^2 = sum_(i=1)^3 dif sql(x)_i dp dif sql(x)_i
$

dosadíme předchozí vyjádření $i$-té složky

$
  abs(dif ar(sql(r)))^2 = sum_(i=1)^3 (sum_(j=1)^3 (delta_(i,j) + (partial u_i)/(partial x_j)) dp dif x_j dp sum_(k=1)^3 (delta_(i,k) + (partial u_i)/(partial x_k)) dp dif x_k)
$
pořadí sumace je možno změnit - indexy jsou nezávislé
$
  abs(dif ar(sql(r)))^2 = sum_(j=1)^3 sum_(k=1)^3 sum_(i=1)^3 (delta_(i,j) + (partial u_i)/(partial x_j))(delta_(i,k) + (partial u_i)/(partial x_k)) dif x_j dif x_k
$
roznásobíme závorky
$
  abs(dif ar(sql(r)))^2 = sum_(j=1)^3 sum_(k=1)^3 (sum_(i=1)^3 delta_(i,j) delta_(i,k) + sum_(i=1)^3 delta_(i,j) (partial u_i)/(partial x_k) + sum_(i=1)^3 delta_(i,k) (partial u_i)/(partial x_j) + sum_(i=1)^3 (partial u_i)/(partial x_j) (partial u_i)/(partial x_k)) dif x_j dif x_k
$
první tři členy zjednodušíme na:
$
  abs(dif ar(sql(r)))^2 = sum_(j=1)^3 sum_(k=1)^3 (delta_(j,k) + (partial u_j)/(partial x_k) + (partial u_k)/(partial x_j) + sum_(i=1)^3 (partial u_i)/(partial x_j) (partial u_i)/(partial x_k)) dif x_j dif x_k
$
dále upravíme na:
$
  abs(dif ar(sql(r)))^2 = sum_(j=1)^3 dif x_j dif x_j + sum_(j=1)^3 sum_(k=1)^3 ((partial u_j)/(partial x_k) + (partial u_k)/(partial x_j) + sum_(i=1)^3 (partial u_i)/(partial x_j) (partial u_i)/(partial x_k)) dif x_j dif x_k
$
#pb()
toto dále upravíme na:
$
  abs(dif ar(sql(r)))^2 = abs(ar(r))^2 + sum_(j=1)^3 sum_(k=1)^3 ((partial u_j)/(partial x_k) + (partial u_k)/(partial x_j) + sum_(i=1)^3 (partial u_i)/(partial x_j) (partial u_i)/(partial x_k)) dif x_j dif x_k
$
vyjádříme pomocí *Levi-Cevitova* symbolu:
$
  abs(dif ar(sql(r)))^2 - abs(ar(r))^2 = sum_(j=1)^3 sum_(k=1)^3 2 epsilon_(j,k) dif x_j dif x_k
$
kde
$
  2 epsilon_(j,k) = (partial u_j)/(partial x_k) + (partial u_k)/(partial x_j) + sum_(i=1)^3 (partial u_i)/(partial x_j) dp (partial u_i)/(partial x_k)
$

představuje $3 times 3$ matici s indexy $j,k$, která je symetrická

Tato matice se nazývá *tenzor deformace*. Členy této matice jsou funkcí souřadnice $x_i$, pokud tuto funkci známe, můžeme pro každý bod kontinua určit 6 čísel $epsilon_11, epsilon_22, epsilon_33, epsilon_12 = epsilon_21, epsilon_13 = epsilon_31, epsilon_23 = epsilon_32$

Dále budeme předpokládat že deformace jsou malé. Poslední člen v tenzoru deformace můžeme zanedbat jako malou veličinu druhého řádu a psát:

$
  e_(j,k) = 1/2 ((partial u_j)/(partial x_k) + (partial u_k)/(partial x_j))
$

$
  ts(e) = dmat(
    e_11, e_12, e_13;
    e_21, e_22, e_23;
    e_31, e_32, e_33;
  )
$

Což je symetrický *tenzor malých deformací*

a můžeme formálně napsat

$
  abs(dif ar(sql(r)))^2 - abs(ar(r))^2 = sum_(j=1)^3 sum_(k=1)^3 2 e_(j,k) dif x_j dif x_k
$

Derivujeme složky tenzoru dle času

$
  (partial e_(i,j))/(partial t) = 1/2((partial^2 u_i)/(partial t partial x_j) + (partial^2 u_i)/(partial t partial x_i))
$

prohodíme pořadí derivování

$
  (partial e_(i,j))/(partial t) = 1/2((partial^2 u_i)/(partial x_j partial t ) + (partial^2 u_i)/(partial x_i partial t )) = 1/2((partial v_i)/(partial x_j) + (partial v_i)/(partial x_i))
$

dostáváme třetí výraz v *1. Helmholtzově větě*, nehraje v případě malých deformací roli, zde derivujeme dle proměnných $x_i$ nebo $sql(x)_i$

#pb()
tento výraz:

$
  D_(i,j) = 1/2((partial v_i)/(partial x_j) + (partial v_i)/(partial x_i))
$

nazýváme *tenzorem rychlosti deformace*

Uvažujeme změnu délky elementu, který v nedeformovaném stavu byl rovnoběžný s osou $x_1$. Element $dif x_1$ je vektor o složkách $vec(dif x_1, 0, 0)$

Platí
$
  abs(dif ar(sql(r)))^2 - abs(dif ar(r)) & = abs(dif(sql(r)))^2 - dif x_1 dif x_1 = 2 e_11 dif x_1 dif x_1 \
$

označíme
$
        dif x_1 dif x_1 & = l_0^2 "(před deformací)" \
  abs(dif ar(sql(r)))^2 & = l^2 "(po deformaci)" \
$

pak lze psát
$
          l^2 - l_0^2 & = 2 e_11 l_0^2 \
  (l^2 - l_0^2)/l_0^2 & = 2 e_11 \
$

deformace jsou malé, tedy $l =^. l_0$

a lze psát:
$
  (l^2 - l_0^2)/l_0^2 = ((l + l_0)(l - l_0))/l_0^2 = ((l - l_0)2l_0)/l_0^2 = (2(l-l_0))/l_0
$
a tedy
$
  e_11 =^. (l-l_0)/l_0
$

hodnota $e_11$ značí relativní změnu délky elementu, který byl původně rovnoběžný s osou $x_1$

pro smíšené index platí:

$
  ts(e) & = mat(
            e_11, e_12;
            e_21, e_22
          ) \
   e_11 & = e_22 = 0 \
$

#pb()

- 1. $vec(dif x_1, 0)$ původně $parallel x_1$
$
  dif sql(x)_1 &= dif x_1 + sum_(j=1)^3 (partial u_i)/(partial x_j) dif x_j =dif x_1 \
  dif sql(x)_2 &= dif x_2 + sum_(j=1)^3 (partial u_i)/(partial x_j) dif x_j = (partial u_2)/(partial x_1) dif x_1 + dif x_2 = (partial u_2)/(partial x_1) dif x_1\
$

tedy
$
  vec(dif x_1, 0) -> vec(dif x_1, (partial u_2)/(partial x_1) dif x_1)
$

- 2. $vec(0, dif x_2)$ původně $parallel x_2$
analogicky

$
  vec(0, dif x_2) -> vec((partial u_1)/(partial x_2) dif x_2, dif x_2)
$

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // ---- Geometry ----
  let O = (0, 0)
  let P = (1.8, 1.8)
  let dx1 = 5.0
  let dx2 = 5.0
  let du2 = 1.2 // (∂u2/∂x1) dx1
  let du1 = 1.4 // (∂u1/∂x2) dx2

  let P1 = (P.at(0) + dx1, P.at(1))
  let P1d = (P.at(0) + dx1, P.at(1) + du2)
  let P2 = (P.at(0), P.at(1) + dx2)
  let P2d = (P.at(0) + du1, P.at(1) + dx2)

  let a1 = calc.atan(du2 / dx1)
  let a2 = calc.atan(du1 / dx2)

  let blue = rgb("#2b2bb0")
  set-style(stroke: (paint: blue, thickness: 1pt), mark: (fill: blue))
  let draw-arrow(a, b, ..args) = line(a, b, mark: (end: "stealth", scale: 0.8), ..args)

  // ---- Coordinate axes ----
  draw-arrow(O, (8.2, 0))
  draw-arrow(O, (0, 8.2))
  content((8.2, -0.45), $x_1$)
  content((-0.5, 8.1), $x_2$)

  // ---- Base point (x1, x2) projections ----
  line((P.at(0), 0), P, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  line((0, P.at(1)), P, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  line((P.at(0), -0.12), (P.at(0), 0.12))
  line((-0.12, P.at(1)), (0.12, P.at(1)))
  circle(P, radius: 0.05, fill: blue, stroke: none)
  content((P.at(0) / 2, -0.45), $x_1$)
  content((-0.45, P.at(1) / 2), $x_2$)

  // ---- Reference infinitesimal vectors ----
  draw-arrow(P, P1)
  draw-arrow(P, P2)
  content((P.at(0) + dx1 / 2, P.at(1) - 0.5), $d x_1$)
  content((P.at(0) - 0.55, P.at(1) + dx2 / 2), $d x_2$)

  // ---- Deformed (sheared) vectors ----
  draw-arrow(P, P1d)
  draw-arrow(P, P2d)
  content((P.at(0) + 2.7, P.at(1) + 1.45), $(d x_1, (partial u_2)/(partial x_1) d x_1)$)
  content((P.at(0) + 2.75, P.at(1) + 3.3), $((partial u_1)/(partial x_2) d x_2, d x_2)$)

  // ---- Shear displacement components ----
  line(P1, P1d, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  line(P2, P2d, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))
  content((P1.at(0) + 1.0, P.at(1) + du2 / 2), $(partial u_2)/(partial x_1) d x_1$)
  content((P.at(0) + du1 / 2, P2.at(1) + 0.75), $(partial u_1)/(partial x_2) d x_2$)

  // ---- Shear angles α1 and α2 ----
  let r1 = 2.6
  let r2 = 2.2
  arc(P, start: 0deg, stop: a1, radius: r1, anchor: "origin")
  arc(P, start: 90deg - a2, stop: 90deg, radius: r2, anchor: "origin")
  content((P.at(0) + (r1 - 0.5) * calc.cos(a1 / 2), P.at(1) + (r1 - 0.5) * calc.sin(a1 / 2)), $alpha_1$)
  content(
    (P.at(0) + (r2 - 0.45) * calc.cos(90deg - a2 / 2), P.at(1) + (r2 - 0.45) * calc.sin(90deg - a2 / 2)),
    $alpha_2$,
  )
})

můžeme napsat:
$
  tg alpha_1 & = ((partial u_2)/(partial x_1) dif x_1)/(dif x_1) = (partial u_2)/(partial x_1) \
  tg alpha_2 & = ((partial u_1)/(partial x_2) dif x_2)/(dif x_2) = (partial u_1)/(partial x_2) \
$

#pb()

pro malé deformace platí
$
  tg alpha_1 & = alpha_1 = (partial u_2)/(partial x_1) \
  tg alpha_2 & = alpha_2 = (partial u_1)/(partial x_2) \
$

tedy

$
  (partial u_2)/(partial x_1) + (partial u_1)/(partial x_2) & = alpha_1 + alpha_2 \
$

a jelikož

$
  e_12 & = 1/2((partial u_1)/(partial x_2) + (partial u_2)/(partial x_1)) \
$

můžeme konečně napsat:

$
  2 e_12 & = alpha_1 + alpha_2 \
$

*Závěr:* smíšené složky tenzoru deformace $e_12$ jsou rovny polovině úhlu $alpha_1 + alpha_2$ o který se změní původně pravý úhel mezi elementy původně rovnoběžnými s osami $x_1, x_2$. Úhel $alpha_1 + alpha_2$ se nazývá *úhel smyku*.


== Síly v kontinuu
- objemové(tíha) $dif ar(G) = ar(g) dif m$
- plošné - způsobují deformaci

Plošné síly vytváří deformaci a posouvají částice kontinua z rovnovážných poloh. Průžné síly působí opačným směrem. Rovnovážný stav, kde se pružné síly vyrovnají plošným silám nazýváme *napjatým stavem*.

Uvažujeme situaci kdy máme v kontinuu kouli. Ta se vlivem plošných sil změní na elipsoid. Tyto síly jsou potřené k udržení elipsoidu v tomto deformovaném stavu. Rozdělíme elipsoid na nekonečně malé plochy a definujeme veličinu *napětí*.

$
  ar(T) = lim_(Delta S -> 0) = (Delta ar(F))/(delta S) = (dif ar(F))/(dif S)
$

- $ar(tau)$ ... smyk. napětí - $S dots ar(nu)$ normála
- $ar(sigma)$ ... tahové napětí - $S dots ar(nu)$ tečna

můžeme tedy napětí rozdělit do dvou složek

$
  ar(T)_n & = (dif ar(F)_n)/(dif S) \
  ar(T)_t & = (dif ar(F)_t)/(dif S) \
    ar(T) & = ar(T)_n + ar(T)_s \
$

Jednotka napětí je *Pascal*(Pa) - $[unit("pascal")] = unit("newton m-2")$

#pb()

Ukážeme, jak popsat napětí v nějakém bodě kontinua. Uvažujeme plošky vždy kolmé na nějakou osu souřadného systému dle obdélníků:

#cetz.canvas(length: 0.9cm, {
  import cetz.draw: *

  let blue = rgb("#2b2bb0")
  set-style(stroke: (paint: blue, thickness: 1pt), mark: (fill: blue))
  let draw-arrow(a, b, ..args) = line(a, b, mark: (end: "stealth", scale: 0.75), ..args)

  let draw-axes() = {
    draw-arrow((0, 0), (3.0, 0))
    draw-arrow((0, 0), (0, 3.0))
    draw-arrow((0, 0), (-1.7, -1.7))
    content((3.0, -0.45), $x_1$)
    content((0.45, 3.0), $x_2$)
    content((-1.45, -2.05), $x_3$)
  }

  let draw-patch(p0, p1, p2, p3, n: 6) = {
    line(p0, p1, p2, p3, close: true, fill: white)
    for i in range(1, n) {
      let t = i / n
      let a = (p0.at(0) + t * (p1.at(0) - p0.at(0)), p0.at(1) + t * (p1.at(1) - p0.at(1)))
      let b = (p3.at(0) + t * (p2.at(0) - p3.at(0)), p3.at(1) + t * (p2.at(1) - p3.at(1)))
      line(a, b, stroke: (paint: blue, thickness: 0.5pt))
    }
  }

  // ---- Panel 1: S1 (x2-x3 plane) ----
  group({
    let c = (-0.55, 0.2)
    let f = (1.75, 0.6)
    draw-arrow(c, (c.at(0) - f.at(0), c.at(1) - f.at(1)))
    draw-patch((0, 0), (-1.1, -1.1), (-1.1, 0.4), (0, 1.5))
    draw-axes()
    draw-arrow(c, (c.at(0) + f.at(0), c.at(1) + f.at(1)))

    content((-0.95, 1.25), $S_1$)
    content((1.45, 1.25), $arrow(F)^((1))$)
    content((-2.15, -0.95), $-arrow(F)^((1))$)
  })

  // ---- Panel 2: S2 (x1-x3 plane) ----
  group({
    translate((5.8, 0))
    let c = (0.35, -0.55)
    let f = (1.0, 1.75)
    draw-arrow(c, (c.at(0) - f.at(0), c.at(1) - f.at(1)))
    draw-patch((0, 0), (1.8, 0), (0.7, -1.1), (-1.1, -1.1))
    draw-axes()
    draw-arrow(c, (c.at(0) + f.at(0), c.at(1) + f.at(1)))

    content((0.95, -1.75), $S_2$)
    content((1.95, 0.95), $arrow(F)^((2))$)
    content((-0.1, -2.45), $-arrow(F)^((2))$)
  })

  // ---- Panel 3: S3 (x1-x2 plane) ----
  group({
    translate((11.6, 0))
    let c = (0.8, 0.75)
    let f = (-1.65, 0.35)
    draw-arrow(c, (c.at(0) - f.at(0), c.at(1) - f.at(1)))
    draw-patch((0, 0), (1.6, 0), (1.6, 1.5), (0, 1.5))
    draw-axes()
    draw-arrow(c, (c.at(0) + f.at(0), c.at(1) + f.at(1)))

    content((1.85, 1.85), $S_3$)
    content((-1.05, 1.65), $arrow(F)^((3))$)
    content((2.65, 0.9), $-arrow(F)^((3))$)
  })
})

Na jednotlivé plošky působí plošné síly $ar(F)^i$ $i in {1,2,3}$. Příslušné napětí budou:

$
  ar(T)^1 = ar(F)^1/S_1; sq ar(T)^2 = ar(F)^2/S_2; sq ar(T)^3 = ar(F)^3/S_3
$

Nyní uvažujme obecně orientovanou plošku $S$ dle obdélníku. Normálový vektor $ar(nu)$ bude jednotkový.

$
  abs(ar(nu)) = 1
$

Tato ploška tvoří s ploškami kolmými na osy čtyřstěn. V jednotlivých ploškách působí tedy síly(zvenku):

$
       ar(F)^1 & = ar(T)^1 S_1 \
       ar(F)^2 & = ar(T)^2 S_2 \
       ar(F)^3 & = ar(T)^3 S_3 \
  ar(F)^ar(nu) & = ar(T)^ar(nu) S \
               & + "objemová síla" \
$

Celkové síly působící na jehlan jsou součtem objemových a plošných sil, tedy:
$
  ar(F) & = - ar(T)^1 S_1 - ar(T)^2 S_2 - ar(T)^3 S_3 + ar(F)^ar(nu) S + V rho ar(g) \
  ar(F) & = - ar(F)^1 - ar(F)^2- ar(F)^3 + ar(F)^ar(v) + V rho ar(g) \
$

Velikosti plošek $S_i$ lze vyjádřit pomocí $S$ a složek vektoru $ar(nu) = vec(nu_1, nu_2, nu_3)$.

$
  S_i & = S nu_i \
  S_1 & = S nu_1 \
  S_2 & = S nu_2 \
  S_3 & = S nu_3 \
$

#pb()
Po dosazení dostaneme:

$
  ar(F) & = - ar(T)^1 S nu_1 - ar(T)^2 S nu_2 - ar(T)^3 S nu_3 + ar(T)^ar(nu) S + 1/3 rho ar(g) h S \
  ar(F) & = S(- ar(T)^1 nu_1 - ar(T)^2 nu_2 - ar(T)^3 nu_3 + ar(T)^ar(nu) + 1/3 rho ar(g) h) \
$

Čtyřstěn uvažujeme v rovnováze jestliže $ar(F) = 0$

tedy

$
  0 & = - ar(T)^1 nu_1 - ar(T)^2 nu_2 - ar(T)^3 nu_3 + ar(T)^ar(nu) + 1/3 rho ar(g) h \
$

uvažujeme limitní podmínku $h -> 0$

dostáváme:
$
             0 & = - ar(T)^1 nu_1 - ar(T)^2 nu_2 - ar(T)^3 nu_3 + ar(T)^ar(nu) \
  ar(T)^ar(nu) & = ar(T)^1 nu_1 + ar(T)^2 nu_2 + ar(T)^3 nu_3 \
$

po složkách:

$
  ar(T)_1^ar(nu) & = T_1^1 nu_1 + T_1^2 nu_2 + T_1^3 nu_3 \
  ar(T)_2^ar(nu) & = T_2^1 nu_1 + T_2^2 nu_2 + T_2^3 nu_3 \
  ar(T)_3^ar(nu) & = T_3^1 nu_1 + T_3^2 nu_2 + T_3^3 nu_3 \
$

můžeme zapsat pomocí matice!!!, pokud označím
$
  ar(T)^1 & = vec(T_1^1, T_2^1, T_3^1) = vec(tau_11, tau_12, tau_13) \
  ar(T)^2 & = vec(T_1^2, T_2^2, T_3^2) = vec(tau_21, tau_22, tau_23) \
  ar(T)^3 & = vec(T_1^3, T_2^3, T_3^3) = vec(tau_31, tau_32, tau_33) \
$

složkový zápis převedu do následujícího tvaru:
$
  T_i^ar(nu) & = T^1_i nu_1 + T^2_i nu_2 + T^3_i nu_3 \
  T_i^ar(nu) & = tau_(1,i) nu_1 + tau_(2,i) nu_2 + tau_(3,i) nu_3 \
  T_i^ar(nu) & = sum_(j=1)^3 tau_(j,i) nu_j \
$

#pb()
Čísla $tau_(i,j)$ můžeme spojit do tenzorové veličiny:

$
  ts(tau) & = dmat(
              tau_11, tau_12, tau_13;
              tau_21, tau_22, tau_23;
              tau_31, tau_32, tau_33;
            ) \
  ts(tau) & = dmat(
              sigma_11, tau_12, tau_13;
              tau_21, sigma_22, tau_23;
              tau_31, tau_32, sigma_33;
            ) \
$

což je *tenzor napětí*

A původní vztah vyjádříme jednoduše následovně:

$
  ar(T)^ar(nu) & = ts(tau) dp ar(nu) \
$

vidíme tedy, že ze znalosti napětí $ar(T)^i$ můžeme určit napětí $ar(T)^nu$ v libovolné plošce

#pb()
=== Význam tenzoru napětí
==== Diagonální složky
Uvažujme plošku kolmou na osu $x_1$ a sílu působící ve směru osy $x_1$.

Máme tedy:

$
  ar(F)^1 = vec(F, 0, 0) sq" a "sq ar(T)^1 = vec(F/S, 0, 0)
$

srovnáním s

$
  ar(T)^1 = vec(tau_11, tau_12, tau_13)
$

dostáváme
$
  F/S & = tau_11 \
$

analogicky pro osy $x_2$ a $x_3$ dostáváme

$
  tau_22 & = F_2/S \
  tau_33 & = F_3/S \
$

Složky $tau_(i i)$ tedy popisují napětí působící ve směru dané osy.
==== Nediagonální složky
Uvažujme plošku kolmou na osu $x_1$ a sílu působící tentokrát ve směru osy $x_2$.

Máme tedy:

$
  ar(F)^1 = vec(0, F, 0) sq" a "sq ar(T)^1 = vec(0, F/S, 0)
$

srovnáním dostáváme

$
  tau_12 & = F/S \
$

složka $tau_12$ tedy popisuje smykové napětí ve směru osy $x_2$ na plošku kolmou k $x_1$.

Analogické úvahy provedeme pro ostatní složky.

#pb()
=== Symetrie tenzoru napětí
Vyšetřovaná infinitesmiální část kontinua musí být v rovnováze, takže musí být celková síla i celkový moment síly roven 0. Tahové či tlakové síly se na protějších stranách infinitesimálního kvádříku vyrovnají. Síly vedoucí k smykovému napětí se rovněž vyrovnávají, ale k anulaci jejich momentu musí platit podmínka:

$
      tau_12 & = tau_21 \
      tau_13 & = tau_31 \
      tau_32 & = tau_23 \
  (tau_(i,j) & = tau_(j,k)) \
$

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  set-style(stroke: (paint: black, thickness: 1pt), mark: (fill: blue))
  let draw-arrow(a, b, ..args) = line(a, b, mark: (end: "stealth", scale: 0.8), ..args)

  // ---- Geometry ----
  let x0 = 1.7
  let y0 = 1.4
  let w = 2.6 // side a
  let h = 1.6 // side b
  let x1 = x0 + w
  let y1 = y0 + h
  let d = 0.35 // offset for shear stress arrows

  // ---- Coordinate axes ----
  draw-arrow((-0.6, 0), (5.8, 0))
  draw-arrow((0, -0.6), (0, 4.6))
  content((5.8, -0.45), $x_1$)
  content((-0.55, 4.4), $x_2$)

  // ---- Infinitesimal element (a × b) ----
  rect((x0, y0), (x1, y1))
  content((x0 + w / 2, y1 - 0.35), $a$)
  content((x1 - 0.35, y0 + h / 2), $b$)

  // ---- Shear stresses ----
  // Top: τ_21
  draw-arrow((x0 + 0.3, y1 + d), (x1 - 0.3, y1 + d))
  content((x0 + w / 2, y1 + d + 0.4), $tau_(21)$)

  // Bottom: -τ_21
  draw-arrow((x1 - 0.3, y0 - d), (x0 + 0.3, y0 - d))
  content((x0 + w / 2, y0 - d - 0.45), $-tau_(21)$)

  // Right: τ_12
  draw-arrow((x1 + d, y0 + 0.15), (x1 + d, y1 - 0.15))
  content((x1 + d + 0.55, y0 + h / 2), $tau_(12)$)

  // Left: -τ_12
  draw-arrow((x0 - d, y1 - 0.15), (x0 - d, y0 + 0.15))
  content((x0 - d - 0.65, y0 + h / 2), $-tau_(12)$)
})

Z toho nám vyplývá, že tenzor napětí je *symetrický* a můžeme ho jednoznačně určit pomocí 6 složek.

=== Hlavní osy tenzoru deformace
Prostě vlastní vektory, matice je symetrická, takže je očividně jednoduše diagonalizovatelná, musím si jí prostě otočit do báze vlastních vektorů.

#cetz.canvas(length: 1.2cm, {
  import cetz.draw: *

  // Styling
  let axis-style = (stroke: (paint: gray, thickness: 0.7pt, dash: "dashed"), mark: (end: ">", fill: gray, scale: 0.6))
  let stress-style(col) = (stroke: (paint: col, thickness: 1.4pt), mark: (end: "stealth", fill: col, scale: 0.75))
  let face-fill = rgb("#e2e8f0").transparentize(25%)
  let face-stroke = (paint: rgb("#334155"), thickness: 0.8pt)

  // Cube half-size and principal stress arrow lengths (proportional to |sigma_i|)
  let a = 0.75
  let s1 = 1.65 // sigma_1
  let s2 = 1.25 // sigma_2
  let s3 = 0.95 // sigma_3

  ortho(x: 28deg, y: -38deg, {
    // 1. Global reference frame (e_1, e_2, e_3)
    line((0, 0, 0), (2.6, 0, 0), ..axis-style)
    line((0, 0, 0), (0, 2.6, 0), ..axis-style)
    line((0, 0, 0), (0, 0, 2.6), ..axis-style)

    content((2.8, 0, 0), text(fill: gray)[$e_1$])
    content((0, 2.8, 0), text(fill: gray)[$e_2$])
    content((0, 0, 2.8), text(fill: gray)[$e_3$])

    // 2. Principal basis (eigenvectors n_1, n_2, n_3)
    group({
      // Rotation from global frame to principal frame
      rotate(z: 0deg, y: 180deg, x: 0deg)

      // Back faces (drawn first for painter's algorithm)
      line((-a, -a, -a), (a, -a, -a), (a, a, -a), (-a, a, -a), close: true, stroke: (
        paint: gray,
        dash: "dotted",
        thickness: 0.5pt,
      ))
      line((-a, -a, -a), (-a, a, -a), (-a, a, a), (-a, -a, a), close: true, stroke: (
        paint: gray,
        dash: "dotted",
        thickness: 0.5pt,
      ))
      line((-a, -a, -a), (a, -a, -a), (a, -a, a), (-a, -a, a), close: true, stroke: (
        paint: gray,
        dash: "dotted",
        thickness: 0.5pt,
      ))

      // Negative-face principal stresses (back)
      line((-a, 0, 0), (-a - s1 * 0.7, 0, 0), ..stress-style(rgb("#dc2626").lighten(35%)))
      line((0, -a, 0), (0, -a - s2 * 0.7, 0), ..stress-style(rgb("#16a34a").lighten(35%)))
      line((0, 0, -a), (0, 0, -a - s3 * 0.7), ..stress-style(rgb("#2563eb").lighten(35%)))

      // Visible front faces of the infinitesimal element
      // +x face (normal n_1)
      line((a, -a, -a), (a, a, -a), (a, a, a), (a, -a, a), close: true, fill: face-fill, stroke: face-stroke)
      // +y face (normal n_2)
      line((-a, a, -a), (a, a, -a), (a, a, a), (-a, a, a), close: true, fill: face-fill, stroke: face-stroke)
      // +z face (normal n_3)
      line((-a, -a, a), (a, -a, a), (a, a, a), (-a, a, a), close: true, fill: face-fill, stroke: face-stroke)

      // Positive-face principal stresses (eigenvalue * eigenvector)
      line((a, 0, 0), (a + s1, 0, 0), ..stress-style(rgb("#dc2626")))
      line((0, a, 0), (0, a + s2, 0), ..stress-style(rgb("#16a34a")))
      line((0, 0, a), (0, 0, a + s3), ..stress-style(rgb("#2563eb")))

      // Labels
      content((a + s1 + 0.35, 0, 0), text(fill: rgb("#dc2626"))[$sigma_1 n_1$])
      content((0, a + s2 + 0.35, 0), text(fill: rgb("#16a34a"))[$sigma_2 n_2$])
      content((0, 0, a + s3 + 0.35), text(fill: rgb("#2563eb"))[$sigma_3 n_3$])
    })
  })
})


#pb()

=== Podmínky rovnováhy kontinua
Máme kvádřík $a,b,c$, kde objemová síla:
$
  ar(F)^"OBJ" & = ar(G) dp V = rho a b c ar(g) \
$

a normálové síly mají tvar(kde P/L znamená pravá/levá respektive):
$
  F_1^P & = tau_11 (x_1 +a, x_2, x_3) b c \
  F_1^L & = -tau_11 (x_1, x_2, x_3) b c \
$
tedy
$
  F_1^(P L) & = (tau_11 (x_1 +a, x_2, x_3) -tau_11 (x_1, x_2, x_3) ) b c \
  F_1^(P L) & = (partial tau_11)/(partial x_1) a b c \
$
a tečné síly mají tvar(HD pro horní dolní, PZ pro přední zadní):
$
  F_1^(H D) & = (partial tau_21)/(partial x_2) a b c \
  F_1^(P Z) & = (partial tau_31)/(partial x_3) a b c \
$
a tedy plošné síly v kvádříku:
$
  F_1^"PLOŠ" & = sum_(j=1)^3 (partial tau_(j 1))/(partial x_j) a b c \
  F_2^"PLOŠ" & = sum_(j=1)^3 (partial tau_(j 2))/(partial x_j) a b c \
  F_3^"PLOŠ" & = sum_(j=1)^3 (partial tau_(j 3))/(partial x_j) a b c \
$
#important[$
  F_i^"PLOŠ" & = sum_(j=1)^3 (partial tau_(j i))/(partial x_j) a b c \
$]

pro rovnováhu musí plati:
$
  F_i^"PLOŠ" + F_i^"OBJ" & = 0 \
$
tedy pro i-tou složku:
$
  sum_(j=1)^3 (partial tau_(j i))/(partial x_j) a b c + ar(g)_i rho a b c & = 0 \
       (sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + ar(g)_i rho)a b c & = 0 \
                  sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + ar(G)_i & = 0 \
$

#pb()
Alternativní odvození pomocí Gaussovy-Ostrogradského věty:

Pro vektorovou funkci $ar(a)$ platí:

$
  integral.surf_ar(S) ar(a) dp ar(n) dif S = integral.triple_V nabla dp ar(a) dif V
$

tedy:

$
  integral.surf_ar(S) sum_(i=1)^3 a_i n_i dif S = integral.triple_V sum_(i=1)^3 (partial a_i)/(partial x_i) dif V
$

i-tá složka vektoru napětí na ploše s normálovým vektorem $ar(n)$ je:

$
  T_i^ar(n) & = sum_(j=1)^3 tau_(j i) n_j = tau^j_i n_j "(v Einsteinově notaci)" \
$

celková plošná síla v ploše $ar(S)$ je tedy:

$
  F_i^"PLOŠ" &= integral.surf_ar(S) sum_(j=1)^3 tau_(j i) n_j dif S = integral.triple_V sum_(j=1)^3 (partial tau_(j i))/(partial x_j) dif V\
$

celková objemová síla v $V$ je:
$
  F_i^"OBJ" & = integral.triple_V G_i dif V \
$

celková síla je tedy:

$
  F_i & = F^"PLOŠ"_i + F^"OBJ"_i \
  F_i & = integral.triple_V sum_(j=1)^3 (partial tau_(j i))/(partial x_j) dif V + integral.triple_V G_i dif V \
  F_i & = integral.triple_V (sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + G_i) dif V \
$

pro rovnováhu:
$
  F_i & = integral.triple_V (sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + G_i) dif V = 0 \
    0 & = sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + G_i \
$

což je rovnice rovnováhy kontinua

#pb()
=== Pohybová rovnice kontinua

Jestliže síly nejsou v rovnováze, pak lze psát:
$
  ar(F)^"PLOŠ" + ar(F)^"OBJ" != 0 = M ar(a)_s = rho a b c (dif^2 ar(u)_s)/(dif t^2)\
$

kde $ar(u)_s$ je vektor posunutí hmotného středu

pak limitním zmenšováním kvádříku dostaneme pohybovou rovnici kontinua:

#important(caption: "pohybová rovnice kontinua")[$
  sum_(j=1)^3 (partial tau_(j i))/(partial x_j) + ar(G)_i && = rho a b c (dif^2 ar(u_i))/(dif t^2) \
$]

nebo v integrálním tvaru pro oblast $V$ uzavřenou plochou $ar(S)$:
#important[$
  integral.triple_V ((partial tau_(j i))/(partial x_j) + ar(G)_i) dif V = integral.triple_V rho (dif^2 ar(u_i))/(dif t^2) dif V\
$]

#pb()
== Hookův zákon
Pro izotropní látky, malé deformace, lineární závislost...

platí:
$
  tau_(i j) & = sum_(k,l = 1)^3 c_(i j k l) e_(k l)
$

$ts(c)$ je tenzor 4. řádu - *tenzor elastických koeficientů*, který má $3^4 = 81$ složek

a $ts(e)$ je nám již známý tenzor malých deformací který má $3^2 = 9$ složek

jelikož jsou jsou ale tenzory symetrické, redukuje se počet nezávislých složek na $6^2 = 36$

dále se dá dokázat(na základě energetických úvah) že tenzor musí být symetrický i ve dvojicích složek $i,j$ a $k,l$, tedy počet nezávislých složek se redukuje dále na $21$ v případě krystalických soustav s nejnižší symetrií

s rostoucí symetrií se počet nezávislých složek redukuje dále, až pro největší symetrie jsou buďto $3$ nezávislé koeficienty, případně $2$ - Lamého konstanty

=== Pro izotropní látku - Lamého konstanty $lambda, mu$:
pro izotropní látky lze psát:
$
  tau_(i j) & = lambda delta_(i j) (e_11 + e_22 + e_33) + 2 mu e_(i j) \
$

kde $e_11 + e_22 + e_33 = tr ts(e)$ je invariantní (stopa) pro změnu souřadnicového systému!

např.

$
  tau_11 & = lambda delta_11 (e_11 + e_22 + e_33) + 2 mu e_(i j) = lambda (e_11 + e_22 + e_33) + 2 mu e_(i j) \
  tau_12 & = 2 mu e_(i j) \
$

#pb()
=== Základní úloha teorie pružnosti pro izotropní látky
Chceme nalézt napětí a deformaci v každém bodě tělesa, známe-li rozložení napětí a deformace na povrchu tělesa. To znamená najít složky tenzoru deformace a napětí pro každý bod tělesa, který splňuje podmínku rovnováhy a Hookův zákon:

$
  sum_(j=1)^3 pt(tau_(i,j))/pt(x_i) + G_i & = 0 \
                                tau_(i,j) & = lambda kd(i, j) (e_11 + e_22 + e_33) + 2 mu e_(i,j) \
$

Dostáváme 9 rovnic pro proměnné $tau_(i,j), e_(i,j)$. Mezi tenzorem malých deformací a vektorem posunutí platí vztah:

$
  e_(i,j) & = 1/2(pt(u_i)/pt(x_j) + pt(u_j)/pt(x_i))
$

a objemové síly považujeme za známé.

Máme tedy devět parciálních diferenciálních rovnic, musíme zadat okrajové podmínky $u_(i,j)$ na povrchu tělesa, ze kterých jsme schopni vypočítat složky $e_(i,j)$(pomocí vztahu výše) a $tau_(i,j)$(pomocí Hookova zákona).

Důležité je využití *Saint-Venantova* principu, který umožňuje zjednodušení zadání okrajových podmínek.

Ten říká, že stav napětí a deformace v bodech tělesa dostatečně vzdálených od povrchu, na kterém působí vnější síly, je téměř stejný, nahradíme-li jedno rozložení sil druhým rozložením sil o stejné výsledné síle a momentu sil.

Tedy např. při tlakové zkoušce, kdy působíme na vzorek přes svorky, uvažujeme místo toho síly $ar(F)$ a $-ar(F)$ působící v čelních plochách vzorku.

#pb()
=== Tlak a tah tyče

#cetz.canvas(length: 1.25cm, {
  import cetz.draw: *

  // Helper: 3D circle in the YZ plane at x = x0
  let yz-circle(x0, r, n: 48) = range(n).map(i => {
    let th = i * 360deg / n
    (x0, r * calc.cos(th), r * calc.sin(th))
  })

  // Helper: 3D arc in the YZ plane at x = x0
  let yz-arc(x0, r, start, stop, n: 24) = range(n + 1).map(i => {
    let th = start + (stop - start) * i / n
    (x0, r * calc.cos(th), r * calc.sin(th))
  })

  let rod-len = 2.6
  let R = 0.85
  let a = 0.36 // Infinitesimal cube half-size

  let rod-stroke = (paint: rgb("#64748b"), thickness: 0.75pt)
  let rod-fill = rgb("#cbd5e1").transparentize(70%)
  let cube-fill = rgb("#e2e8f0").transparentize(15%)
  let cube-stroke = (paint: rgb("#1e293b"), thickness: 0.7pt)
  let s1-style = (
    stroke: (paint: rgb("#dc2626"), thickness: 1.5pt),
    mark: (end: "stealth", fill: rgb("#dc2626"), scale: 0.75),
  )
  let null-style = (
    stroke: (paint: rgb("#2563eb"), thickness: 1.1pt, dash: "dashed"),
    mark: (end: "stealth", fill: rgb("#2563eb"), scale: 0.65),
  )
  let load-style = (
    stroke: (paint: rgb("#475569"), thickness: 1.0pt),
    mark: (end: ">", fill: rgb("#475569"), scale: 0.6),
  )

  ortho(x: 20deg, y: -30deg, {
    // 1. Back cap of the rod (x = -rod-len)
    line(..yz-circle(-rod-len, R), close: true, fill: rod-fill, stroke: (
      paint: rgb("#94a3b8"),
      dash: "dashed",
      thickness: 0.6pt,
    ))

    // Rod silhouette generators (top/bottom in projected view)
    line((-rod-len, 0, R), (rod-len, 0, R), stroke: rod-stroke)
    line((-rod-len, 0, -R), (rod-len, 0, -R), stroke: rod-stroke)

    // Left uniaxial tensile load arrows
    for z in (-0.45, 0, 0.45) {
      line((-rod-len - 0.1, 0, z), (-rod-len - 0.85, 0, z), ..load-style)
    }
    content((-rod-len - 1.1, 0, 0), text(fill: rgb("#475569"))[$F$])

    // 2. Degenerate transverse eigenplane (sigma_2 = sigma_3 = 0)
    line(..yz-circle(0, 1.35), close: true, fill: rgb("#3b82f6").transparentize(88%), stroke: (
      paint: rgb("#3b82f6").transparentize(40%),
      dash: "dotted",
      thickness: 0.7pt,
    ))

    // 3. Infinitesimal stress element at origin
    // -x principal stress (behind cube)
    line((-a, 0, 0), (-a - 1.25, 0, 0), ..s1-style)

    // Visible front faces of the cube
    line((a, -a, -a), (a, a, -a), (a, a, a), (a, -a, a), close: true, fill: cube-fill, stroke: cube-stroke)
    line((-a, a, -a), (a, a, -a), (a, a, a), (-a, a, a), close: true, fill: cube-fill, stroke: cube-stroke)
    line((-a, -a, a), (a, -a, a), (a, a, a), (-a, a, a), close: true, fill: cube-fill, stroke: cube-stroke)

    // +x principal stress (unique eigenvector n_1, eigenvalue sigma_1 > 0)
    line((a, 0, 0), (a + 1.45, 0, 0), ..s1-style)
    content((a + 1.75, 0, 0.25), text(fill: rgb("#dc2626"))[$sigma_1 n_1$])

    // Arbitrary orthonormal basis (n_2, n_3) in the zero-stress eigenplane
    line((0, a, 0), (0, 1.65, 0), ..null-style)
    line((0, 0, a), (0, 0, 1.65), ..null-style)
    content((0, 1.95, 0), text(fill: rgb("#2563eb"))[$n_2$])
    content((0, 0, 1.9), text(fill: rgb("#2563eb"))[$n_3$])
    content((0, -1.55, 1.15), text(size: 8.5pt, fill: rgb("#2563eb"))[$sigma_2 = sigma_3 = 0$])

    // 4. Front cap of the rod (x = +rod-len)
    line(..yz-circle(rod-len, R), close: true, fill: rod-fill, stroke: rod-stroke)

    // Right uniaxial tensile load arrows
    for z in (-0.45, 0, 0.45) {
      line((rod-len + 0.1, 0, z), (rod-len + 0.85, 0, z), ..load-style)
    }
    content((rod-len + 1.1, 0, 0), text(fill: rgb("#475569"))[$F$])
  })
})

Nazýváme $display((l-l_0)/l_0)$ relativním prodloužením tyče ve směru $x_1$, pak tedy

$
    e_11 & = 1/E tau_11 \
  tau_11 & = E e_11 \
$

kde $E$ je *Youngův modul* a $inv(E)$ je poddajnost(compliance).

Pro tlak a tah se jen mění znaménko relativního prodloužení, musíme pak podle toho měnit znaménka $e_11$ a $tau_11$.


#pb()
=== Smyk
#cetz.canvas({
  import cetz.draw: *

  let w = 3.6
  let h = 4.6
  let sh = 1.6

  let A = (0, 0)
  let B = (w, 0)
  let C = (w + sh, h)
  let D = (sh, h)

  let edge-arrow(p, q, t0, t1, off) = {
    let dx = q.at(0) - p.at(0)
    let dy = q.at(1) - p.at(1)
    let l = calc.sqrt(dx * dx + dy * dy)
    let nx = dy / l
    let ny = -dx / l
    let s = (p.at(0) + t0 * dx + off * nx, p.at(1) + t0 * dy + off * ny)
    let e = (p.at(0) + t1 * dx + off * nx, p.at(1) + t1 * dy + off * ny)
    line(s, e, mark: (end: ">"), stroke: 0.9pt)
  }

  // filled deformed shape
  line(A, B, C, D, close: true, fill: blue.lighten(85%), stroke: none)

  // undeformed reference rectangle
  line(A, B, C, D, close: true, stroke: (paint: gray.darken(15%), thickness: 0.6pt, dash: "dashed"))

  // outline of the sheared shape
  line(A, B, C, D, close: true, stroke: (paint: blue.darken(30%), thickness: 0.9pt))

  // angle gamma measured from the y axis
  let ang = calc.atan2(h, sh)
  arc((0, 2), start: 90deg, stop: 90deg - ang, radius: 2, stroke: (paint: black, thickness: 0.7pt))
  let mid = (ang + (calc.pi / 2) * 1rad) / 2
  line((0, 0), (0, 5), mark: (end: ">"))
  line((0, 0), (5, 0), mark: (end: ">"))
  content((5, 0.3), [$x$], anchor: "center")
  content((0.2, 1.5), [$gamma$], anchor: "center")

  // shear stress arrows on the four faces
  edge-arrow(A, B, 0.8, 0.2, 0.4)
  edge-arrow(B, C, 0.5, 0.9, 0.4)
  edge-arrow(C, D, 0.8, 0.2, 0.4)
  edge-arrow(D, A, 0.1, 0.5, 0.4)

  content((3.4, h + 0.4), [$tau$], anchor: "south", padding: 0.12)
  content((0, h), [$y$], anchor: "south-east", padding: 0.1)
})

Hookův zákon platí i pro smyk, pak

$
  gamma & = 1/G F/S \
$

kde $G$ je *modul ve smyku*(*shear modulus*).

Pak platí:
$
  e_12 & = 1/2(alpha_1 + alpha_2) = 1/2 gamma \
$

Lze tedy psát:
$
  2 e_12 & = 1/G tau_12 \
  tau_12 & = 2 e_12 G \
$

=== Poznámky
==== Vztah mezi Lamého konstantami a moduly
$
  E & = (mu (3 lambda + 2 mu))/(lambda + mu) \
  G & = mu \
$

==== Souvislost $G$ a $E$
$
  G in span(E/3, E/2)
$

==== Poměr prodloužení a příčného zkrácení
máme deformaci v $x_1$ s $e_22 = e_33$ -  Tento vztah ukazuje, že při prodlužování v jednom směru dochází k zkracování v příčném směru.
$
  abs(e_22/e_11) & = lambda/(2 lambda + mu) = mu_p = "Poissonova konstanta/poměr" \
            mu_p & = E/(2 G) -1 \
$


#pb()
==== Všestranný tlak
na všechny strany kvádru působí kolmý tlak $P$, ten v jednom směru způsobí podélné zkrácení $e$ a ve dvou směrec podélné prodloužení $eta$

$
  a,b,c -> a', b', c'
$
pak pro rozměry platí:
$
  a' & = a (1-e + 2 eta) \
  b' & = b (1-e + 2 eta) \
  c' & = c (1-e + 2 eta) \
$

a tedy pro objem platí:
$
  V' & = V (1- epsilon + 2 eta)^3 \
     & "zanedbáme malé hodnoty" \
  V' & = V (1 - 3(epsilon - 2eta)) \
$

tedy
$
  (V' - V)/V & = (Delta V)/V = - 3 (epsilon - 2 eta) = -3 (1/E - (2 mu_p)/E)P \
             & = -3 (1-2 mu_p)/E P "Hookeův zákon - napětí úměrné tlaku"
$

definujeme stačitelnost

$
  gamma & = (Delta V)/V dp 1/P \
      K & = 1/gamma = E/(3 (1- 2 mu_p)) "objemový modul pružnosti"
$

dosazení za $mu_p$

$
  K & = (G E)/(3 (3 G - E)) = (3 lambda + 2 mu)/3 \
$

#pb()
== Plastická deformace
Výsledkem deformačního testu je deformační křivka:

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let slope = 2.5
  let p-u = (1.10, 2.75)
  let p-e = (1.31, 3.15)
  let p-02 = (2.00, 3.76)
  let p-m = (4.20, 4.10)
  let p-f = (7.70, 3.18)

  let eps-02 = 0.50
  let eps-f = p-f.at(0) - p-f.at(1) / slope

  let guide-style = (thickness: 0.5pt, dash: (4pt, 3pt))
  let axis-style = (thickness: 0.9pt)

  // Axes
  line((0, 0), (8.5, 0), stroke: axis-style, mark: (end: ">", length: 0.35, width: 0.22))
  line((0, 0), (0, 6.5), stroke: axis-style, mark: (end: ">", length: 0.35, width: 0.22))

  content((8.4, 0), $epsilon$, anchor: "north", padding: 0.35)
  content((0, 6.35), $sigma$, anchor: "west", padding: 0.4)

  // Curve 1 (engineering stress-strain)
  merge-path(stroke: 1pt, {
    line((0, 0), p-u)
    bezier(p-u, p-m, (1.6, 4.0), (2.8, 4.1))
    bezier(p-m, p-f, (5.8, 4.1), (7.0, 3.85))
  })
  content((8.2, 3.35), [1])

  // Curve 2 (true stress-strain)
  merge-path(stroke: (thickness: 1pt, dash: (5pt, 4pt)), {
    bezier(p-u, (4.5, 4.55), (1.7, 4.25), (3.1, 4.35))
    bezier((4.5, 4.55), (7.0, 5.30), (5.9, 4.75), (6.4, 4.90))
  })
  content((7.4, 5.10), [2])

  // Horizontal dashed guides and stress labels
  for (pt, lbl) in (
    (p-u, $sigma_u " - mez úměrnosti"$),
    (p-e, $sigma_E " - mez pružnosti"$),
    (p-02, $sigma_(02) " - smluvní mez pružnosti"$),
    (p-m, $sigma_m " - mez pevnosti"$),
  ) {
    line((0, pt.at(1)), pt, stroke: guide-style)
    content((0, pt.at(1)), lbl, anchor: "east", padding: 0.2)
  }

  // Parallel offset (0.2% proof stress) and elastic unloading lines
  line((eps-02, 0), p-02, stroke: guide-style)
  content((eps-02 - 0.15, 0), $epsilon = 0,002$, anchor: "north-west", padding: 0.2)

  line((eps-f, 0), p-f, stroke: (thickness: 0.5pt, dash: (6pt, 5pt)))
  content((eps-f, 0), $epsilon_f$, anchor: "north", padding: 0.2)
})

#pb()
== Mechanika tekutin
Tekutiny dále dělíme na kapaliny a plyny. Obecná charakteristika tekutin je to, že částice nejsou vázány do nějaké rovnovážné polohy, mohou tedy svou vzájemnou polohu měnit. Hlavním důsledkem je to, že se v nich nemůže trvale udržet smykové napětí, pro tekutinu v rovnováze smykové napětí vymizí.

Rozdíl mezi kapalinami a plyny je v jejich stlačitelnosti - kapaliny jsou velice málo stlačitelné ve srovnání s plyny. V řadě případů si dokonce vystačíme s představou *dokonalé tekutiny*.

Máme následující kategorie:
+ *Dokonalá(ideální) kapalina*
  - absolutně nestlačitelná
  - bez vnitřního tření - zachování mechanické energie
  - nevírové proudění
+ *Reální kapalina*
  - vnitřní tření - při pohybu se vyskytuje smykové napětí mezi jednotlivými vrstvami kapaliny
  - nezachovává se mechanická energie
  - málo stlačitelná
  - dokonale pružná
  - proudění vírové
  - dělí se ještě na *newtonovské* a *nenewtonovské*
+ *Dokonalý plyn*
  - volná soustava hmotných bodů
  - dokonale stlačitelný

== Kinematika tekutin
Nejprve pro ideální tekutiny. Pro popis proudění tekutin používáme Eulerův popis - zavádíme *proudnice* a *vektorové pole rychlosti*.

Trubicový útvar, jehož plášť je tvořen proudnicemi nazýváme *proudovou trubicí*. A vnitřek elementární proudové trubice pak *proudovým vláknem*.

Označme nějaký příčný průžez proudové trubice $S$. Pokud bude v průřezu všude stejný vektor rychlosti, pak proteče v elementárním čase $dif t$

$
  dif m & = rho S v dif t \
$

a podíl

$
  (dif m)/(dif t) & = rho S v = Q_m \
$

označujeme *hmotnostním průtokem* - $[Q_m] = unit("kilogram second-1")$

a veličinu

$
  Q_V & = Q_m/rho
$

*objemovým průtokem* - $[Q_V] = unit("meter3 second-1")$

#pb()
Pokud není v každém bodě zvoleného průřezu $ar(S)$ rychlost částic $ar(v)$ stejná, pak zavedeme elementární toky $dif Q_m$ a $dif Q_V$ elementárními průřezy $dif ar(S)$(orientovány normálou $ar(nu)$, tedy $dif ar(S) &= ar(nu) dif S$ a mohou mít vůči vektoru $ar(v)$ libovolnou orientaci).

Pro element hmotnostního toku pak platí:

$
  dif Q_m = rho ar(v) dif ar(S) = rho v dif S cos alpha
$

integrací přes $S$ pak dostáváme:

$
  Q_m & = integral.double_S dif Q_m = integral.double_S rho ar(v) dif ar(S) \
$

Uvažujme nyní hmotnostní tok uzavřenou plochou $S$, která uzavírá objem tekutiny $V$ o hmotnosti

$
  m & = integral.triple_V rho dif V \
$

Hmotnostní tok uzavřenou plochou směrem ven se pak musí rovnat úbytku tekutiny v objemu $V$ za jednotku času - tedy $- (dif m)/(dif t)$. Pak platí integrálně

#important[$
  integral.surf_S(V) dif Q_m & = integral.surf_S(V) rho ar(v) dif ar(S) = - (dif m)/(dif t) = - integral.triple_V pt(rho)/pt(t) dif V
$]

Tento vztah se nazývá *rovnicí kontinuity* a představuje zákon zachování hmotnosti pro tekutiny.

Tento vztah můžeme upravit použitím *Gaussovy-Ostrogradského* věty na následující vztah:

#important[$
  integral.surf_S(V) rho ar(v) dif ar(S) & = integral.triple_V nabla dp (rho ar(v)) dif V
$]

porovnáním posledních dvou vztahů dostáváme vztah pro divergenci tekutiny

#important[$
  nabla dp rho ar(v) & = - pt(rho)/pt(t)
$]

je-li proudění ustálené - $rho = "konst"$, platí $nabla dp rho ar(v) = rho nabla dp ar(v) => nabla dp ar(v) = 0$.

Při ustáleném proudění bude tedy hmotnostní průtok libovolným průžezem proudové trubice konstantní. Budou-li $rho$ a $ar(v)$ v celém průřezu konstantní, bude platit:

$
  Q_m & = rho S v = "konst"
$

a u nestlačitelné kapality bude navíc platit

$
  Q_V & = S v = "konst"
$
#pb()
=== Hydrostatika a aerostatika

Silové působení v tekutině, která je v klidu vůči např. nádobě se dá charakterizovat *tlakem*. Tento tlak se nazývá *hydrostatický*, resp. *aerostatický* a jeho zdrojem může být tíhová síla, setrvačné síly nebo vnější silové působení. Tento tlak podléhá *Pascalovu zákonu* - působí-li na tekutinu vnější tlak v jednom směru, pak uvnitř tekutiny působí v každém místě stejný tlak ve všech směrech.

Absence smykového napětí totiž znamená, že silové působení na nějaký kulový objem v tekutině nevede k jeho trvalé deformaci na elipsoid, ale pouze na změnu poloměru podle stlačitelnosti, což znamená přítomnost normálových napětí, které mají všude stejnou velikost.

Uvažujme nyní nestlačitelnou kapalinu v nádobě a tíhovém poli. Vydělme v kapalině hranol výšky $k$ a podstavy $S$. Tlaková síla, působící na dno nádoby bude:

$
  F & = rho g h S \
$

a tlak
$
  P = F/S = rho g h\
$

Hydrostatický tlak tedy nezávisí na průřezu svislého sloupce kapaliny, ani na množství kapaliny v nádobě, ani na průřezu nádoby.

Jestliže máme kapalinu v nádobě, na kterou zhora působí atmosférický tlak, pak tlak na dnu nádoby bude:
$
  P & = P_A + rho g h \
$

Důsledkem hydrostatického tlaku způsobeného vlastní tíhou tekutiny je *Archimédův zákon*.

Mějme kvádr o velikostech $x,y,z$ ponořený do kapaliny. Pak se tlakové síly na jeho boční strany vyrovnají.

Síla na horní stranu je $F_1 &= P x z$.

Síla na dolní stranu je $F_2 &= (P + Delta P) x z = P x z + rho g x y z = F_1 + rho g V$

A tedy je válec nadlehčován sílou $F = F_2 - F_1 = rho g V$

#pb()
==== Atmosférický tlak
Demonstrován Toricelliho pokusem se rtutí...

Při malých výškových rozdílech lze určit jako tlak kapaliny, při větších rozdílech je třeba vzít v potaz pokles hustoty s rostoucí výškou.

Tento pokles můžeme za nepřesného předpokladu konstantní teploty vyjádřit dle *Boyle-Mariottova* zákona - $P_0 V_0 = P V$

$
  P_0 m/rho_0 = P m/rho -> rho = rho_0 P/P_0\
$

úbytek tlaku $dif P$ s přírůstkem výšky $dif y$

$
      dif P & = - rho g dif y = - rho_0/P_0 P g dif y \
  (dif P)/P & = - rho_0/P_0 g dif y \
$

integrujeme v mezích $p_0 -> p$ a $y_0 -> y$

$
  integral_(P_0)^P (dif P)/P & = - rho_0/P_0 g integral_(y_0)^y dif y \
                    ln P/P_0 & = - rho_0/P_0 (y-y_0) = -rho_0/P_0 g Delta h \
$
#important[$
  P = P_0 e^(-(rho_0 g Delta h)/P_0)
$]

dostáváme tedy *Barometrickou rovnici* podle které klesá tlak s výškou v exponenciální závislosti.

#pb()
=== Hydrodynamika a aerodynamika ideální tekutiny
Pohybová rovnice kontinua v diferenciálním tvaru upravená pro tekutiny - *Eulerova hydrodynamická rovnice*

Z té asi nějak odvodíme *Bernoulliho rovnici* - zákon zachování mechanické energie pro tekutiny.

odvození z energetických úvah ve skriptech

$
  1/2 rho v_2^2 + rho g h_2 + p_2 ' & = 1/2 rho v_1^2 + rho g h_1 + p_1 '
$

platí pro jednotkový objem


==== Důsledky Bernoulliho rovnice
- tlak v kapalině, které je v klidu je vyšší, než tlak v kapalině, která se pohybuje
  - $p'' = p - p'$ hydrodynamický tlak
- tlak v proudící kapalině klesá s rychlostí kapaliny - *hydrodynamický paradox*
- s úpravami(jestliže vezmeme v potaz stlačitelnost) lze použít i pro plyny


==== Proudění reálné kapaliny
V ideální kapalině neexistuje vnitřní tření a rychlost proudění je všude stejná, v reálné kapalině tření působí a kapalina proudí nejrychleji  uprostřed "trubice", těsně u stěn je rychlost nulová.

Působením třecích sil vzniká tzv. tečné napětí:

$
  tau & = eta (dif v)/(dif y); sq [eta] = unit("Pa second")
$

kde $eta$ je *dynamická viskozita*.

Kapaliny splňující tento vztah se nazývají *Newtonovské*. $eta$ závisí primárně na teplotě dle empyrického vztahu

$
  eta & = A e^(B/T)
$

Někdy se užívá také *kinematická viskozita*:

$
  nu = eta/rho; sq [nu] = unit("meter2 second-1")
$

#pb()

#cetz.canvas({
  import cetz.draw: *

  let pipe-w = 4.6
  let pipe-h = 3.0
  let box-x1 = 0.8
  let box-x2 = 3.0
  let box-y1 = 0.65
  let box-y2 = 2.35

  // Helper to draw the pipe walls and control volume ABCD
  let draw-base(offset-x) = {
    group(name: "base", {
      translate((offset-x, 0))
      // Pipe walls
      line((0, 0), (pipe-w, 0), stroke: 1.2pt)
      line((0, pipe-h), (pipe-w, pipe-h), stroke: 1.2pt)

      // Control volume ABCD
      rect((box-x1, box-y1), (box-x2, box-y2), stroke: 1pt)
      content((box-x1 - 0.1, box-y1 - 0.1), [$A$], anchor: "north-east")
      content((box-x2 + 0.1, box-y1 - 0.1), [$B$], anchor: "north-west")
      content((box-x2 + 0.1, box-y2 + 0.1), [$C$], anchor: "south-west")
      content((box-x1 - 0.1, box-y2 + 0.1), [$D$], anchor: "south-east")
    })
  }

  // --- Left: Ideal fluid (ideální kapalina) ---
  draw-base(0)
  for y in (0.15, 1.0, 2.0, 2.85) {
    line((0, y), (3.8, y), mark: (end: ">"), stroke: 0.8pt)
  }
  content((4.0, 1.5), [$arrow(v) = "konst."$], anchor: "west")
  content((pipe-w / 2, -0.6), [ideální kapalina], anchor: "north")
  line((3.8, 3), (3.8, 0))

  // --- Right: Real fluid (reálná kapalina) ---
  let rx = 7.2
  draw-base(rx)

  // Parabolic velocity profile u(y) = u_max * (1 - ((y - H/2) / (H/2))^2)
  let h-mid = pipe-h / 2
  let u-max = 1.1
  let profile-pts = ()
  for i in range(0, 31) {
    let y = pipe-h * (i / 30)
    let x = rx + u-max * (1 - calc.pow((y - h-mid) / h-mid, 2))
    profile-pts.push((x + 3.5, y))
  }
  line(..profile-pts, stroke: 0.9pt)

  // Streamline arrows matching the parabolic profile
  for y in (0.15, 1.0, 2.0, 2.85) {
    let x-end = rx + u-max * (1 - calc.pow((y - h-mid) / h-mid, 2)) + 3.5
    line((rx, y), (x-end, y), mark: (end: ">"), stroke: 0.8pt)
  }

  content((rx + u-max + 0.2, 1.5), [$arrow(v) != "konst."$], anchor: "west")
  content((rx + pipe-w / 2, -0.6), [reálná kapalina], anchor: "north")
})


Spočteme pro oba případy křivkový integrál $ar(v)$ přes $A B C D$ - tzv cirkulaci $ar(v)$:

$
  limits(integral.cont)_(A B C D) ar(v) dp dif ar(r) & = integral_A^B ar(v) dp dif ar(r) + integral_B^C ar(v) dp dif ar(r) + integral_C^D ar(v) dp dif ar(r) + integral_D^A ar(v) dp dif ar(r)
$

pro $B C$ a $D A$ je $ar(v) perp ar(r)$, tedy $ar(v) dp ar(r) = 0$

pro ideální kapalinu jsou očividně i zbylé dva integrály nulové, a tedy platí:

$
  nabla times ar(v) = 0
$

pro reálnou kapalinu očividně zbylé dva integrály nejsou nulové(bez toh aniž by se kdokoliv obtěžoval s vysvětlením) a tedy obecně platí

$
  nabla times ar(v) != 0
$

je-li cirkulace nenulová, vytvářejí se v kapalině víry

Dělíme typy proudění:
- *Laminární*
  - malá rychlost proudění, mikroskopické víry, kapalina se nepromíchává
- *Přechodové a turbulentní*
  - vyšší rychlost proudění, makroskopické víry, kapalina se promíchává, nepravidelná rychlost částic kapaliny



#pb()
====== Laminární proudění potrubím

Rozebereme proudění kapaliny potrubím o poloměru $r$ a délce $Delta l$

Proudění uvažujeme ve směru osy $x_1$ a jeho rychlost se mění od $0$ na kraji do $v_max$ uprostřed.
Na kapalinu působí tlakové síly a síly vnitřního tření

Uvažujeme element kapaliny ve tvaru válce o poloměru $y$ a délce $Delta l$. Výsledná tlaková síla bude $(p_1 ' > p_2 ')$ - úbytek tlaku v důsledku proudění:

$
  F_p & = pi y^2 (p_1 ' - p_2 ') = pi y^2 Delta p' \
$

Síla vnitřního tření bude dána součinem součinitele tečného napětí a *povrchu stěn* válce:

$
  F_t & = 2pi Delta l tau
$

Při ustáleném laminárním proudění bude

$
              F_t & = F_p \
  pi y^2 Delta p' & = 2 pi y Delta l tau \
     y^2 Delta p' & = 2 y Delta l tau \
$

Dosadíme $tau &= - eta (dif v)/(dif y)$(rychlost bude klesat s rostoucím $y$), dostaneme:

$
    y^2 Delta p' & = - 2 y Delta l eta (dif v)/(dif y) \
           dif v & = - (y Delta p' dif y)/(2 Delta l eta ) \
  integral dif v & = - integral (y Delta p' dif y)/(2 Delta l eta ) \
               v & = - (Delta p')/(4 Delta l eta ) y^2 + C \
$

$C$ určíme z okrajových podmínek:

$
                                         v(r) & = 0 \
  - (Delta p' dif y)/(4 Delta l eta ) r^2 + C & = 0 \
                                            C & = (Delta p')/(4 Delta l eta ) r^2 \
$

a tedy vzorec pro rychlost ve vzdálenosti $y$ od středu:

$
  v & = (Delta p')/(4 Delta l eta ) (r^2 - y^2) \
$

#pb()

Ještě určíme objemový průtok $Q_V$ tak, že průřez kolmý k směru proudění rozdělíme na elementární mezikruží o ploše $dif S &= 2 pi y dif y; sq y in span(0, r)$

Pak integrujeme:

$
           dif Q_V & = v dif S = (Delta p')/(4 Delta l eta ) (r^2 - y^2) 2 pi y dif y \
  integral dif Q_V & = integral (Delta p')/(4 Delta l eta ) (r^2 - y^2) 2 pi y dif y \
               Q_V & = (Delta p')/(4 Delta l eta ) integral (r^2 - y^2) 2 pi y dif y \
               Q_V & = 2pi (Delta p')/(4 Delta l eta ) integral (y r^2 - y^3) dif y \
               Q_V & = 2pi (Delta p')/(4 Delta l eta ) [(r^2 y^2)/2 - y^4/4]_0^r \
               Q_V & = (pi Delta p')/(8 Delta l eta ) r^4 \
$

Výrazná závislost $Q_V$ na $r$!

Definujeme ještě střední rychlost proudění:

$
  avg(v) & = (4 Q_V)/(pi d^2) = (4 Q_V)/(pi 4 r^2) = Q_V/(pi r^2) \
$

Odvozený vztah se nazývá *Hagen-Poiseuillův zákon*, platí pouze pro laminární proudění.

#theorem(title: "Hagen-Poiseuille")[
  $
    avg(v) & = Q_m/S \
    avg(v) & = Q_m/(pi r^2) \
    avg(v) & = ((pi Delta P ')/(8 Delta l eta) r^4)/(pi r^2) \
  $
  #important[$
    avg(v) & = (Delta P ')/(8 Delta l eta) r^2 \
  $]
]



#pb()

====== Stokesův zákon
#theorem(title: "Stokesův zákon")[
  Pohybuje-li se těleso v tekutině, klade tekutina jeho pohybu odpor, který je při pomalé rychlosti úměrný její velikosti. Pro kouli o poloměru $r$ pohybující se pomalu rychlostí $v$ v neohraničeném prostředí tekutiny odvodil Stokes vztah:

  $
    F & = 6 pi eta r v \
  $
]

Padá-li koule kapalinou, poroste její rychlost až do chvíle kdy se odporová síla vyrovná s sílo tíhovou. Koule dosáhne mezní rychlosti $v_m$, pro kterou platí

$
                 V(rho_k-rho_t)g & = 6 pi eta r v_m \
  (V(rho_k-rho_t)g)/(6 pi eta r) & = v_m \
                             v_m & = 2/9 (g r^2 (rho_k - rho_t))/eta \
$

Mezní rychlost klesá s druhou mocninou poloměru koule, volného pádu kuliček lze využít k měření dynamické viskozity kapaliny.


====== Bezrozměrná charakterizace proudění
*Reynoldsovo číslo* - poměr střední hodnoty kinetické energie v jednotkovém objemu a práce potřebné na překonání odporových sil ve stejném objemu.
$
  (1/2 rho avg(v)^2)/(2 eta avg(v)/d) & = 1/4 (rho avg(v) d)/eta \
$
#important[$
  R e & = (rho avg(v) d)/eta \
$]

*Součinitel vnitřního tření* - používáme k vyjádření ztráty mechanické energie při proudění kapaliny přímým potrubím

#important[$
  lambda & = ((Delta p')/l d)/avg(E)_k = (2 (Delta p')/l d)/(rho avg(v)^2)
$]

pomocí Hagen-Poiseuille:
#important[$
  lambda & = 64/R_e \
$]

#pb()
====== Povrchové napětí kapaliny
Souvisí s *molekulárním tlakem* v kapalinách, který vzniká výsledkem vzájemného silového působení jednotlivých molekul.

To se obzvláště projevuje na povrchu kapaliny, kde jelikož síly mají přitažlivý charakter, působí povrchová vrstva *molekulární tlak* na vnitřek kapaliny.

Z toho vyplývá, že k dostání částice kapaliny z vnitřku na povrch potřebujeme dodat mechanickou energii. Tuto energii nazýváme *povrchovou energií*. Kapalina má tedy tendenci zmenšovat svůj objem...

Povrchová vrstva kapalin se chová jako pružná blána, jež má tendenci smrštit svůj povrch na minimum.

Uvažujme blánu v obdélníku, kde se jedna hrana posouvá:


#cetz.canvas({
  import cetz.draw: *

  let w = 4.0
  let h = 3.2
  let dx = 1.6

  // Dashed horizontal lines inside the liquid film
  for i in range(1, 9) {
    let y = h * i / 9
    line((0.15, y), (w - 0.15, y), stroke: (dash: "dashed", thickness: 0.6pt, paint: luma(100)))
  }

  // U-shaped frame (top rail, left bar, bottom rail)
  line((w + dx + 0.4, h), (0, h), (0, 0), (w + dx + 0.4, 0), stroke: 1.2pt)

  // Initial movable bar (length l)
  line((w, 0), (w, h), stroke: 1.2pt)

  // Displaced movable bar (dashed)
  line((w + dx, 0), (w + dx, h), stroke: (dash: "dashed", thickness: 1pt))

  // Contact point nodes
  for pos in ((w, 0), (w, h), (w + dx, 0), (w + dx, h)) {
    circle(pos, radius: 0.07, fill: black)
  }

  // Force vector (2f')
  line(
    (w, h / 2),
    (w + dx + 1.2, h / 2),
    mark: (end: ">", fill: black),
    stroke: 1.1pt,
    name: "force",
  )

  // Labels
  content((w / 2, h / 2), box(fill: white, inset: 3pt, $f$))
  content((w + 0.25, h / 2 - 0.35), $l$)
  content((w + dx / 2, -0.35), $d x$)
  content((w + dx + 0.6, h / 2 + 0.35), $2 f'$)
})

Aby byl systém v rovnováze, musíme působit na příčku silou $2f'$, kterou můžeme vyjádřit následovně:

$
  2 f' & = f & = 2 sigma l \
$

kde jsme zohlednili přední i zadní povrch blány

$sigma$ je koeficient závislý na druhu kapaliny...


$
  sigma & = f/(2l) \
$

posunutí příčky o $dif x$ vyžaduje

$
  dif A & = f dif x \
  dif A & = 2 sigma l dif x \
$
spojením dvou vztahů dostáváme:

$
  sigma & = (dif A)/(dif S)
$

tedy *povrchové napětí* přestavuje plošnou hustotu *povrchové energie*, která se také nazývá *kapilární konstanta*.


#pb()
====== Kapilární jevy
#theorem(title: "Youngův-Laplaceův vztah")[
  V závislosti na tom jestli převažují přitažlivé síly kapaliny nebo kapaliny a stěny nějaké tenké trubice(kapiláry), dochází k jednomu ze dvou jevů:

  #cetz.canvas({
    import cetz.draw: *

    let r = 2.4
    let start-a = 15deg
    let end-a = 165deg
    let n-vec = 4 // vectors per side

    // --- LEFT: Convex meniscus ---
    group(name: "convex", {
      let cx = 0.0
      let cy = 0.0

      // Liquid horizontal dashed fill beneath arc
      for i in range(1, 8) {
        let y = r * i / 8
        if y < r {
          let dx = calc.sqrt(r * r - y * y)
          let x-lim = calc.min(dx, r * calc.cos(start-a))
          if x-lim > 0.15 {
            line(
              (cx - x-lim + 0.1, cy + y),
              (cx + x-lim - 0.1, cy + y),
              stroke: (dash: "dashed", thickness: 0.6pt, paint: luma(110)),
            )
          }
        }
      }

      // Meniscus boundary arc
      arc(
        (cx + r * calc.cos(start-a), cy + r * calc.sin(start-a)),
        start: start-a,
        stop: end-a,
        radius: r,
        stroke: 1.2pt,
      )

      // Inward normal force vectors
      for k in range(1, n-vec + 1) {
        let da = (90deg - start-a) * k / (n-vec + 1)
        for a in (90deg - da, 90deg + da) {
          let p0 = (cx + r * calc.cos(a), cy + r * calc.sin(a))
          let p1 = (cx + (r - 1.1) * calc.cos(a), cy + (r - 1.1) * calc.sin(a))
          line(p0, p1, mark: (end: ">", fill: black), stroke: 0.9pt)
        }
      }

      // Central resultant force vector (downward)
      line((cx, cy + r), (cx, cy - 0.9), mark: (end: ">", fill: black), stroke: 1.2pt)
    })

    // --- RIGHT: Concave meniscus ---
    group(name: "concave", {
      let cx = 6.2
      let cy = 2.6
      let start-b = 195deg
      let end-b = 345deg

      // Liquid horizontal dashed fill below arc
      let y-min = cy - r - 0.7
      let y-max = cy + r * calc.sin(start-b)
      let steps = 8
      for i in range(0, steps) {
        let y = y-min + (y-max - y-min) * i / (steps - 1)
        let x-outer = r * calc.cos(start-b) * -1
        if y < cy - r {
          line(
            (cx - x-outer, y),
            (cx + x-outer, y),
            stroke: (dash: "dashed", thickness: 0.6pt, paint: luma(110)),
          )
        } else {
          let dy = cy - y
          let x-inner = calc.sqrt(r * r - dy * dy)
          line((cx - x-outer, y), (cx - x-inner - 0.1, y), stroke: (dash: "dashed", thickness: 0.6pt, paint: luma(110)))
          line((cx + x-inner + 0.1, y), (cx + x-outer, y), stroke: (dash: "dashed", thickness: 0.6pt, paint: luma(110)))
        }
      }

      // Meniscus boundary arc
      arc(
        (cx + r * calc.cos(start-b), cy + r * calc.sin(start-b)),
        start: start-b,
        stop: end-b,
        radius: r,
        stroke: 1.2pt,
      )

      // Outward normal force vectors (originating inside liquid, pointing toward center of curvature)
      for k in range(1, n-vec + 1) {
        let da = (270deg - start-b) * k / (n-vec + 1)
        for a in (270deg - da, 270deg + da) {
          let p0 = (cx + (r + 0.45) * calc.cos(a), cy + (r + 0.45) * calc.sin(a))
          let p1 = (cx + (r - 0.85) * calc.cos(a), cy + (r - 0.85) * calc.sin(a))
          line(p0, p1, mark: (end: ">", fill: black), stroke: 0.9pt)
        }
      }

      // Central resultant force vector (upward)
      line((cx, cy - r), (cx, cy + 0.9), mark: (end: ">", fill: black), stroke: 1.2pt)

      content((0, -1.5), [Kapilární elevace])
      content((6.0, -1.5), [Kapilární deprese])
    })
  })

  Vzniká nám tedy navíc tlak *kapilární*.

  Pro ten platí vztah:

  $
    p_k & = (2sigma)/(r)
  $

  kde $r$ je křivost povrchu kapaliny či kapky.

  Tato rovnice se nazývá *Youngův-Laplaceův vztah*
]

#pb()
== Vlnění
ve směru $x_1$
$
              u_0 (t) & = A sin omega t \
  "pro bod" P(x): tau & = x/v "čas" \
$

stejné výchylky zdroje a $P$ $t - tau, t-x/v$

$
  u(x,t) & = u_0(t-tau) = u_0(t -x/v) \
  u(x,t) & = A sin omega(t-tau) = A sin omega(t -x/v) "Vlnová funkce" \
$

*Vlnová délka* $lambda$
$
                 u(x-lambda, t) & = u(x,t) \
  A sin omega (t- (x-lambda)/v) & = A sin omega(t- x/v) \
       pt(u)/pt(t) |_(x-lambda) & = pt(u)/pt(t) |_x \
         omega(t- (x-lambda)/v) & = omega (t-x/v) + 2pi \
$
#important[$
    (omega lambda)/v & = 2pi \
  ((2pi)/T lambda)/v & = 2pi \
            lambda/v & = T \
              lambda & = v T \
                   v & = lambda f \
$]

tedy

$
  u(x,t) & = A sin 2pi (t/T - x/lambda) \
$
nebo vlnové číslo:
$
       k & = (2pi)/lambda \
  u(x,t) & = A sin (omega t - k x)
$

#pb()
=== Vlnová rovnice

$
        ptt(u)/pt(x^2) & = - A (4 pi^2)/lambda^2 sin 2pi (t/T - x/lambda) \
        ptt(u)/pt(t^2) & = - A (4 pi^2)/T^2 sin 2pi (t/T - x/lambda) \
        ptt(u)/pt(x^2) & = T^2/lambda^2 dp ptt(u)/pt(x^2) = 1/v^2 ptt(u)/pt(t^2) "vlnová rovnice" \
  1/v^2 ptt(u)/pt(t^2) & = ptt(u)/pt(x^2) + ptt(u)/pt(x^2) + ptt(u)/pt(x^2) \
  1/v^2 ptt(u)/pt(t^2) & = laplace u = nabla dp nabla u "   laplace" \
$

=== Interference vlnění
Platí princip superpozice - skládání vlnění...

=== Stojaté vlnění
2 proti sobě idk
$
  u_1 & = A sin 2pi (t/T - x/lambda) \
  u_2 & = A sin 2pi (t/T + x/lambda) \
  u_1 + u_2 & = A sin 2pi t/T cos 2pi x/lambda - A cos 2pi t/T sin 2pi x/lambda x + A sin 2pi t/T cos 2pi x/lambda + A cos 2pi t/T sin 2pi x/lambda x \
  u_1 + u_2 &= 2 A cos 2pi x/lambda sin 2pi t/T\
$

==== Kmitny
nabývají nejvyšší amplitudy

$
  cos (2pi x)/lambda = pm 1; x = 0, pm lambda/2, pm (2lambda)/2 dots
$

==== Uzly
jsou stacionární

$
  cos (2pi x)/lambda = 0; x = pm lambda/4, pm (3lambda)/4, pm (5lambda)/4 dots
$

#pb()
=== Módy chvění

#cetz.canvas({
  import cetz.draw: *

  let L = 8.0 // length of the medium
  let A = 0.55 // wave amplitude
  let h = 0.85 // half-height of the boundary bars
  let gap = 2.7 // vertical spacing between diagrams
  let n = 100 // sampling resolution

  let draw-mode(y0, fn, label-text) = {
    group({
      translate((0, y0))

      // Boundary lines and equilibrium axis
      line((0, -h), (0, h), stroke: 0.7pt)
      line((L, -h), (L, h), stroke: 0.7pt)
      line((0, 0), (L, 0), stroke: 0.5pt)

      // Upper and lower standing wave envelopes
      let pts-pos = range(n + 1).map(i => {
        let x = i * L / n
        (x, fn(x))
      })
      let pts-neg = range(n + 1).map(i => {
        let x = i * L / n
        (x, -fn(x))
      })

      line(..pts-pos, stroke: 0.7pt)
      line(..pts-neg, stroke: (thickness: 0.7pt, dash: "dotted"))

      // Caption
      content((L / 2, -h - 0.35), label-text)
    })
  }

  // (a) Both ends fixed: y(x) = A * sin(pi * x / L)
  draw-mode(
    0,
    x => A * calc.sin(calc.pi * x / L),
    [(a) oba konce pevné],
  )

  // (b) Both ends free: y(x) = A * cos(pi * x / L)
  draw-mode(
    -gap,
    x => A * calc.cos(calc.pi * x / L),
    [(b) oba konce volné],
  )

  // (c) One end fixed, one end free: y(x) = A * sin(pi * x / (2 * L))
  draw-mode(
    -2 * gap,
    x => A * calc.sin(calc.pi * x / (2 * L)),
    [(c) jeden konec pevný a jeden volný],
  )
})

Bodová řada se se dvěma uchycenými konci nebo s dvěma volnými konci se může chvět s frekvencemi:
$
  n lambda_n/2 & = l \
          nu_n & = v/lambda_n = n/(2l) v \
          nu_n & = n nu_1 \
$

Jestliže je jeden konec fixní, druhý volný:

Základní frekvence bude čtvrtvlna...

$
            lambda_1 & = 4l \
  (2n -1 )lambda_n/4 & = l \
$

#pb()
=== Interference vlnění - rázy
$
  u_1(x,t) & = A sin (omega_1 t - k_1 x) \
  u_2(x,t) & = A sin (omega_2 t - k_2 x) \
         u & = u_1 + u_2 \
         u & = 2 A cos (((omega_1 - omega_2)t - (k_1-k_2)x)/2) sin (((omega_1+omega_2)t - (k_1+k_2)x)/2)
$

Definujeme
$
  avg(omega) & = (omega_1 + omega_2)/2 " střední frekvence" \
      avg(k) & = (k_1 + k_2)/2 " střední vlnové číslo" \
     omega_m & = (omega_1 - omega_2)/2 " modulační frekvence" \
         k_m & = (k_1 - k_2)/2 " modulační číslo" \
$

tedy
$
  u & = 2 A cos (omega_m t - k_m x) sin (avg(omega) t - avg(k)x) \
    & "      modulační vlna        nosná vlna"
$

šíří se s fázovou rychlostí:
$
  v & = avg(omega)/avg(k) \
$

a *grupovou rychlostí*:
$
  v_g & = omega_m/k_m \
$

==== Disperzní relace

$
  omega = omega(k) = omega_m/k_m = (omega_1 - omega_2)/(k_1 - k_2) = (Delta omega)/(Delta k) --> (dif omega)/(dif k)
$

#pb()
==== Dopplerův jev

#cetz.canvas({
  import cetz.draw: *

  let dr = 0.55 // wavefront radial increment
  let r-min = 0.25 // innermost wavefront radius (wavefront 4)
  let dx = 0.26 // source displacement per step in (a)
  let px = 2.65 // observer P x-coordinate
  let col-gap = 6.2 // horizontal offset for (b)

  // (a) Moving source
  group({
    // Axes
    line((-2.4, 0), (3.1, 0), stroke: 0.6pt)
    line((0, -2.3), (0, 2.3), stroke: 0.6pt)

    // Wavefronts 1..4 and source positions Z_1..Z_4
    for i in range(4) {
      let cx = i * dx
      let r = r-min + (3 - i) * dr
      circle((cx, 0), radius: r, stroke: 0.6pt)
      circle((cx, 0), radius: 0.045, fill: black)
    }

    // Wavefront labels along vertical axis
    let r1 = r-min + 3 * dr
    content((0.35, r1 + 0.22), [1])
    content((0.35, r1 - 0.28), [2])
    content((0.35, r1 - 0.80), [3])
    content((0.35, r1 - 1.32), [4])

    // Source labels
    content((-0.22, -0.25), $Z_1$)
    content((dx, 0.26), $Z_2$)
    content((2 * dx - 0.04, -0.26), $Z_3$)
    content((3 * dx + 0.14, -0.26), $Z_4$)

    // Source velocity vector w
    line((1.2, 1.65), (2.25, 1.65), mark: (end: ">"), stroke: 0.6pt)
    content((1.72, 1.92), $arrow(w)$)

    // Observer P
    line((px, -0.15), (px, 0.15), stroke: 0.6pt)
    content((px + 0.18, -0.26), $P$)

    // Subcaption
    content((0.35, -2.7), [(a) z pohybujícího se zdroje])
  })

  // (b) Stationary source
  group({
    translate((col-gap, 0))

    // Axes
    line((-2.4, 0), (3.2, 0), stroke: 0.6pt)
    line((0, -2.3), (0, 2.3), stroke: 0.6pt)

    // Concentric wavefronts 1..4
    for i in range(4) {
      let r = r-min + (3 - i) * dr
      circle((0, 0), radius: r, stroke: 0.6pt)
    }

    // Wavefront labels
    let r1 = r-min + 3 * dr
    content((0.25, r1 + 0.22), [1])
    content((0.25, r1 - 0.28), [2])
    content((0.25, r1 - 0.82), [3])
    content((0.25, r1 - 1.35), [4])

    // Source label
    content((0.22, -0.26), $Z$)

    // Observer P and velocity vector u
    line((px, -0.15), (px, 0.15), stroke: 0.6pt)
    content((px + 0.18, -0.26), $P$)
    line((px - 0.35, -0.52), (px + 0.65, -0.52), mark: (end: ">"), stroke: 0.6pt)
    content((px + 0.15, -0.78), $arrow(u)$)

    // Subcaption
    content((0.35, -2.7), [(b) z klidného zdroje])
  })
})

===== Stacionární pozorovatel, pohybující se zdroj

Pro zdroj pohybující se k pozorovateli rychlostí $ar(w)$, k pozorovateli se dostane vlnění s frekvencí:

$
  nu_z & = v/(lambda - Delta lambda) = v/(lambda - w T) = v/(v/nu - w/nu) = underline(underline(v/(v-w)nu))
$

Pro zdroj pohybujcí se od pozorovatele rychlostí $ar(w)$ (nahradíme $ar(w) -> - ar(w)$)
$
  nu_z & = underline(underline(v/(v+w)nu))
$

===== Stacionární zdroj, pohybující se pozorovatel

$
  nu_p & = (v-u)/lambda = (v-u)/v nu \
$

===== Pohybující se zdroj i pozorovatel
$
  nu_(z p) & = (v-u)/(v-w) nu
$


#pb()

= Termodynamika
Termodynamická soustava - libovolné hmotné prostředí
- homogenní - stejné vlastnosti v celém objemu
- heterogenní - různé vlastnosti v různých částech

neprobíhá-li výměna energie s okolím, je soustava *izolovaná*

pokud nedochází k výměně tepla, je soustava *adiabaticky izolovaná*

pokud dochází v výměně tepla, je soustava mechanicky izolovanou soustavu

== Stavové veličiny
Soubor vlastností soustavy nazýváme stavem soustavy.

pokud se stav nemění, nazýváme jej ustáleným nebo stacionárním

Ustálený stav popisujeme *stavovými veličinami*, jež se řídí stavovou rovnicí.

$
  P V & = n R T \
  P V & = R T "(pro ideální plyn)" \
$

Pro homogenní soustavu, která není pod vlivem vnějších sil je stav určen dvěma stavovými veličinami, např. tlakem a teplotou.

=== Teplota
Spojena s neustálým pohybem částic soustavy.

Každá částice má 3 stupně volnosti...

definujeme střední kinetickou energii částic soustavy:

$
  avg(E)_k & = 3/2 k_B T = 1/2 m avg(v)^2 \
$

kde $k_B = 1.38 times 10^(-23) unit("joule kelvin-1")$ je Boltzmannova konstanta, $m$ je hmotnost částice a $avg(v)^2$ je střední kvadratická rychlost částic.

$T$ je je absolutní - termodynamická teplota.

Jestliže se setkají v soustavě dvě tělesa o $T_1$ a $T_2$ kdy $T_2 < T_1$, teplota se vyrovná na $T_1 > T > T_2$

==== Teplotní stupnice
Stupnice spojitě rozložených tepelných stavů vhodného tělesa - tzv. teploměrné látky.

Pro Celsiovu stupnici vycházíme ze základních stavů vody - ledu a vody - při normálním tlaku $P_0 = 101.325 unit("kPa")$.
- $0 degree C$ přiřazujeme teplotě rovnovážného stavu ledu a vody
- $100 degree C$ přiřazujeme teplotě rovnovážného stavu vody a páry
- $0 degree C = 273.15 K$

Fahrenheitovoa stupnice je něco o čem se tady naštěstí bavit nebudeme

#pb()
==== Teploměry
Chceme lineární závislost vlastnosti teploměrné látky na teplotě.

např.
- objemová roztažnost kapalin
- změna tlaku plynu
- délková roztažnost kovů - bimetaly
- odpor kovů $R = R_0(1 + alpha(t - t_0))$

termoelektrické napětí v polodičích - *Seebeckův jev*
$
  cal(E) = a Delta T + 1/2 b Delta T^2\
$

kde $a$ a $b$ jsou materiálové konstanty, $Delta T = T - T_0$ je rozdíl teplot mezi dvěma kontaktními místy.

== Tlak
Dán nárazy částic soustavy na stěny nádoby, ve které se soustava nachází.

$
  P & = F/S; sq [P] = unit("Pa") = unit("N m-2") \
$


staré jednotky - např. technická atmosféra, fyzikální atmosféra, bar, torr, mmHg atd...

#pb()
== Zákony ideálního plynu

#let gas-law-row(left, right) = grid(
  columns: (1fr, auto),
  column-gutter: 1.5em,
  align: (top, horizon),
  left, right,
)

// Sdílený diagram pro 1. a 2. Gay-Lussacův zákon (lineární závislost na t s extrapolací do -273.15 °C)
#let gay-lussac-diagram(y-label, curve-labels, zero-label, relation) = cetz.canvas(length: 0.78cm, {
  import cetz.draw: *

  let x-min = -2.3
  let x-max = 3.8
  let y-max = 4.5
  let x-zero = -1.8 // odpovídá -273.15 °C (0 K)
  let x-end = 3.0

  // Osy
  line((x-min, 0), (x-max, 0), mark: (end: ">", fill: black), stroke: 0.9pt, name: "xaxis")
  line((0, -0.3), (0, y-max), mark: (end: ">", fill: black), stroke: 0.9pt, name: "yaxis")
  content("xaxis.end", $t$, anchor: "west", padding: 0.1)
  content("yaxis.end", y-label, anchor: "south", padding: 0.1)
  content((0.22, -0.22), $0$)

  // Absolutní nula na ose t
  line((x-zero, -0.08), (x-zero, 0.08), stroke: 0.8pt)
  content((x-zero, -0.16), $-273.15 degree$, anchor: "north")

  // Izochory / izobary procházející (-x0, 0) a (0, y0)
  let ray(y0, thickness, label) = {
    let y-end = y0 * (x-end - x-zero) / (-x-zero)
    line((x-zero, 0), (0, y0), stroke: (dash: "dashed", paint: blue.darken(20%), thickness: 0.7pt))
    line((0, y0), (x-end, y-end), stroke: (paint: blue.darken(20%), thickness: thickness))
    content((x-end, y-end), label, anchor: "west", padding: 0.08)
  }

  ray(1.45, 1.0pt, curve-labels.at(0))
  ray(0.95, 1.2pt, curve-labels.at(1))
  ray(0.55, 1.0pt, curve-labels.at(2))

  // Počáteční hodnota na prostřední křivce při t = 0 °C
  circle((0, 0.95), radius: 0.065, fill: red.darken(20%), stroke: none)
  content((-0.14, 0.98), box(fill: white, inset: 1pt, zero-label), anchor: "east")

  // Směr růstu parametru (V nebo p)
  line(
    (1.25, 2.55),
    (1.95, 1.05),
    mark: (end: ">", fill: luma(80)),
    stroke: (paint: luma(80), thickness: 0.8pt),
  )
  content((1.95, 0.88), relation, anchor: "north-west")
})

#gas-law-row(
  [
    === Boyle-Mariottův zákon
    Izotermický děj - teplota je konstantní, tlak se mění s objemem

    $
        T & = "konst" \
      p V & = "konst" \
    $
  ],
  cetz.canvas(length: 0.78cm, {
    import cetz.draw: *

    let x-max = 6.0
    let y-max = 4.5

    // Osy p a V
    line((-0.3, 0), (x-max, 0), mark: (end: ">", fill: black), stroke: 0.9pt, name: "xaxis")
    line((0, -0.3), (0, y-max), mark: (end: ">", fill: black), stroke: 0.9pt, name: "yaxis")
    content("xaxis.end", $V$, anchor: "west", padding: 0.1)
    content("yaxis.end", $p$, anchor: "south", padding: 0.1)
    content((-0.2, -0.2), $0$)

    // Izoterma: p(V) = c / V
    let isotherm(c, v-min, v-max, stroke-style, label) = {
      let n = 80
      let pts = range(n + 1).map(i => {
        let v = v-min + (v-max - v-min) * i / n
        (v, c / v)
      })
      line(..pts, stroke: stroke-style)
      content((v-max, c / v-max), label, anchor: "west", padding: 0.08)
    }

    // Tři izotermy T1 < T2 < T3
    let v-end = 4.7
    isotherm(0.9, 0.22, v-end, (paint: blue.darken(20%), thickness: 1.0pt), $T_1$)
    isotherm(2.8, 0.68, v-end, (paint: blue.darken(20%), thickness: 1.2pt), $T_2$)
    isotherm(5.4, 1.32, v-end, (paint: blue.darken(20%), thickness: 1.0pt), $T_3$)

    // Dva stavy na izotermě T2 (p * V = 2.8)
    let v1 = 1.25
    let p1 = 2.8 / v1
    let v2 = 3.2
    let p2 = 2.8 / v2

    // Čárkované průměty na osy
    line((v1, 0), (v1, p1), (0, p1), stroke: (dash: "dashed", paint: gray, thickness: 0.6pt))
    line((v2, 0), (v2, p2), (0, p2), stroke: (dash: "dashed", paint: gray, thickness: 0.6pt))

    // Značky a popisky na osách
    line((v1, -0.08), (v1, 0.08), stroke: 0.8pt)
    line((v2, -0.08), (v2, 0.08), stroke: 0.8pt)
    line((-0.08, p1), (0.08, p1), stroke: 0.8pt)
    line((-0.08, p2), (0.08, p2), stroke: 0.8pt)

    content((v1, -0.15), $V_1$, anchor: "north")
    content((v2, -0.15), $V_2$, anchor: "north")
    content((-0.15, p1), $p_1$, anchor: "east")
    content((-0.15, p2), $p_2$, anchor: "east")

    // Body stavů 1 a 2
    circle((v1, p1), radius: 0.07, fill: red.darken(20%), stroke: none)
    circle((v2, p2), radius: 0.07, fill: red.darken(20%), stroke: none)
    content((v1, p1), $1$, anchor: "south-west", padding: 0.08)
    content((v2, p2), $2$, anchor: "south-west", padding: 0.08)

    // Směr růstu teploty
    line(
      (1.85, 0.95),
      (3.45, 2.55),
      mark: (end: ">", fill: luma(80)),
      stroke: (paint: luma(80), thickness: 0.8pt),
    )
    content((3.5, 2.6), $T_1 < T_2 < T_3$, anchor: "south-west")
  }),
)

#v(0.5em)

#gas-law-row(
  [
    === 1. Gay-Lussacův zákon
    Izochorický děj - objem je konstantní, tlak se mění s teplotou

    $
      V & = "konst" \
      p & = p_0 (1 + gamma_p Delta T) \
    $

    kde $gamma_p$ je koeficient izochorické teplotní roztažnosti plynu.
  ],
  gay-lussac-diagram($p$, ($V_1$, $V_2$, $V_3$), $p_0$, $V_1 < V_2 < V_3$),
)

#v(0.5em)

#gas-law-row(
  [
    === 2. Gay-Lussacův zákon
    Izobarický děj - tlak je konstantní, objem se mění s teplotou

    $
      p & = "konst" \
      V & = V_0 (1 + gamma_V Delta T) \
    $

    kde $gamma_V$ je koeficient izobarické teplotní roztažnosti plynu.
  ],
  gay-lussac-diagram($V$, ($p_1$, $p_2$, $p_3$), $V_0$, $p_1 < p_2 < p_3$),
)

#v(0.5em)
kde pro ideální plyn $gamma_V = gamma_p = gamma = 1/273.15 unit("K-1")$, a tedy

#grid(
  columns: (1fr, 1fr),
  align: center,
  [1\. GL: $p = p_0 gamma Delta T$], [2\. GL: $V = V_0 gamma Delta T$],
)

#pb()
=== Odvození stavové rovnice ideálního plynu
- počáteční stav: $p_0, V_0, T_0$
- konečný stav: $p, V, T$

- nejprve izochorický děj
$
  T_0 & -> T \
  p_0 & -> p' \
  V_0 & -> V_0 \
$

pak
$
  p' & = p_0 gamma T \
   T & = T_0 + Delta T \
  p' & = p_0/T_0 T \
$

- pak izotermický děj
$
    T & -> T \
   p' & -> p \
  V_0 & -> V \
$

$
           p' V_0 & = p V \
    p_0/T_0 T V_0 & = p V \
  (p_0 V_0) / T_0 & = (p V) / T \
$

tedy
$
  (P V) / T & = "konst" \
    (P V)/T & = n R \
$

kde $n$ je počet molů a $R = 8.314 unit("J mol-1 K-1")$ je univerzální plynová konstanta.

$R = N_a k_B$

pro obecné množství plynu $n = M/mu$

$
  (P V)/T & = (M/mu) R \
$

#pb()
== Teplo
$
  dif Q & = dif U + dif A \
$

$
  avg(E)_k & = 1/2 m avg(v)^2 = N_A 3/2 k_B T = 3/2 R T \
$

=== Vztah mezi teplem a teplotou
*Tepelná kapacita*
$
    C & = (dif Q)/(dif T) \
  [C] & = unit("J K-1") \
$
*Měrná tepelná kapacita*
$
    c & = C/m \
  [c] & = unit("J kg-1 K-1") \
$
*Molekulové(molární) teplo*
$
    c_mu & = C/n \
  [c_mu] & = unit("J mol-1 K-1") \
$

při stálém tlaku $c_p = 1/M [(dif Q)/(dif T)]_P$

při stálém objemu $c_V = 1/M [(dif Q)/(dif T)]_V$

platí Mayerův vztah
$
  c_p - c_V = R
$

=== Šíření tepla
- proudění(konvekce)
- vedení
- záření

=== Tepelná vodivost
$
  Q = lambda S (T_1 - T_2)/l tau \
$

kde $Q$ je teplo za čas $tau$, $lambda$ je koeficient tepelné vodivosti, $S$ je plocha stěny a $l$ je tloušťka stěny

#pb()
== Termodynamické věty
Vnitřní energii soustavy značíme $U$

=== 1. Věta termodynamiky
#theorem(title: "1. Věta termodynamiky")[
  Zákon zachování energie

  $
    E_2 - E_1 & = Delta U = Q - A \
            Q & = Delta U + A \
            Q & = dif U + A \
  $

  kde $dif U$ představuje *úplný diferenciál*

  a $Q,A$ jsou tzv. *dějové funkce*

  a značí se:

  $
    delta Q & = dif U + delta A \
  $

  a kde z podstaty stavových veličin platí:

  $
                      U & = integral dif U + U_0 \
    integral.cont dif U & = 0 \
  $

  kde se používá následující znaménková konvence:
  + $Q>0$ jestliže je teplo dodáno soustavě
  + $Q<0$ jestliže je soustavou vydáno
  + $A>0$ jestliže je práce konána soustavou
  + $A<0$ jestliže je práce konána na soustavě
]

- *Poznámky*
  - *Izolovaná soustava* - $Q=0; A = 0; U = "konst"$
  - *Kruhový děj* - $U = "konst"; Q =A$
  - *Tepelně/Adiabaticky izolovaná soustava* - $U = A; U + A = 0$
  - *Dynamicky izolovaná soustava* - $Q = U; Q + U = 0$

#pb()
==== Mechanická práce termodynamické soustavy
$
            dif F & = p dif S \
            dif A & = p dif V \
  dif V > 0 space & space dif A > 0 space checkmark
$

==== Práce plynu
$
  A & = integral_(V_1)^(V_2) p dif V \
  A & = p(V_2 - V_1) \
$

==== Kruhový děj

#cetz.canvas(length: 1.2cm, {
  import cetz.draw: *

  // Two state coordinates
  let s1 = (1.3, 3.2)
  let s2 = (4.6, 1.3)

  // Cubic Bezier control points for upper (1 -> 2) and lower (2 -> 1) paths
  let c12_a = (2, 2.2)
  let c12_b = (4, 1.4)
  let c21_a = (4, 1.2)
  let c21_b = (2, 1.4)

  // Cubic Bezier evaluator for exact sampling and tangents
  let bezier(p0, p1, p2, p3, t) = {
    let u = 1.0 - t
    let x = u * u * u * p0.at(0) + 3 * u * u * t * p1.at(0) + 3 * u * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = u * u * u * p0.at(1) + 3 * u * u * t * p1.at(1) + 3 * u * t * t * p2.at(1) + t * t * t * p3.at(1)
    (x, y)
  }

  let sample(p0, p1, p2, p3, n: 40) = {
    range(n + 1).map(i => bezier(p0, p1, p2, p3, i / n))
  }

  let pts12 = sample(s1, c12_a, c12_b, s2)
  let pts21 = sample(s2, c21_a, c21_b, s1)

  // Axes
  line((0, 0), (5.6, 0), mark: (end: ">", fill: black), stroke: 0.8pt)
  line((0, 0), (0, 4.4), mark: (end: ">", fill: black), stroke: 0.8pt)
  content((5.6, -0.3), $V$)
  content((-0.3, 4.4), $P$)

  // Projection guides
  let guide = (paint: gray, thickness: 0.6pt, dash: "dashed")
  line((s1.at(0), 0), s1, stroke: guide)
  line((0, s1.at(1)), s1, stroke: guide)
  line((s2.at(0), 0), s2, stroke: guide)
  line((0, s2.at(1)), s2, stroke: guide)

  content((s1.at(0), -0.3), $V_1$)
  content((s2.at(0), -0.3), $V_2$)
  content((-0.35, s1.at(1)), $P_1$)
  content((-0.35, s2.at(1)), $P_2$)

  // Enclosed net work region
  line(..pts12, ..pts21, close: true, fill: rgb("#e0f2fe"), stroke: none)
  content((2.95, 2.25), $W$)

  // Helper to draw directed path
  let process(pts, col) = {
    let mid = calc.floor(pts.len() / 2)
    line(..pts, stroke: 1.4pt + col)
    line(
      pts.at(mid - 1),
      pts.at(mid),
      stroke: none,
      mark: (end: ">", fill: col, stroke: col, scale: 0.9),
    )
  }

  // Forward (1 -> 2) and return (2 -> 1) processes
  process(pts12, rgb("#dc2626"))
  process(pts21, rgb("#2563eb"))

  // Path labels
  content((3.45, 3.25), text(size: 8.5pt, fill: rgb("#dc2626"))[cesta a ($-> a$)])
  content((2.35, 1.15), text(size: 8.5pt, fill: rgb("#2563eb"))[cesta b ($-> b$)])

  // State points
  circle(s1, radius: 0.06, fill: black, stroke: none)
  content(s1, text(size: 9pt, weight: "bold")[b], anchor: "south-east", padding: 0.14)

  circle(s2, radius: 0.06, fill: black, stroke: none)
  content(s2, text(size: 9pt, weight: "bold")[a], anchor: "north-west", padding: 0.14)
})

- cesta a
$
  Q_a = U_2 - U_1 + A_a\
$
- cesta b
$
  Q_b = U_1 - U_2 + A_b\
$

celková práce
$
      A & = A_a - A_b = Q_a - A_b \
  A > 0 & sq Q>0 \
$

==== Stavové změny ideálního plynu
===== Izochorická $V = "konst"$
$
  delta Q & = c_v dif T = dif U \
        U & = c_v T + U_0 \
        Q & = integral_(T_1)^(T_2) c_v dif T = c_v (T_2 - T_1)
$

#pb()
===== Izobarická $p = "konst"$
$
      delta Q & = c_v dif T + p dif V \
  T_1 -> T_2; & sq v_1 -> V_2 \
            Q & = c_v (T_2 - T_1) + p (V_2 - V_1) \
$

a jelikož

$
  c_p = ((dif Q)/(dif T))_P = c_v + (p dif V)/(dif T)\
$

tak

$
              p V & = R T \
                V & = (R T)/P \
  (dif V)/(dif t) & = R/P \
$

===== Entalpie
matematický trik ✨✨✨

$
  delta q & = dif U + p dif V + V dif p - V dif p \
  delta q & = dif(U + p V) - V dif p \
$

při izobarickém ději $dif p = 0$, pak

$
  delta q & = dif(U + p V) \
  delta q & = dif H \
$

kde $H$ je *entalpie*

$
      Q & = H_2 - H_1 \
    c_p & = (dif H)/(dif T) \
  dif H & = c_p dif T \
$

===== Izotermická změna $T = "konst"$

$
  delta Q & = delta A = p dif V \
      V_1 & -> V_2 \
        A & = integral_(V_1)^(V_2) p dif V \
        A & = integral_(V_1)^(V_2) (R T)/(V) dif V \
        A & = R T ln((V_2)/(V_1)) \
$

#pb()
===== Adiabatická změna
Tepelně izolovaná soustava

$
                                    0 & = dif U + delta A \
                  c_V dif T + p dif V & = 0 \
                                  p V & = R T \
                                    T & = (p V)/R \
                                dif T & = (p dif V + V dif p)/R \
  c_v (p dif V + V dif p)/R + p dif V & = 0 \
   (c_V p/R + p)dif V + c_v V/R dif p & = 0 \
     (c_V p + p R)dif V + c_v V dif p & = 0 \
      (c_V + R) p dif V + c_v V dif p & = 0 \
            c_p/c_v p dif V + V dif p & = 0 \
          kappa.alt p dif V + V dif p & = 0 \
$

kde $kappa.alt = c_p/c_v$ je *Poissonova konstanta*, máme homogenní diferenciální rovnici

$
      kappa.alt p dif V + V dif p & = 0 \
  kappa.alt (dif V)/V + (dif p)/p & = 0 \
  kappa.alt ln V + ln p + "konst" & = 0 \
$
#important(caption: "Poissonův zákon")[$
  p V^kappa.alt & = "konst" \
$]

#cetz.canvas(length: 1.2cm, {
  import cetz.draw: *

  // Reference state and adiabatic index (monatomic ideal gas)
  let v0 = 2.5
  let p0 = 2.4
  let Gamma = 5.0 / 3.0

  let c_iso = p0 * v0
  let c_adi = p0 * calc.pow(v0, Gamma)

  // Curve sampler
  let sample(va, vb, fn, n: 50) = {
    range(n + 1).map(i => {
      let v = va + (vb - va) * (i / n)
      (v, fn(v))
    })
  }

  let pts_iso = sample(1.35, 4.8, v => c_iso / v)
  let pts_adi = sample(1.72, 4.8, v => c_adi / calc.pow(v, Gamma))

  // Axes
  line((0, 0), (5.5, 0), mark: (end: ">", fill: black), stroke: 0.8pt)
  line((0, 0), (0, 4.8), mark: (end: ">", fill: black), stroke: 0.8pt)
  content((5.5, -0.3), $V$)
  content((-0.3, 4.8), $P$)

  // Reference state guides
  let guide = (paint: gray, thickness: 0.6pt, dash: "dashed")
  line((v0, 0), (v0, p0), stroke: guide)
  line((0, p0), (v0, p0), stroke: guide)
  content((v0, -0.3), $V_0$)
  content((-0.35, p0), $P_0$)

  // 1. Isobaric (P = const)
  let col_bar = rgb("#16a34a")
  line((0.8, p0), (4.8, p0), stroke: 1.4pt + col_bar)
  content((4.9, p0), text(size: 8.5pt, fill: col_bar)[Izobara ($p = "konst"$)], anchor: "west")

  // 2. Isochoric (V = const)
  let col_cho = rgb("#9333ea")
  line((v0, 0.5), (v0, 4.4), stroke: 1.4pt + col_cho)
  content((v0, 4.5), text(size: 8.5pt, fill: col_cho)[Izochora ($V = "konst"$)], anchor: "south")

  // 3. Isothermal (P * V = const)
  let col_iso = rgb("#dc2626")
  line(..pts_iso, stroke: 1.4pt + col_iso)
  content(
    (4.9, c_iso / 4.8),
    text(size: 8.5pt, fill: col_iso)[Izoterma ($p V = "konst"$)],
    anchor: "west",
  )

  // 4. Adiabatic (P * V^gamma = const)
  let col_adi = rgb("#2563eb")
  line(..pts_adi, stroke: 1.4pt + col_adi)
  content(
    (4.9, c_adi / calc.pow(4.8, Gamma)),
    text(size: 8.5pt, fill: col_adi)[Adiabata ($p V^kappa.alt = "konst"$)],
    anchor: "west",
  )

  // Common intersection state
  circle((v0, p0), radius: 0.07, fill: black, stroke: none)
})

#pb()
=== Carnotův stroj
Model ideálního tepelného stroje

stavy $A,B,C,D$, stavové veličiny $P_i, V_i, T_i$

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let navy = rgb("#0b1c5c")
  let red-arr = rgb("#dc2626")
  let blue-lbl = rgb("#2563eb")

  // Top legend
  content((-0.3, 5.15), [A->B : Izotermická expanze], anchor: "west")
  content((-0.3, 4.65), [B->C : Adiabatická expanze], anchor: "west")
  content((5.7, 5.15), [C->D : Izotermická komprese], anchor: "west")
  content((5.7, 4.65), [D->A : Adiabatická komprese], anchor: "west")

  // Left: P-V Diagram
  group({
    line((0, 0), (4.6, 0), mark: (end: ">", fill: black), stroke: 1pt)
    line((0, 0), (0, 4.2), mark: (end: ">", fill: black), stroke: 1pt)
    content((2.6, -0.4), [Objem])
    content((-0.4, 2.1), angle: 90deg, [Tlak])

    let s1 = (0.8, 3.6)
    let s2 = (2.8, 2.4)
    let s3 = (3.9, 0.45)
    let s4 = (1.6, 1.35)

    let bezier(p0, p1, p2, p3, t) = {
      let u = 1.0 - t
      (
        u * u * u * p0.at(0) + 3 * u * u * t * p1.at(0) + 3 * u * t * t * p2.at(0) + t * t * t * p3.at(0),
        u * u * u * p0.at(1) + 3 * u * u * t * p1.at(1) + 3 * u * t * t * p2.at(1) + t * t * t * p3.at(1),
      )
    }
    let sample(p0, p1, p2, p3, n: 32) = range(n + 1).map(i => bezier(p0, p1, p2, p3, i / n))

    let pts12 = sample(s1, (1.4, 3.0), (2.1, 2.55), s2)
    let pts23 = sample(s2, (3.0, 1.5), (3.4, 0.85), s3)
    let pts34 = sample(s3, (3.0, 0.7), (2.2, 1.0), s4)
    let pts41 = sample(s4, (1.2, 2.0), (0.95, 2.8), s1)

    line(..pts12, ..pts23, ..pts34, ..pts41, close: true, stroke: 1.3pt + navy)

    let arrow-mid(pts) = {
      let m = calc.floor(pts.len() / 2)
      line(
        pts.at(m - 1),
        pts.at(m),
        stroke: 1.2pt + red-arr,
        mark: (end: ">", fill: red-arr, stroke: red-arr, scale: 0.75),
      )
    }
    arrow-mid(pts23)
    arrow-mid(pts41)

    content(s1, [A], anchor: "east", padding: 0.14)
    content(s2, [B], anchor: "west", padding: 0.14)
    content(s3, [C], anchor: "west", padding: 0.14)
    content(s4, [D], anchor: "north-east", padding: 0.12)
  })

  // Right: T-S Diagram
  group({
    translate((6.2, 0))

    let s-min = 1.2
    let s-max = 3.2
    let t-low = 0.7
    let t-high = 3.6

    line((0, 0), (4.6, 0), mark: (end: ">", fill: black), stroke: 1pt)
    line((0, 0), (0, 4.2), mark: (end: ">", fill: black), stroke: 1pt)
    content((2.8, -0.4), [Entropie])
    content((-0.4, 2.1), angle: 90deg, [Teplota])

    let guide = (paint: black, thickness: 0.8pt, dash: "dashed")
    line((0, t-high), (s-min, t-high), stroke: guide)
    line((0, t-low), (s-min, t-low), stroke: guide)

    content((-0.15, t-high), text(fill: red-arr)[$T_h$], anchor: "east")
    content((-0.15, t-low), text(fill: blue-lbl)[$T_l$], anchor: "east")

    rect((s-min, t-low), (s-max, t-high), stroke: 1.3pt + navy)

    let smid = (s-min + s-max) / 2
    line(
      (smid - 0.15, t-high),
      (smid + 0.15, t-high),
      stroke: 1.2pt + red-arr,
      mark: (end: ">", fill: red-arr, stroke: red-arr, scale: 0.75),
    )
    line(
      (smid + 0.15, t-low),
      (smid - 0.15, t-low),
      stroke: 1.2pt + red-arr,
      mark: (end: ">", fill: red-arr, stroke: red-arr, scale: 0.75),
    )

    content((s-min, t-high), [A], anchor: "south-east", padding: 0.1)
    content((s-max, t-high), [B], anchor: "south-west", padding: 0.1)
    content((s-max, t-low), [C], anchor: "north-west", padding: 0.1)
    content((s-min, t-low), [D], anchor: "north-east", padding: 0.1)
  })
})

+ izotermická expanze $A_1 = R T ln (V_2)/(V_1) = Q_1$
+ adiabatická expanze $A_2 = -(U-_2 - U_1) = - c_v (T_2 - T_1) = c_v (T_1 - T_2)$
+ izotermická komprese $A_3 = R T_2 ln (V_4)/(V_3) = - R T_2 ln V_3/V_4 = -Q_2$
+ adiabatická komprese $A_4 = - (U_1 - U_2) = - c_v (T_1 - T_2) = c_v (T_2 - T_1)$

Celková práce je:

$
            A & = R T_1 ln(V_2/V_1) - R T_2 ln(V_3/V_4) \
            A & = R (T_1-T_2) ln(V_2/V_1) \
  V_2/V_1 > 0 & ; T_1 - T_2 > 0 \
            A & >0 \
$

A tedy účinnost

$
      eta & = A/Q_1 = (T_1 - T_2)/T_1 = (Q_1 - Q_2)/Q_1 < 1 \
  Q_1/Q_2 & = T_1/T_2 \
$

#pb()
=== Entropie

1. věta termodynamiky
$
  delta Q & = dif U + delta A \
$
lze vynásobit $inv(T)$ - integračním faktorem - na totální diferenciál, nebo jinak:

$
                   Q_1/Q_2 & = T_1/T_2 \
  "jedno teplo je záporné" & "- přijaté vs odevzdané" \
                   Q_1/T_1 & = - Q_2/T_2 \
         Q_1/T_1 + Q_2/T_2 & = 0 "  redukované teplo" \
$

#cetz.canvas(length: 1.3cm, {
  import cetz.draw: *

  let n = 24 // number of Carnot cycles
  let g = 5 / 3 // adiabatic index
  let (V0, p0, R) = (4.5, 4.5, 2.5) // circle centre and radius

  let pt(t) = (V0 + R * calc.cos(t), p0 + R * calc.sin(t))
  let S(t) = calc.ln(pt(t).at(1)) + g * calc.ln(pt(t).at(0))
  let T(t) = pt(t).at(0) * pt(t).at(1)

  // angles of minimal and maximal entropy on the circle
  let ts = range(3600).map(i => i / 3600 * 2 * calc.pi).sorted(key: S)
  let (a, b) = (ts.first(), ts.last())
  if b < a { b += 2 * calc.pi }

  // angle between lo and hi where S = s (bisection)
  let solve(s, lo, hi) = {
    for _ in range(40) {
      let m = (lo + hi) / 2
      if S(m) < s { lo = m } else { hi = m }
    }
    lo
  }
  // points along an isotherm pV = C or an adiabat pV^g = e^s
  let steps(x, y) = range(21).map(i => x + (y - x) * i / 20)
  let iso(C, x, y) = steps(x, y).map(V => (V, C / V))
  let adi(s, x, y) = steps(x, y).map(V => (V, calc.exp(s) / calc.pow(V, g)))
  // volume where isotherm C meets adiabat s
  let vol(C, s) = calc.exp((s - calc.ln(C)) / (g - 1))

  // axes
  line((0, 0), (8.2, 0), mark: (end: "stealth", fill: black))
  line((0, 0), (0, 8.2), mark: (end: "stealth", fill: black))
  content((8.2, -0.1), $V$, anchor: "north")
  content((-0.1, 8.2), $p$, anchor: "east")

  // Carnot cycles
  let ds = (S(b) - S(a)) / n
  for i in range(n) {
    let s1 = S(a) + i * ds
    let s2 = s1 + ds
    let x = T(solve(s1 + ds / 2, a, b))
    let y = T(solve(s1 + ds / 2, a + 2 * calc.pi, b))
    let (Th, Tc) = (calc.max(x, y), calc.min(x, y))
    line(
      ..iso(Th, vol(Th, s1), vol(Th, s2)),
      ..adi(s2, vol(Th, s2), vol(Tc, s2)),
      ..iso(Tc, vol(Tc, s2), vol(Tc, s1)),
      ..adi(s1, vol(Tc, s1), vol(Th, s1)),
      close: true,
      fill: blue.transparentize(if calc.even(i) { 85% } else { 72% }),
      stroke: 0.6pt + blue.darken(20%),
    )
  }

  // original cycle
  circle((V0, p0), radius: R, stroke: 1.8pt + red)

  // legend
  line((5.6, 8), (6.2, 8), stroke: 1.8pt + red)
  content((6.35, 8), [original cycle], anchor: "west")
  rect((5.6, 7.4), (6.2, 7.65), fill: blue.transparentize(75%), stroke: 0.6pt + blue)
  content((6.35, 7.52), [#n Carnot cycles], anchor: "west")
})

Máme $T_1 dots T_n$, stále platí

$
  sum_(i=1)^n Q_i/T_i = 0
$


po limitním přechodu:

$
  integral.cont (delta Q)/T = 0\
$

#pb()
#cetz.canvas({
  import cetz.draw: *
  let c = (3.7, 2.7)
  let r = 1.5
  let a1 = 45 * calc.pi / 180
  let a2 = 225 * calc.pi / 180
  let p1 = (3.7 + r * calc.cos(a1), 2.7 + r * calc.sin(a1))
  let p2 = (3.7 + r * calc.cos(a2), 2.7 + r * calc.sin(a2))
  line((0, 0), (7.4, 0), mark: (end: ">"))
  line((0, 0), (0, 5.3), mark: (end: ">"))
  content((7.4, 0), [$v$], anchor: "west", padding: 0.1)
  content((0, 5.3), [$p$], anchor: "south", padding: 0.1)
  circle(c, radius: r)
  circle(p1, radius: 0.09, fill: black)
  circle(p2, radius: 0.09, fill: black)
  content(p1, [$1$], anchor: "north-east", padding: 0.12)
  content(p2, [$2$], anchor: "south-west", padding: 0.12)
})

platí
$
  integral.cont (delta Q)/T & = integral_1^2 (delta Q)/T + integral_2^1 (delta Q)/T = 0 \
                            & = integral_1^2 (delta Q)/T - integral_1^2 (delta Q)/T = 0 \
                            & = integral_1^2 (delta Q)/T = integral_1^2 (delta Q)/T \
$

tedy nezávisí na cestě a směru, integrál značíme:

$
  integral_1^2 (delta Q)/T & = S_2 - S_1 \
$

kde $S$ je *entropie* - úplný diferenciál

$
  (delta Q)/T = dif S = (dif U)/T + (delta A)/T = c_V/T dif T + P/T dif V\
$

máme tedy:

$
  S & = integral (delta Q)/T + S_0 \
$

co je ale *$S_0$*?

$
  ((Q_1 - Q_2)/Q_1)_"nevr" = eta_"nevr" < eta_"vr" = ((Q_1-Q_2)/Q_1)_"vr" = (T_1 - T_2)/T_1
$

clausiova nerovnost:

$
  Q_1/T_1 + Q_2/T_2 < 0
$

$
            integral.cont (delta Q)/T & < 0 \
  integral_1^2 (delta Q)/T "nevratný" & < integral_1^2 (delta Q)/T "vratný"
$

#pb()
$
  S_2-S_1 > integral_1^2 (delta Q)/T "nevratný"
$


==== Gay-Lusscaův pokus - změna entropie pro izotermickou expanzi
$
          V & -> 2 V "izotermicky" \
      dif S & = (delta Q)/T = (c_V dif T + p dif V)/T \
      dif S & = R (dif V)/V \
  S_2 - S_1 & = R integral_V^(2V) (dif V)/V = R ln 2 > 0 \
$

Máme 1 molekulu plynu v jedné ze dvou spojených nádob. Pravěpodobnost výskytu v jedné nebo druhé $P_1 = P_2 = 1/2$

V případě 2 molekul je pravděpodobnost rovnoměrného rozdělení $1/2$, a přítomnosti v jedné nebo druhé nádobě $1/4$

V případě jednoho molu je pravděpodnobnost přítomnosti v jedné nádobě $(1/2)^(N_A)$

Tedy čím více způsobů realizace daného makrostavu je, tím větší je pravděpodobnost jeho existence v každý jeden moment. Soustava se také postupně dostává do makrostavu s nejvyšším možným způsobem realizace(dáno čistě pravděpodobností přechodu z jednoho makrostavu do druhého)

$
  P_2/P_1 = Pi = 2^(N_A) " Termodynamická pravděpodobnost"
  ln Pi & = N_A ln(2) \
$

a z předchozího vzorce:

$
  S_2 - S_1 & = k ln Pi \
          R & = N_A k \
          S & = k ln Pi + A
$


=== 2. Věta termodynamiky
#theorem(title: "2. Věta termodynamiky")[
  Podmínky přeměny tepla v jiné formy energie a naopak
]

=== 3. Věta termodynamiky
#theorem(title: "3. Věta termodynamiky")[
  (Nerustův princip) - chování hmoty v okolí teploty $0 unit("kelvin")$
]

=== 0. Věta termodynamiky
#theorem(title: "0. Věta termodynamiky")[
  tranzitivnost termodynamické rovnováhy
]

#pb()
= Kinetická teorie látek
Statistický popis - vhodné pro velké množství částic samozřejmě, např. fluktuace tlaku pro $N$ molekul je $delta p ~ 1/sqrt(N)$

Molekuly jsou v tomto popisu považovány za dokonale pružné koule, při srážkách se tedy mechanická energie zachovává.

== Brownův pohyb
Střední hodnota čtverce posunu částic v čase $tau$, tedy $x ~ tau^(1/2)$
$
  avg(x^2) = (k T tau)/(3 pi eta r)
$
Pomocí tohoto vztahu lze experimentálně zjistit hodnotu $k$ - letní semestr.

== Rozdělení molekul plynu podle rychlosti
Molekuly plynu v nějakém souboru nemají všechny stejnou rychlost...

Maxwell:
$
  dif n &&& = 4/sqrt(pi) n (m/(2 k T))^(3/2) v^2 e^(-(m v^2)/(2 k T)) dif v
$

Z tohoto vztahu lze odvodit:
$
  g(v) = (dif n)/n 1/(dif v) = 4/sqrt(pi) (m/(2 k T))^(3/2) v^2 e^(-(m v^2)/(2 k T))
$

kde $g(v)$ je *relativní četnost* molekul o dané rychlosti - hustota pravděpodobnosti i guess?

#cetz.canvas({
  import cetz.draw: *
  let yscale = 3.0
  let pts = range(121).map(i => {
    let x = 5.0 * i / 120
    (x, yscale * x * x * calc.exp(-x * x / 2))
  })
  let peak-x = calc.sqrt(2)
  let peak-y = yscale * 2 * calc.exp(-1)
  line((0, 0), (5.7, 0), mark: (end: ">"))
  line((0, 0), (0, 2.7), mark: (end: ">"))
  line((0, 0), ..pts, (3, 0), close: true, fill: blue.lighten(88%), stroke: none)
  line(..pts, stroke: blue.darken(30%), thickness: 1.5pt)
  line((peak-x, 0), (peak-x, peak-y), mark: none, stroke: gray, dash: "dashed")
  content((5.75, 0), [$v$], anchor: "west", padding: 0.1)
  content((0, 2.8), [$g(v)$], anchor: "south", padding: 0.1)
  content((peak-x, peak-y), [$v_p$], anchor: "south", padding: 0.15)
  content((0.05, -0.05), [$0$], anchor: "north-west", padding: 0.05)
  content((1.05, -0.5), [Boltzmannovo rozdělení], anchor: "north-west", padding: 0.05)
})

*Nejpravděpodobnější rychlost* $v_p$ odvodíme ze vztahu $(dif g(v))/v = 0$

#important(caption: "Nejpravděpodobnější rychlost")[$
  v_p = sqrt((2k T)/m) = sqrt((2 R/N_A T)/(mu/N_A)) = sqrt((2 R T)/mu)
$]

#pb()
Pravděpodobnost že $v_p$ leží v intervalu $[v, v + dif v]$ bude $dif P(v) = (dif n)/n$

Asi žejo chceme, aby byla plocha pod křivkou $1$, tedy

$
  integral_0^infinity dif P(v) = 1
$

A skutečně

$
  integral_0^infinity & = dif P(v) = 4/sqrt(pi) (m/(2 k T))^(3/2) dp integral_0^infinity v^2 e^(-(m v^2)/(2 k T)) \
                      & = 4/sqrt(pi) (m/(2 k T))^(3/2) dp sqrt(pi)/4 ((2 k T)/m)^(3/2) = 1
$

A tedy plocha pod křivkou pro různá Maxwellova-Boltzmannova rozdělení bude stejná

#cetz.canvas({
  import cetz.draw: *
  let g(x, T) = 4 / calc.sqrt(calc.pi) * calc.pow(1 / (2 * T), 3 / 2) * x * x * calc.exp(-x * x / (2 * T))

  let T1 = 0.25
  let T2 = 0.5
  let T3 = 1.0
  let pts1 = range(281).map(x => x / 40).map(x => (x, g(0.5 * x, T1) * 3))
  let pts2 = range(281).map(x => x / 40).map(x => (x, g(0.5 * x, T2) * 3))
  let pts3 = range(281).map(x => x / 40).map(x => (x, g(0.5 * x, T3) * 3))
  line((0, 0), (7.4, 0), mark: (end: ">"))
  line((0, 0), (0, 4.5), mark: (end: ">"))
  line(..pts1, stroke: blue.darken(20%))
  line(..pts2, stroke: orange.darken(20%))
  line(..pts3, stroke: green.darken(20%))
  content((0.05, -0.05), [$0$], anchor: "north-west", padding: 0.05)
  content((1.05, -0.5), [Boltzmannovo rozdělení], anchor: "north-west", padding: 0.05)
  line((6.7, 2.00), (6.2, 2.00), stroke: blue.darken(20%))
  content((6.7, 2.00), [$T_1$], anchor: "west", padding: 0.05)
  line((6.7, 1.50), (6.2, 1.50), stroke: orange.darken(20%))
  content((6.7, 1.50), [$T_2$], anchor: "west", padding: 0.05)
  line((6.7, 1.00), (6.2, 1.00), stroke: green.darken(20%))
  content((6.7, 1.00), [$T_3$], anchor: "west", padding: 0.05)
})

Chceme tedy předpis pro křivku po které se pohybují maxima těchto různých rozdělení, jen dosadíme vzorec pro nejpravděpodobnější rychlost do distribuční funkce

$
  g(v_p) & = 4/sqrt(pi) (m/(2 k T))^(3/2) v_p^2 e^(-(m v_p^2)/(2 k T)) \
     v_p & = sqrt((2 k T)/m) \
  g(v_p) & = 4/(e sqrt(pi)) 1/v_p \
$

je to tedy *hyperbola*


#pb()

Dále se zavádí veličina *střední rychlost*, značíme $avg(v)$

Střední rychlost je aritmetický průměr rychlostí všech molekul, tedy

$
  avg(v) & = (sum v Delta n)/n \
  avg(v) & = integral_0^infinity v g(v) dif v \
$
#important(caption: "střední rychlost")[$
  avg(v) & = sqrt((8 k T)/(pi m)) = sqrt((8 R T)/(pi mu)) \
$]

Dále zavádíme *střední kvadratickou rychlost*, značíme $sqrt(avg(v^2))$

$
  sqrt(avg(v^2)) & = integral_0^infinity v^2 g(v) dif v \
$
#important(caption: "střední kvadratickou rychlost")[$
  sqrt((3 k T)/(m)) = sqrt((3 R T)/(mu))\
$]

- *Zápis Maxwell-Boltzmannova rozdělení v závislosti na teplotě*
Předpokládáme že částice mají jen kinetickou energii, tedy

$
  E_k = 1/2 m v^2 => v^2 = 2 E_k/m => dif v = (dif E_k)/(2 m v)
$

a tedy

$
  (dif)/(dif E_(k p)) ((dif n)/(dif E_(k p)) 1/n) &= dif/(dif E_(k p)) g(E_(k p)) = 0\
  2/sqrt(pi) (1/(k T))^(3/2) (1/(2 sqrt(E_(k p))) - sqrt(E_(k p))/(k T)) e^(-(E_(k p))/(k T)) &= 0\
$

a maximum určíme z nuly před $exp$

$
  1/(2 sqrt(E_(k p))) - sqrt(E_(k p))/(k T) & = 0 \
                    k T - 2 sqrt(E_(k p))^2 & = 0 \
$
#important[$
  E_(k p) & = 1/2 k T \
$]
*Máme tedy vztah mezi teplotou a kinetickou energií částic*

#pb()
Analogicky jako předtím můžeme počítat střední hodnotu tohoto rozdělení...

$
  avg(E_k) & = integral_0^infinity E_k g(E_k) dif E_k = 3/2 k T \
$

#important[$
  avg(E_k) & = 3/2 k T \
$]

== Výklad tlaku plynu pomocí kinetické teorie
Tlak plynu je projevem nárazů částeček plynu na stěnu např. nádoby...

Uvažujme nádobu ve tvaru krychle s jednotkovým objemem kde máme $n_0$ molekul. Také si uvědomíme, že kvůli náhodné povaze pohybu se bude pohybovat ve směru každé osy přibližně $1/3$ molekul v daný moment a také že v každém směru $(plus.minus x_i)$ se bude pohybovat přibližně $1/6$ molekul.

Také při odrazu změní molekula hybnost o $2 m v$. Protože počet molekul je $1/6 n_0 S v$, pak bude celková změna hybnosti na stěnu za jednotku času $(dif p)/(dif t) = 1/6 n_0 S v 2 m v$. A také víme, že

$
  P & = F/S = 1/3 m n_0 v^2 \
$

Molekuly ale mají rozdílné rychlosti, bereme tedy střední hodnotu kvadrátu:

$
  P & = 1/3 m n_0 avg(v^2) \
$
#important[$
  & = 1/3 rho avg(v^2) \
$]

Dosadíme-li střední hodnotu $E_k$, dostaneme vztah:

#important[$
  P & = 2/3 n_0 avg(e_k)
$]

#pb()
== Ekvipartiční teorém
Uvažujme ideální plyn o molární hmotnosti $mu$, celkové hmotnosti $M$ a stavových veličinách $p, V, T$. Jelikož $P = 1/3 rho avg(v^2)$, pak

$
  1/3 rho avg(v^2) & = (R T)/V M/mu \
$

Dosadíme-li $M = V rho$, $mu = m N_A$, $R = k N_A$, dostáváme

$
  1/3 rho avg(v^2) & = (k N_A T)/V (rho V)/(m N_A) \
      1/3 avg(v^2) & = (k T)/m \
$
#important[$
  1/2 m avg(v^2) & = 3/2 k T \
$]

tedy

$
                                                avg(v^2) & = avg(v_1^2) + avg(v_2^2) + avg(v_3^2) \
  1/2 m avg(v_1^2) + 1/2 m avg(v_2^2) + 1/2 m avg(v_3^2) & = 3/2 k T \
                                                     E_k & = j/2 k T " kde " j " je počet stupňů volnosti" \
$

#cetz.canvas({
  import cetz.draw: *

  // column and row borders
  let xs = (0, 4.6, 7.4, 9.7, 11.7, 12.9)
  let ys = (0, -1, -2.6, -4.2, -5.8, -7.8)
  let mid(i, k) = ((xs.at(i) + xs.at(i + 1)) / 2, (ys.at(k) + ys.at(k + 1)) / 2)

  rect((0, 0), (xs.last(), ys.at(1)), fill: blue.lighten(85%), stroke: none)
  for y in ys { line((0, y), (xs.last(), y), stroke: gray) }
  for x in xs { line((x, 0), (x, ys.last()), stroke: gray) }

  let heads = ([*Molekula*], [*Struktura*], [*Translační*], [*Rotační*], [$bold(j)$])
  for (i, head) in heads.enumerate() {
    content(mid(i, 0), head)
  }

  let rows = (
    ([jednoatomová], [He, Ne, Ar], [3], [0], [*3*]),
    ([dvouatomová], [$"H"_2$, $"N"_2$, $"O"_2$], [3], [2], [*5*]),
    ([víceatomová lineární], [$"CO"_2$, $"C"_2 "H"_2$], [3], [2], [*5*]),
    ([víceatomová nelineární], [$"H"_2 "O"$, $"NH"_3$, $"CH"_4$], [3], [3], [*6*]),
  )
  for (k, row) in rows.enumerate() {
    let (kind, examples, trans, rot, total) = row
    let (x, y) = mid(0, k + 1)
    content((x, y + 0.27), kind)
    content((x, y - 0.3), examples)
    content(mid(2, k + 1), trans)
    content(mid(3, k + 1), rot)
    content(mid(4, k + 1), total)
  }

  let atom(pos, color, size: 0.32) = circle(pos, radius: size, fill: color.lighten(65%), stroke: color.darken(30%))
  let bond(start, end) = line(start, end, stroke: 2pt + luma(100))
  let cx = mid(1, 1).at(0)

  // monatomic
  atom((cx, mid(1, 1).at(1)), purple, size: 0.38)

  // diatomic
  let y2 = mid(1, 2).at(1)
  bond((cx - 0.45, y2), (cx + 0.45, y2))
  atom((cx - 0.45, y2), blue)
  atom((cx + 0.45, y2), blue)

  // linear triatomic (CO2)
  let y3 = mid(1, 3).at(1)
  bond((cx - 0.85, y3), (cx + 0.85, y3))
  atom((cx - 0.85, y3), red)
  atom((cx, y3), gray)
  atom((cx + 0.85, y3), red)

  // bent (H2O)
  let y4 = mid(1, 4).at(1)
  let oxygen = (cx, y4 + 0.3)
  let left = (cx - 0.75, y4 - 0.4)
  let right = (cx + 0.75, y4 - 0.4)
  bond(oxygen, left)
  bond(oxygen, right)
  atom(oxygen, red, size: 0.4)
  atom(left, blue, size: 0.27)
  atom(right, blue, size: 0.27)
})

tedy $j = 6 - "počet os symetrie"$ (zjednodušeně)

#pb()

== Molekulové teplo plynů
Platí:

$
  E_k & = j/2 k T \
$

pro $1 unit("mol")$ platí:

$
  E_k = N_A e_k = j/2 N_A k T = j/2 R T
$

Spojení s 1. zákonem termodynamiky

$
  delta Q & = dif U + p dif V \
        v & = "konst" \
    dif U & = delta Q_V = C_v dif T \
$

pro ideální plyn platí:

$
  dif U & = dif E_k \
$

a tedy:

$
      dif U & = j/2 R dif T \
  C_v dif T & = j/2 R dif T \
        C_v & = j/2 R \
$

a tedy tepelná kapacita při stálém objemu souvisí s počtem stupňů volnosti molekul plynu

pro $p = "konst"$

$
  p dif V & = R dif T \
  delta Q & = C_v dif T + R dif T \
  delta Q & = (C_v + R) dif T \
  delta Q & = C_p dif T \
$

kde $C_p &= C_v + R$\

zavádíme *Poissonovu konstantu* $kappa.alt = C_p/C_v = (j+2)/j$

#cetz.canvas({
  import cetz.draw: *

  content((0, 0), table(
    columns: 6,
    align: center + horizon,
    inset: (x: 8pt, y: 8pt),
    stroke: 0.6pt + blue.darken(30%),
    fill: (_, y) => if y == 0 { blue.lighten(80%) },
    table.header([*molekula*], [*příklad*], $j$, $C_v$, $C_p$, $kappa.alt = C_p / C_v$),
    [jednoatomová], [He, Ar], $3$, $3/2 R$, $5/2 R$, $5/3 approx 1","67$,
    [dvouatomová], [$"H"_2$, $"N"_2$, $"O"_2$], $5$, $5/2 R$, $7/2 R$, $7/5 = 1","40$,
    [víceatomová \ (nelineární)], [$"H"_2"O"$, $"CH"_4$], $6$, $3 R$, $4 R$, $4/3 approx 1","33$,
  ))
})

#pb()
== Střední volná dráha
#cetz.canvas({
  import cetz.draw: *

  let r = 0.4
  let L = 8.6
  let edge = (paint: gray.darken(20%), dash: "dashed")
  let guide = (paint: gray, dash: "dotted")

  // swept cylinder of radius 2r
  rect((0, -2 * r), (L, 2 * r), fill: blue.lighten(93%), stroke: none)
  line((0, 2 * r), (L, 2 * r), stroke: edge)
  line((0, -2 * r), (L, -2 * r), stroke: edge)

  // path of the molecule and its final position
  line((r, 0), (L - r, 0), mark: (end: ">", fill: black))
  circle((L, 0), radius: r, stroke: (paint: blue.darken(30%), dash: "dashed"))

  // hit molecules (centre closer than 2r to the path)
  for p in ((2.3, 0.56), (4.5, -0.6), (6.6, 0.52)) {
    circle(p, radius: r, fill: red.lighten(75%), stroke: red.darken(30%))
  }
  // missed molecules
  for p in ((1.5, -1.55), (3.4, 1.6), (5.8, -1.7), (7.5, 1.5)) {
    circle(p, radius: r, fill: gray.lighten(70%), stroke: gray.darken(30%))
  }

  // moving molecule with its radius
  circle((0, 0), radius: r, fill: blue.lighten(70%), stroke: blue.darken(30%))
  line((0, 0), (120deg, r))
  circle((0, 0), radius: 0.04, fill: black)
  content((120deg, r), $r$, anchor: "south-east", padding: 0.08)

  // cylinder radius
  line((L, 0), (L + 0.75, 0), stroke: guide)
  line((L, 2 * r), (L + 0.75, 2 * r), stroke: guide)
  line((L + 0.75, 0), (L + 0.75, 2 * r), mark: (symbol: ">", fill: black), name: "d")
  content("d.mid", $2r$, anchor: "west", padding: 0.15)

  // distance travelled per unit time
  line((0, -r), (0, -2.65), stroke: guide)
  line((L, -r), (L, -2.65), stroke: guide)
  line((0, -2.5), (L, -2.5), mark: (symbol: ">", fill: black), name: "s")
  content("s.mid", $overline(v) dot 1 "s"$, anchor: "north", padding: 0.15)
})

Jaký je počet srážek než urazí $avg(v) dp 1 unit("s")$? (předpokládáme že se ostatní molekuly nehýbou)

$
  "počet srážek když se nehýbou" avg(z)' & = 4 pi r^2 avg(v) dp n_0 \
     "počet srážek když se hýbou" avg(z) & = 4 pi r^2 sqrt(2) avg(v) dp n_0 \
$

Střední volná dráha bude tedy

$
  avg(l) = avg(v)/avg(z) = 1/(4 pi r^2 sqrt(2) dp n_0)
$

A definujeme účinný průměr

$
  sigma = pi r^2\
$

#pb()
== Difuze
Probíhá v plynech, kapalinách i pevných látkách.

=== Kinetický výklad difuze plynů
Máme 2 plyny - $1,2$, konstantní $T, p, m, r, avg(v), avg(l)$, kde $n_0 = n_0_1 + n_0_2$

#cetz.canvas({
  import cetz.draw: *
  let L = 8
  let H = 4.2
  let h = 3.2
  let c1 = blue.darken(20%)
  let c2 = red.darken(20%)

  // density areas and curves
  line((0, 0), (0, h), (L, 0), close: true, fill: blue.transparentize(85%), stroke: none)
  line((0, 0), (L, h), (L, 0), close: true, fill: red.transparentize(85%), stroke: none)
  line((0, h), (L, h), stroke: (dash: "dashed"))
  line((0, h), (L, 0), stroke: (paint: c1, thickness: 1.5pt))
  line((0, 0), (L, h), stroke: (paint: c2, thickness: 1.5pt))

  // container
  rect((0, 0), (L, H))

  content((L / 2, h), $n_0 = n_0_1 + n_0_2$, anchor: "south", padding: 0.15)
  content((2, h * 3 / 4), text(fill: c1, $n_0_1 (x)$), anchor: "south-west", padding: 0.1)
  content((L - 2, h * 3 / 4), text(fill: c2, $n_0_2 (x)$), anchor: "south-east", padding: 0.1)
  content((1, 0.9), text(fill: c1)[plyn 1])
  content((L - 1, 0.9), text(fill: c2)[plyn 2])

  // x axis
  line((0, -0.4), (L + 0.7, -0.4), mark: (end: ">", fill: black))
  content((L + 0.7, -0.4), $x$, anchor: "west", padding: 0.15)
  line((0, -0.3), (0, -0.5))
  content((0, -0.5), $0$, anchor: "north", padding: 0.1)
  line((L, -0.3), (L, -0.5))
  line((4, 0), (4, 3))
  content((4, -0.2), $x_0$)
  content((L, -0.5), $L$, anchor: "north", padding: 0.1)
})

Sledujeme plyn 1
$
  rho(x) & = m n_0_1 (x) \
$

a doprava se pohybuje $1/6$ atomů

$
                      (->): M_+ & = 1/6 avg(v) S tau rho_L \
                      (<-): M_- & = 1/6 avg(v) S tau rho_P \
                              M & = M_+ - M_- = 1/6 avg(v) S tau (rho_L - rho_P) \
                          rho_L & = rho - avg(l) (dif rho)/(dif x) \
                          rho_P & = rho + avg(l) (dif rho)/(dif x) \
                              M & = 1/3 avg(l) avg(v) dp (dif rho)/(dif x) S tau \
       "kde " 1/3 avg(l) avg(v) & " je difuzní koeficient" \
  "a definujeme hustotu toku" j & = M/(S tau) \
                              j & = -1/3 avg(l) avg(v) dp (dif rho)/(dif x) \
$
#important[$
  j & = - D nabla rho \
$]

pro náhodnou procházku:

$
  t & = avg(x^2)/(2D) \
$

#pb()
=== Fickův zákon
==== 1. Fickův zákon
$
      j & = -1/3 avg(l) avg(v) (dif rho)/(dif x) \
  ar(j) & = -D nabla rho \
$

platí pro ustálené děje

==== 2. Fickův zákon
Pro neustálené děje přidáme rovnici kontinuity

$
  pt(rho)/pt(t) & = - nabla times ar(j) = -pt(j)/pt(x) \
$
#important[$
  pt(rho)/pt(t) = (- partial/pt(x))(- D pt(rho)/pt(x))
$]

Ve 3 dimenzích

#important[$
  pt(rho)/pt(t) & = D nabla times (nabla rho) = D laplace rho \
$]
