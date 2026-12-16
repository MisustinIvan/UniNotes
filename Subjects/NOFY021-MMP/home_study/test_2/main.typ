#import "@local/mod:0.1.0": *
#import "@preview/cetz:0.3.4"

#show: boilerplate


#let accent = rgb("#4472c4")

#let fig-c7-p1() = cetz.canvas({
  import cetz.draw: *
  let R = 1.5

  circle((0, 0), radius: R, fill: accent.lighten(75%), stroke: 1pt + accent)
  circle((-R / 2, 0), radius: R / 2, fill: white, stroke: 1pt + accent)

  line((-2, 0), (2, 0), stroke: 0.6pt)
  line((0, -2), (0, 2), stroke: 0.6pt)

  line((0, 0), (R * calc.cos(-45deg), R * calc.sin(-45deg)), mark: (end: ">", fill: black))
  content((0.65, -0.45), [$R$], anchor: "south-west")
})

#let fig-c7-p3() = cetz.canvas({
  import cetz.draw: *

  // a)
  content((-0.3, 2.5), [a)])
  rect((0, 0), (4, 2), stroke: 0.9pt)
  line((2, -0.35), (2, 2.45), stroke: 1.5pt + accent)
  arc((2, 2.25), start: 150deg, stop: 390deg, radius: (0.35, 0.11), anchor: "origin", stroke: 1.2pt + accent, mark: (
    end: ">",
    fill: accent,
  ))
  content((-0.25, 1), [$a$])
  content((1.6, -0.25), [$b$])

  // b)
  let dx = 5.8
  content((dx - 0.3, 2.5), [b)])
  rect((dx, 0), (dx + 4, 2), stroke: 0.9pt)
  circle((dx + 2, 1), radius: 0.06, fill: accent, stroke: none)
  arc((dx + 2, 1), start: 90deg, stop: 290deg, radius: 0.32, anchor: "origin", stroke: 1.2pt + accent, mark: (
    end: ">",
    fill: accent,
  ))
  circle((dx + 4, 0.5), radius: 0.06, fill: accent, stroke: none)
  content((dx - 0.25, 1), [$a$])
  content((dx + 2, -0.25), [$b$])
  content((dx + 4.3, 0.72), [*A*])
  content((dx + 4.45, 0.25), [$a\/4$])
})

#let fig-c7-p4() = cetz.canvas({
  import cetz.draw: *
  let a = 24deg
  let ux = calc.cos(a)
  let uy = calc.sin(a)
  let nx = -uy
  let ny = ux
  let r = 0.36

  line((0, 0), (6.4, 0), stroke: 0.8pt)
  line((0, 0), (6.2 * ux, 6.2 * uy), stroke: 0.8pt)
  arc((0, 0), start: 0deg, stop: a, radius: 1.7, anchor: "origin", stroke: 0.7pt)
  content((1.25, 0.26), [$alpha$])

  let d1 = 1.0
  let d2 = 5.3
  let c1 = (d1 * ux + r * nx, d1 * uy + r * ny)
  let c2 = (d2 * ux + r * nx, d2 * uy + r * ny)

  circle(c1, radius: r, stroke: (paint: accent, dash: "dashed", thickness: 0.9pt))
  circle(c2, radius: r, stroke: 0.9pt + accent)

  let off = 0.85
  let p1 = (c1.at(0) + off * nx, c1.at(1) + off * ny)
  let p2 = (c2.at(0) + off * nx, c2.at(1) + off * ny)
  line(c1, (c1.at(0) + (off + 0.15) * nx, c1.at(1) + (off + 0.15) * ny), stroke: 0.6pt)
  line(c2, (c2.at(0) + (off + 0.15) * nx, c2.at(1) + (off + 0.15) * ny), stroke: 0.6pt)
  line(p1, p2, mark: (start: ">", end: ">", fill: black), stroke: 0.7pt)
  content(((p1.at(0) + p2.at(0)) / 2 + 0.25 * nx, (p1.at(1) + p2.at(1)) / 2 + 0.25 * ny), [$s$])

  let hx = 6.3
  line(c1, (hx + 0.15, c1.at(1)), stroke: 0.6pt)
  line(c2, (hx + 0.15, c2.at(1)), stroke: 0.6pt)
  line((hx, c1.at(1)), (hx, c2.at(1)), mark: (start: ">", end: ">", fill: black), stroke: 0.7pt)
  content((hx + 0.25, (c1.at(1) + c2.at(1)) / 2), [$h$])
})

#let fig-pulley() = cetz.canvas({
  import cetz.draw: *
  let cy = 3.8
  let R = 1.15
  let r = 0.34

  circle((0, cy), radius: R, stroke: 0.9pt)
  circle((0, cy), radius: r, stroke: 0.9pt)

  line((0, cy), (-R * calc.cos(45deg), cy + R * calc.sin(45deg)), mark: (end: ">", fill: black), stroke: 0.7pt)
  content((-0.42, cy + 0.62), [$R$])

  line((0, cy), (r * calc.cos(25deg), cy + r * calc.sin(25deg)), mark: (end: ">", fill: black), stroke: 0.7pt)
  content((0.46, cy + 0.25), [$r$])

  line((0.65, cy + 0.55), (1.05, cy + 1.05), (1.65, cy + 1.05), stroke: 0.7pt)
  content((1.35, cy + 1.25), [$M$])

  line((-r, cy), (-r, 1.8), stroke: 0.8pt)
  rect((-r - 0.16, 1.1), (-r + 0.16, 1.8), stroke: 0.9pt)
  content((-r - 0.42, 1.45), [$m$])

  line((-r - 0.35, 0), (-r - 0.35, 1.1), mark: (start: ">", end: ">", fill: black), stroke: 0.7pt)
  content((-r - 0.6, 0.55), [$h$])

  line((-1.9, 0), (1.3, 0), stroke: 0.8pt)
  for i in range(-17, 13, step: 4) {
    let x = i / 10
    line((x, 0), (x - 0.3, -0.35), stroke: 0.5pt)
  }
})

#let fig-c9-p2() = cetz.canvas({
  import cetz.draw: *
  let a = 40deg

  line((-2.6, 0), (2.6, 0), stroke: 0.8pt)
  scope({
    rotate(a)
    rect((-1.6, -0.07), (2.2, 0.07), fill: white, stroke: 0.9pt + accent)
  })
  arc((0, 0), start: 0deg, stop: a, radius: 1.15, anchor: "origin", stroke: 0.7pt)
  content((0.85, 0.32), [$alpha$])
})

#let fig-c9-p3() = cetz.canvas({
  import cetz.draw: *

  for s in (-1, 1) {
    line((s * 1.05, 0), (s * 1.05, 0.4), stroke: 1.3pt + accent)
    bezier((s * 1.05, 0.4), (s * 0.32, 2.0), (s * 1.05, 1.15), (s * 0.32, 1.35), stroke: 1.3pt + accent)
    bezier((s * 0.32, 2.0), (s * 1.05, 3.6), (s * 0.32, 2.65), (s * 1.05, 2.85), stroke: 1.3pt + accent)
    line((s * 1.05, 3.6), (s * 1.05, 3.9), stroke: 1.3pt + accent)
  }

  line((-1.05, 0.2), (1.05, 0.2), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((-0.45, 0.42), [$D$])

  line((-0.32, 2.0), (0.32, 2.0), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((-0.55, 2.0), [$d$])

  line((0.15, 0.45), (0.15, 1.0), mark: (end: ">", fill: accent), stroke: 0.7pt + accent)
  content((0.6, 0.72), [$v_1, p_1$])

  line((-0.15, 2.25), (-0.15, 2.8), mark: (end: ">", fill: accent), stroke: 0.7pt + accent)
  content((0.35, 2.65), [$v_2, p_2$])

  line((-1.55, 0.2), (-1.55, 2.0), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((-1.95, 1.1), [$Delta h$])

  circle((1.75, 1.15), radius: 0.35, stroke: 0.8pt + accent)
  content((1.75, 1.15), [$Delta p$])
  line((1.05, 0.35), (1.75, 0.35), (1.75, 0.8), stroke: 0.6pt + accent)
  line((0.32, 1.85), (1.75, 1.85), (1.75, 1.5), stroke: 0.6pt + accent)
})

#let fig-c9-p5() = cetz.canvas({
  import cetz.draw: *

  line((0, 3.5), (0, 0), (2.0, 0), (2.0, 0.45), (2.3, 0.45), stroke: 1.8pt + accent)
  line((2.3, 0.6), (2.0, 0.6), (2.0, 1.45), (2.3, 1.45), stroke: 1.8pt + accent)
  line((2.3, 1.6), (2.0, 1.6), (2.0, 3.5), stroke: 1.8pt + accent)

  line((0, 2.9), (2.0, 2.9), stroke: 1pt + accent)

  line((0.45, 0), (0.45, 2.9), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((0.22, 1.55), [$h$])

  line((1.25, 0), (1.25, 1.52), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((0.98, 1.2), [$h_2$])

  line((1.72, 0), (1.72, 0.52), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((1.48, 0.35), [$h_1$])

  bezier((2.3, 0.52), (4.3, 0), (3.3, 0.52), stroke: (paint: accent, dash: "dashed", thickness: 0.8pt))
  bezier((2.3, 1.52), (4.3, 0), (3.3, 1.52), stroke: (paint: accent, dash: "dashed", thickness: 0.8pt))
  content((2.7, 0.82), [$v_1$])
  content((2.7, 1.85), [$v_2$])

  line((2.0, -0.28), (4.3, -0.28), mark: (start: ">", end: ">", fill: accent), stroke: 0.7pt + accent)
  content((3.15, -0.52), [$d$])
})

= Cvičení 5.
== Příklad 1
Určete, s jakou periodou $T$ bude kmitat kámen vhozený do šachty provrtané skrze střed Země (ze severního pólu na jižní pól) a jakou rychlostí $v$ proletí středem Země. Pro jednoduchost zanedbejte odpor prostředí a uvažujte Zemi jako plnou homogenní kouli o hmotnosti $M$ ($6 dot 10^24 "kg"$) a poloměru $R$ ($6378 "km"$).

#pb()
== Příklad 2
Částice připojená na pružinu vykonává netlumený harmonický pohyb. Maximální zrychlení částice je $18 "m/s"^2$ a maximální rychlost je $3 "m/s"$. Najděte frekvenci a amplitudu pohybu.

#pb()
== Příklad 3
Určete amplitudu $A_0$ a fázovou konstantu $alpha$ netlumeného harmonického pohybu hmotného bodu po přímce, když se hmotný bod v čase $t = 0 "s"$ vyznačuje výchylkou $X_0 = 5 "cm"$, rychlostí $v_0 = 20 "cm/s"$ a frekvencí pohybu $f = 1 "s"^(-1)$.

#pb()
== Příklad 4
Horizontální deska koná harmonický pohyb ve vodorovném směru s periodou $T = 4 "s"$. Těleso, které je položeno na desce, se začne pohybovat, když amplituda kmitů dosáhne svou maximální hodnotu $X_"max" = 0,5 "m"$. Jaký je koeficient (součinitel) smykového tření $mu$ mezi tělesem a deskou?

#pb()
== Příklad 5
Těleso o hmotnosti $m = 0,1 "kg"$, které je zavěšené na pružině, kmitá na vzduchu s tlumením popsaným koeficientem útlumu $b = delta = 0,1 "s"^(-1)$. Poměr amplitud $A_1 / A_13 = 3$. Určete periodu $T$ tlumeného kmitavého pohybu. Určete periodu $T_0$ kmitavého pohybu ve vakuu bez tlumení a tuhost pružiny $k$.

#pb()
== Příklad 6
Jaký je logaritmický dekrement útlumu tlumeného harmonického pohybu hmotného bodu, když za čas $t = 10 "s"$ trvání pohybu ztrácí hmotný bod 50 % svojí mechanické energie a když perioda tlumeného pohybu $T = 2 "s"$?

#pb()
== Příklad 7\*
Perioda tlumených kmitů $T = 0,2 "s"$, přičemž poměr amplitud $A_i = A(i T)$ je roven $A_1 / A_6 = k = 13$. Vypočtěte rezonanční frekvenci kmitající soustavy.

$
                                            A & = A_1/A_6 \
                                          A_i & = A_0 e^(- delta i T) \
  (A_0 e^(- delta 1 T))/(A_0 e^(- delta 6 T)) & = k \
              e^(- delta 1 T)/e^(- delta 6 T) & = k \
                                e^(delta 5 T) & = k \
                                    delta 5 T & = ln(k) \
                                        delta & = ln(k)/(5T) \
                                        omega & = sqrt(omega_0^2 + delta^2) \
                                        omega & = (2pi)/T \
                                  (4pi^2)/T^2 & = omega_0^2 + ln(k)^2/(25T^2) \
                                    omega_0^2 & = (4pi^2)/T^2 - ln(k)^2/(25T^2) \
                                    omega_r^2 & = omega_0^2 - 2 delta^2 \
                                    omega_r^2 & = (4pi^2)/T^2 - ln(k)^2/(25T^2) - 2 delta^2 \
                                    omega_r^2 & = (4pi^2)/T^2 - 3ln(k)^2/(25T^2) \
                                      omega_r & = sqrt((4pi^2)/T^2 - 3ln(k)^2/(25T^2)) \
                                          f_r & = sqrt((4pi^2)/T^2 - 3ln(k)^2/(25T^2))/(2pi) = 4.98 unit("hertz") \
$

#pb()
= Cvičení 6.

#pb()
= Cvičení 7.
== Příklad 1
Nalezněte hmotný střed tělesa z homogenního materiálu ($rho = "konst"$, $"tloušťka" = "konst"$).

#align(center)[#fig-c7-p1()]

No tak počítáme to jako klasický vážený průměr.
$
  ar(r)_s & = (0 dp (pi R^2 - 2 pi R^2/4) + R/2 dp pi R^2/4)/(pi R^2 - pi R^2/4) \
  ar(r)_s & = (R/2 dp pi R^2/4)/(pi R^2 - pi R^2/4) \
  ar(r)_s & = (pi R^3/8)/(pi (4 R^2)/4 - pi R^2/4) \
  ar(r)_s & = R^3/8/((4 R^2)/4 - R^2/4) \
  ar(r)_s & = R^3/8/((3 R^2)/4) \
  ar(r)_s & = R/8/((3)/4) \
  ar(r)_s & = (4 R)/24 \
  ar(r)_s & = R/6 \
$

#pb()
== Příklad 2
Nalezněte hmotný střed tyče o malém konstantním průřezu, jejíž hustota závisí na souřadnici délky dle vzorce:
- a) $rho = a x$;

$
  ar(r)_s & = (integral_0^l x a x dif x)/(integral_0^l a x dif x) \
  ar(r)_s & = [a x^3/3]_0^l/[a x^2/2]_0^l \
  ar(r)_s & = (a l^3/3)/(a l^2/2) \
  ar(r)_s & = (l^3/3)/(l^2/2) \
  ar(r)_s & = 2/3 l \
$

#pb()
- b) $rho = rho_0 + rho_0 dot x / l$ (celková délka tyče je $l$).

$
  ar(r)_s & = (integral_0^l x rho dif x)/(integral_0^l rho dif x) \
  ar(r)_s & = (integral_0^l x ( rho_0 + rho_0 x / l) dif x)/(integral_0^l (rho_0 + rho_0 dot x / l) dif x) \
  ar(r)_s & = (integral_0^l rho_0 (x + x^2/l) dif x)/(integral_0^l rho_0 (1 + x / l) dif x) \
  ar(r)_s & = (integral_0^l (x + x^2/l) dif x)/(integral_0^l (1 + x / l) dif x) \
  ar(r)_s & = [x^2/2 + x^3/(3l)]_0^l/[x + x^2/(2l)]_0^l \
  ar(r)_s & = [x^2/2 + x^3/(3l)]_0^l/[x + x^2/(2l)]_0^l \
  ar(r)_s & = [x^2/2 + x^3/(3l)]_0^l/[x + x^2/(2l)]_0^l \
  ar(r)_s & = (l^2/2 + l^3/(3l))/(l + l^2/(2l)) \
  ar(r)_s & = ((3 l^3)/(6l) + (2l^3)/(6l))/((2l^2)/(2l) + l^2/(2l)) \
  ar(r)_s & = (5/6 l^2)/(3/2 l) \
  ar(r)_s & = (5/6 l)/(3/2) \
  ar(r)_s & = 10/18 l \
  ar(r)_s & = 5/9 l \
$


#pb()
== Příklad 3
Vypočítejte moment setrvačnosti $J$ homogenní obdélníkové desky $a times b$ a hmotnosti $M$ kolem osy procházející hmotným středem a) rovnoběžně s osou $y$ (stranou $a$), b) kolmo na rovinu $a times b$. Vypočítejte také moment setrvačnosti kolem osy procházející bod $A$ na obr. b) (použijte Steinerovu větu).

#align(center)[#fig-c7-p3()]

$
    J & = integral_S rho r^2 dif S \
  rho & = M/(a dp b) \
    J & = 2 integral_0^(b/2) a x^2 dif x \
    J & = 2 a rho integral_0^(b/2) x^2 dif x \
    J & = 2 a rho [x^3/3]_0^(b/2) \
    J & = 2 a rho (b^3/8)/3 \
    J & = a rho b^3/12 \
    J & = a M/(a dp b) b^3/12 \
    J & = M/(b) b^3/12 \
    J & = M b^2/12 \
$

#pb()
== Příklad 4
Po rovině nakloněné vůči horizontále o úhel $alpha$ se kutálejí (bez klouzání) plný ($J = 1/2 m R^2$) a dutý válec ($J = m R^2$) o stejném poloměru $R$ a stejné hmotnosti $m$. Určete zrychlení jejich translačního pohybu po nakloněné rovině a porovnáním zjistěte, který z nich se bude kutálet rychleji, jestliže na začátku byly oba v klidu. Spočtěte, v jakém poměru budou doby, za něž tato tělesa urazí stejnou dráhu $S$.

#align(center)[#fig-c7-p4()]

$
        m a & = m g sin alpha - F_t \
  J epsilon & = F_t R \
$

podmínka pro pohyb bez klouzání - zrychlení se musí rovnat obvodovému zrychlení

$
  a & = epsilon R => epsilon = a/R \
$

tedy

$
                   m a & = m g sin alpha - F_t \
             J epsilon & = F_t R \
         (J epsilon)/R & = F_t \
                       \
                     a & = g sin alpha - (J epsilon)/(m R) \
                     a & = g sin alpha - (J a/R)/(m R) \
                     a & = g sin alpha - (J a)/(m R^2) \
     a + (J a)/(m R^2) & = g sin alpha \
  a (1 + (J )/(m R^2)) & = g sin alpha \
                     a & = (g sin alpha)/(1 + (J )/(m R^2)) \
                     S & = 1/2 a t^2 \
                     t & = sqrt((2S)/a)
$

#pb()
porovnáme
$
  t_1/t_2 & = sqrt((2S)/a_1)/sqrt((2S)/a_2) \
  t_1/t_2 & = sqrt((2S)/((g sin alpha)/(1 + (J_1 )/(m R^2))))/sqrt((2S)/((g sin alpha)/(1 + (J_2 )/(m R^2)))) \
  t_1/t_2 & = sqrt(((2S)/((g sin alpha)/(1 + (J_1 )/(m R^2))))/((2S)/((g sin alpha)/(1 + (J_2 )/(m R^2))))) \
  t_1/t_2 & = sqrt((1 + (J_1 )/(m R^2))/(1 + (J_2 )/(m R^2))) \
  t_1/t_2 & = sqrt((1 + (1/2 m R^2)/(m R^2))/(1 + (m R^2)/(m R^2))) \
  t_1/t_2 & = sqrt((1 + 1/2)/(1 + 1)) \
  t_1/t_2 & = sqrt((3/2)/2) \
  t_1/t_2 & = sqrt(3)/2 \
$

#pb()
== Příklad 5
Na hřídeli o hmotnosti $M$ je přes nehmotné lano zavěšeno těleso o hmotnosti $m$. S jakou rychlostí $v_d$ dopadne těleso na podložku? Vypočítejte rychlost a) přes energie, b) kinematicky.

#align(center)[#fig-pulley()]

$
              m a & = m g - T \
              T r & = J epsilon \
            T r^2 & = J a \
                T & = (J a)/r^2 \
              m a & = m g - (J a)/r^2 \
  m a + (J a)/r^2 & = m g \
  a (m + (J)/r^2) & = m g \
                a & = (m g)/(m + (J)/r^2) \
                J & = 1/2 m R^2 \
                a & = (m g)/(m + (1/2 M R^2)/r^2) \
                a & = (m g)/((m r^2)/r^2 + (1/2 M R^2)/r^2) \
                a & = (m g)/((1/2 M R^2 + m r^2)/r^2) \
                a & = (m g r^2)/(1/2 M R^2 + m r^2) \
$

#pb()

$
  h & = 1/2 a t^2 \
  t & = sqrt((2h)/a) \
  v & = a t \
  v & = (m g r^2)/(1/2 M R^2 + m r^2) sqrt((2h)/((m g r^2)/(1/2 M R^2 + m r^2))) \
  v & = sqrt((2h ((m g r^2)/(1/2 M R^2 + m r^2))^2)/((m g r^2)/(1/2 M R^2 + m r^2))) \
  v & = sqrt((2 h m g r^2)/(1/2 M R^2 + m r^2)) \
  v & = sqrt((2 h g)/((M R^2)/(2 m r^2) + 1)) \
$

#pb()
== Příklad 6
Vypočítejte zrychlení tělesa zvaného jojo o hmotnosti $m$ (a vnější poloměr $R$) a momentu setrvačnosti $J$ (vzhledem k jeho ose), které držíme pevně na provázku. Známe poloměr vnitřní hřídelky $r$.

#pb()
== Příklad 7
Vypočítejte moment setrvačnosti kvádru vzhledem k jeho tělesové úhlopříčce. Homogenní kvádr má hrany $a, b, c$ a hlavní momenty setrvačnosti vzhledem k osám $x parallel a$, $y parallel b$, $z parallel c$ procházejícím těžištěm jsou $J_x, J_y, J_z$.

#pb()
= Cvičení 8.
== Příklad 1
Na hřídeli o hmotnosti $M$ je přes nehmotné lano zavěšeno těleso o hmotnosti $m$. S jakou rychlostí $v_d$ dopadne těleso na podložku? Vypočítejte rychlost a) přes energie, b) kinematicky.

#align(center)[#fig-pulley()]

#pb()
== Příklad 2
Vypočítejte moment setrvačnosti kvádru vzhledem k jeho tělesové úhlopříčce. Homogenní kvádr má hrany $a, b, c$ a hlavní momenty setrvačnosti vzhledem k osám $x parallel a$, $y parallel b$, $z parallel c$ procházejícím těžištěm jsou $J_x, J_y, J_z$.

#pb()
== Příklad 3
Prostorová napjatost je dána složkami napětí $sigma_x = 80 "MPa"$, $sigma_y = 20 "MPa"$, $sigma_z = -15 "MPa"$, $tau_x = tau_y = 0 "MPa"$, $tau_z = 40 "MPa"$. Určete velikost hlavních napětí.

#pb()
== Příklad 4
V bodě tělesa je $tau_11 = 500 "Pa"$, $tau_12 = 500 "Pa"$, $tau_22 = 0 "Pa"$, $tau_13 = 800 "Pa"$, $tau_33 = -300 "Pa"$, $tau_23 = -750 "Pa"$. Určete napětí $arrow(T)$ působící na plošku $arrow(nu) = (1/2, 1/2, 1/sqrt(2))$, velikost $|arrow(T)|$, a tečné napětí ($tau_perp = arrow(T) arrow(nu)$).

#pb()
== Příklad 5
Rovinná deformace je určena složkami tensoru malých deformací:
$ e_11 = 5 times 10^(-4), quad e_22 = -5 times 10^(-4), quad e_12 = 5 sqrt(3) times 10^(-4) $
Určete směr, ve kterém nastane největší prodloužení, a velikost tohoto prodloužení.

#pb()
= Cvičení 9.
== Příklad 1
Tenkostěnná krabička o hmotnosti $m = 350 "g"$, která má tvar pláště kvádru bez jedné podstavy, plave na vodě. Její podstava má rozměry $a = 320 "mm"$, $b = 180 "mm"$ a výška krabičky je $c = 120 "mm"$. Jaká je maximální hmotnost $M$ písku o hustotě $rho = 2,8 dot 10^3 "kg/m"^3$, který ještě unese, aniž by se potopila? Do jaké výšky $h$ v ní může být písek rovnoměrně nasypán?

#pb()
== Příklad 2
Homogenní tyč ($rho_T, S$) o délce $2l$ je částečně ponořena do vody ($rho$) a její horní konec uchycený na vlasci (splávek). Jaká velká část tyče je ponořená ve vodě?

Známe: $rho_T$, $rho$, $S$ -- plocha (průřez) tyče, $alpha$.

#align(center)[#fig-c9-p2()]

#pb()
== Příklad 3
Jaký rozdíl tlaků naměří tlakoměr připojený k Venturiho trubici na obr.?

$ D = 100 "mm", quad d = 60 "mm", quad rho = 1000 "kg/m"^3, quad Delta h = 150 "mm", quad Q = 0,01 "m"^3/"s" $

#align(center)[#fig-c9-p3()]

#pb()
== Příklad 4
Injekční stříkačka délky $L$ je naplněna vodou o hustotě $rho$, přičemž plocha pístu je $S_1$ a plocha otvoru $S_2$. Vypočítejte, za jakou dobu $t$ vyprázdníme stříkačku, jestliže působíme na píst stálou silou $F$. Zanedbejte tření pístu a vnitřní tření v kapalině.

#pb()
== Příklad 5
Nádoba válcového tvaru má ve stěně nad sebou dva otvory ve výškách $h_1$ a $h_2$ od dna. V jaké výšce $h$ musí být hladina kapaliny nad dnem nádoby, aby kapalina z obou otvorů dopadala do stejné vzdálenosti $d$ od nádoby na vodorovnou rovinu, na které nádoba stojí? (Všechny odpory a ztráty energie zanedbejte.)

#align(center)[#fig-c9-p5()]

#pb()
== Příklad 6
Ocelovou kuličku o poloměru $r$ a hmotnosti $m$ položíme do sklenice s medem. Určete, jak velkou maximální rychlost $v_"max"$ může kulička dosáhnout. Viskozita a hustota medu je $eta$ a $rho_m$. Použijte Stokesův zákon.
