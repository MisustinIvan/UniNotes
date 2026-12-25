// NOFY055 Úvod do praktické fyziky (Chlan) - tahák na 2. test, 6. 1. 2027
// Strana 1 = to, co bylo v loňských testech. Strana 2 = zbytek látky (semináře 7-10).
// Soubor nepotřebuje žádné balíčky ani vlastní fonty: typst compile cheatsheet.typ

#set page(paper: "a4", margin: (x: 1.1cm, y: 1.0cm))
#set text(font: "Iosevka NF", size: 10.5pt, lang: "cs")
#set par(leading: 0.5em, spacing: 0.65em)
#set list(indent: 0pt, body-indent: 0.4em, spacing: 0.55em)
#set enum(indent: 0pt, body-indent: 0.4em, spacing: 0.7em)
#set table(stroke: 0.4pt + luma(120), inset: (x: 4pt, y: 3.4pt), align: center + horizon)
#show table: set text(top-edge: "bounds", bottom-edge: "bounds")
#show math.equation.where(block: true): set block(spacing: 0.65em)

#let avg(x) = math.overline(x)
#let sql(x) = math.accent(x, "~")
#let sek(title, body) = block(width: 100%, breakable: false, below: 0.8em)[
  #block(width: 100%, fill: luma(225), inset: (x: 4pt, y: 3pt), below: 0.55em)[*#title*]
  #body
]
#let pozor(body) = block(width: 100%, stroke: 1pt, inset: 5pt, breakable: false, body)

#let student = (
  (1, "1,837", "13,968", "235,801"),
  (2, "1,321", "4,527", "19,207"),
  (3, "1,197", "3,307", "9,219"),
  (4, "1,142", "2,869", "6,620"),
  (5, "1,111", "2,649", "5,507"),
  (6, "1,091", "2,517", "4,904"),
  (7, "1,077", "2,429", "4,530"),
  (8, "1,067", "2,366", "4,277"),
  (9, "1,059", "2,320", "4,094"),
  (10, "1,053", "2,284", "3,957"),
  (11, "1,048", "2,255", "3,850"),
  (12, "1,043", "2,231", "3,764"),
  (13, "1,040", "2,212", "3,694"),
  (14, "1,037", "2,195", "3,636"),
  (15, "1,034", "2,181", "3,586"),
  (16, "1,032", "2,169", "3,544"),
  (17, "1,030", "2,158", "3,507"),
  (18, "1,029", "2,149", "3,475"),
  (19, "1,027", "2,140", "3,447"),
  (20, "1,026", "2,133", "3,422"),
  (25, "1,020", "2,105", "3,330"),
  (30, "1,017", "2,087", "3,270"),
  (50, "1,010", "2,051", "3,157"),
  ($infinity$, "1,000", "2,000", "3,000"),
)

// ------------------------------------------------------------ strana 1
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.5cm,
  [
    #sek[1. Přímé měření (opakované)][
      + Průměr: $avg(x) = 1/n sum x_i$
      + Směrodatná odchylka *jednoho* měření:
        $ s_x = sqrt(1/(n-1) sum (x_i - avg(x))^2) $
      + Hrubé chyby: vyhovuje $abs(x_i - avg(x)) <= t_(3 sigma) s_x$. \
        Co nevyhoví, vyřadit a znovu od bodu 1 (jen jednou).
      + Směrodatná odchylka *průměru* (typ A): \ $s_avg(x) = s_x \/ sqrt(n)$
      + Nejistota měřidla (typ B): $u_B$, viz níže
      + Celková standardní nejistota ($P approx "68 %"$):
        $ u_x = sqrt((t_(1 sigma) s_avg(x))^2 + u_B^2) $
      + Zaokrouhlit a zapsat s jednotkou: $x = avg(x) plus.minus u_x$

      Koeficient $t$ se hledá pro $n-1$ stupňů volnosti. \
      Mezivýsledky nezaokrouhlovat.
    ]
    #sek[Nejistota měřidla $u_B$][
      #pozor[
        - zadána *mezní / max. dovolená chyba* $Delta$: $u_B = Delta \/ sqrt(3)$
        - zadána už *standardní* chyba ($sigma$, $P approx "68 %"$): \ $u_B$ = zadaná hodnota, *nedělit* $sqrt(3)$
      ]
      - ručkový přístroj, třída přesnosti $P$, rozsah $R$: \ $Delta = P R \/ 100$
      - digitální: $Delta$ = $p %$ z hodnoty + $k times$ poslední řád displeje
      - Mezní výsledek ($3 sigma$, $P approx "99,73 %"$): \
        $Delta_x = sqrt((t_(3 sigma) s_avg(x))^2 + Delta^2)$, tady se $Delta$ *nedělí* $sqrt(3)$.
    ]
    #sek[Zápis výsledku][
      - nejistotu na *1 platnou číslici* (výjimečně 2, např. 0,11), hodnotu na stejný řád
      - $T = (1","18 plus.minus 0","11) thin "s" = 1","18(11) thin "s"$
      - $n = 9","07(5) thin "mmol" = (9","07 plus.minus 0","05) thin "mmol"$
      - relativní nejistota: $eta_x = u_x \/ abs(avg(x))$
    ]
  ],
  [
    #sek[Studentovy koeficienty $t_P$ pro $n-1$ st. volnosti][
      #let half = 12
      #set text(size: 10pt)
      #let tab(rows) = table(
        columns: (auto, auto, auto, 1fr),
        inset: (x: 3.5pt, y: 3.6pt),
        fill: (x, y) => if y == 0 { luma(225) } else if calc.rem(y, 2) == 0 { luma(243) },
        [$n-1$], [$1 sigma$], [$2 sigma$], [$3 sigma$],
        ..rows.map(r => ([*#r.at(0)*], r.at(1), r.at(2), r.at(3))).flatten(),
      )
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 5pt,
        tab(student.slice(0, half)), tab(student.slice(half)),
      )
      $1 sigma$: $P = "68,27" %$, #h(4pt) $2 sigma$: $"95,45" %$, #h(4pt) $3 sigma$: $"99,73" %$
    ]
    #sek[2. Nepřímé měření: přenos nejistoty][
      $y = f(x_1, dots, x_k)$.
      Hodnota: $avg(y) = f(avg(x)_1, dots, avg(x)_k)$. \ Pro nezávislé veličiny:
      $ u_y = sqrt(sum_i ((partial f)/(partial x_i))^2 u_(x_i)^2) $
      derivace se vyčíslí v průměrech.

      #pozor[
        *Jen součin, podíl, mocniny:* $y = C a^p b^q c^r$
        $ eta_y^2 = p^2 eta_a^2 + q^2 eta_b^2 + r^2 eta_c^2, quad u_y = eta_y abs(avg(y)) $
      ]
      #table(
        columns: (auto, 1fr),
        align: left + horizon,
        [$y = a plus.minus b$], [$u_y^2 = u_a^2 + u_b^2$ #h(4pt) (i pro rozdíl plus!)],
        [$y = k a$], [$u_y = abs(k) u_a$],
        [$y = a b, #h(3pt) a\/b$], [$eta_y^2 = eta_a^2 + eta_b^2$],
        [$y = a^n$], [$eta_y = abs(n) eta_a$ #h(4pt) ($1\/a$: $eta_a$, #h(2pt) $sqrt(a)$: $eta_a\/2$)],
        [$y = ln a$], [$u_y = u_a \/ a$],
        [$y = e^(k a)$], [$u_y = abs(k) y u_a$],
        [$y = sin a$], [$u_y = abs(cos a) u_a$, #h(3pt) $u_a$ *v radiánech*],
        [$y = cos a$], [$u_y = abs(sin a) u_a$, #h(3pt) $1' = 2","909 dot 10^(-4)$ rad],
      )
      - Součet i součin dohromady nebo veličina ve vzorci vícekrát: zkratku nepoužít, derivovat.
      - Závislé $a, b$: $u_(a+b)^2 = u_a^2 + u_b^2 + 2 "cov"(a, b)$
    ]
  ],
)

#sek[Loňské testy v kostce (45 minut, 15 bodů, 2 úlohy)][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.5cm,
    [
      *Přímé (9 b.):* $n = 10$, $avg(T) = 1","18$ s, $sum(T_i - avg(T))^2 = 0","2560 thin "s"^2$, standardní chyba stopek $0","1$ s.
      - $s_T = sqrt(0","2560\/9) = 0","1687$ s
      - $3 sigma$: $4","094 dot 0","1687 = 0","69$ s, největší odchylka $0","32$ s, vyhovuje
      - $s_avg(T) = 0","1687\/sqrt(10) = 0","0533$ s
      - $u_T = sqrt((1","059 dot 0","0533)^2 + 0","1^2) = 0","115$ s
      - $T = 1","18(11)$ s
    ],
    [
      *Nepřímé (6 b.):* $n = p V \/ (R T)$, \ $R = 8","314 thin "J K"^(-1) thin "mol"^(-1)$, \
      $T = 329","4(3)$ K, $V = 245","2(7) thin "cm"^3$, $p = 101","3(5)$ kPa.
      - $avg(n) = 9","069 dot 10^(-3)$ mol #h(4pt) ($"cm"^3 = 10^(-6) thin "m"^3$, kPa $= 10^3$ Pa)
      - $eta_n^2 = eta_p^2 + eta_V^2 + eta_T^2 = 3","33 dot 10^(-5)$
      - $eta_n = 0","00577$, #h(4pt) $u_n = eta_n avg(n) = 0","052$ mmol
      - $n = 9","07(5)$ mmol
    ],
  )
]

#pagebreak()
// ------------------------------------------------------------ strana 2
#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.5cm,
  [
    #sek[3. Maximální věrohodnost (sem. 7)][
      $ L(theta) = product_(i=1)^n f(x_i; theta), quad (dif ln L)/(dif theta) = 0 $
      Nevychýlený odhad: $chevron.l sql(theta) chevron.r = theta$.
      #table(
        columns: (auto, 1fr),
        align: left + horizon,
        [binomické $B_(N,p)$], [$sql(p) = avg(k)\/N$],
        [Poissonovo], [$sql(mu) = avg(k)$],
        [exponenciální $1/tau e^(-x\/tau)$], [$sql(tau) = avg(x)$],
        [normální], [$sql(mu) = avg(x)$, #h(3pt) $sql(sigma)^2 = 1/n sum (x_i - avg(x))^2$ (vychýlený)],
        [normální, nevych.], [$s_x^2 = 1/(n-1) sum (x_i - avg(x))^2$],
      )
      *Příklad (Poisson):* $L = product_i mu^(k_i) e^(-mu) \/ k_i !$
      $ ln L = ln mu sum k_i - n mu - "konst.", quad (sum k_i)/mu - n = 0 $
      Aktivita [Bq] = rozpady za *sekundu*: $sql(mu)$ za minutu vydělit 60.
    ]
    #sek[Rozdělení (z 1. testu, pro jistotu)][
      #table(
        columns: (auto, 1fr, auto, auto),
        align: horizon,
        fill: (x, y) => if y == 0 { luma(225) },
        [], [$f(x)$ / $P(k)$], [$chevron.l x chevron.r$], [$V[x]$],
        [rovnoměrné], [$1/(b-a)$], [$(a+b)/2$], [$(b-a)^2/12$],
        [binomické], [$binom(n, k) p^k (1-p)^(n-k)$], [$n p$], [$n p (1-p)$],
        [Poissonovo], [$(mu^k e^(-mu))/k!$], [$mu$], [$mu$],
        [exponenciální], [$1/tau e^(-x\/tau)$], [$tau$], [$tau^2$],
        [normální], [$1/(sigma sqrt(2 pi)) e^(-(x-mu)^2\/(2 sigma^2))$], [$mu$], [$sigma^2$],
      )
      - $V[x] = chevron.l x^2 chevron.r - chevron.l x chevron.r^2$, #h(4pt) $V[a x + b] = a^2 V[x]$
      - $V[avg(x)] = V[x]\/n$, proto $s_avg(x) = s_x\/sqrt(n)$
      - $"cov"(x,y) = chevron.l x y chevron.r - chevron.l x chevron.r chevron.l y chevron.r$, #h(4pt) $rho = "cov"(x,y)\/(sigma_x sigma_y)$
    ]
    #sek[5. Testování hypotéz (sem. 10)][
      + $H_0$ (nulová) proti $H_1$, zvolit hladinu $alpha$ (obvykle 1 až 5 %)
      + spočítat testovací statistiku a $p$-hodnotu = pravděpodobnost, že za platnosti $H_0$ vyjde výsledek aspoň tak extrémní
      + $p < alpha$: $H_0$ *zamítáme*; jinak *nezamítáme* (není to důkaz $H_0$)
      - chyba 1. druhu ($alpha$): zamítnu platnou $H_0$
      - chyba 2. druhu ($beta$): nezamítnu neplatnou $H_0$; síla testu $1 - beta$

      *Mince:* 30 hodů, 19 orlů, $H_0$: $p = 1\/2$, $alpha = "5 %"$.
      $ 2 sum_(k=19)^30 binom(30, k) 1/2^30 = 2 dot 0","1002 approx 0","20 > 0","05 $
      $H_0$ nezamítáme. Při 21 orlech je $p = 0","043$ a zamítáme. Oboustranný test: násobit dvěma.
    ]
  ],
  [
    #sek[4. Metoda nejmenších čtverců (sem. 9, 10)][
      Přesná $x_i$, naměřená $y_i$ s nejistotou $u_i$, váhy $w_i = 1\/u_i^2$:
      $ chi^2 = sum_i w_i (y_i - f(x_i))^2 = "min" $

      *Přímka počátkem* $y = m x$:
      $ sql(m) = (sum w_i x_i y_i)/(sum w_i x_i^2), quad u(sql(m)) = 1/sqrt(sum w_i x_i^2) $
      Neznámé, ale stejné $u_i$: všechny $w_i = 1$ a
      $ u^2(sql(m)) = 1/(sum x_i^2) dot "RSS"/(n-1), quad "RSS" = sum (y_i - sql(m) x_i)^2 $

      *Obecná přímka* $y = beta_0 + beta_1 x$: označ
      $
        S = sum w_i, quad S_x = sum w_i x_i, quad S_y = sum w_i y_i, \
        S_(x x) = sum w_i x_i^2, quad S_(x y) = sum w_i x_i y_i, \
        D = S S_(x x) - S_x^2
      $
      $ sql(beta)_1 = (S S_(x y) - S_x S_y)/D, quad sql(beta)_0 = (S_(x x) S_y - S_x S_(x y))/D $
      $ u^2(sql(beta)_1) = S/D, quad u^2(sql(beta)_0) = S_(x x)/D, quad "cov"(sql(beta)_0, sql(beta)_1) = -S_x/D $
      Neznámé, ale stejné $u_i$: $w_i = 1$ (pak $S = n$) a $u^2$ i cov vynásobit $"RSS"\/(n-2)$.

      *Předpověď z fitu* v bodě $x$ (parametry jsou závislé!):
      $ u_y^2 = u^2(sql(beta)_0) + x^2 u^2(sql(beta)_1) + 2 x "cov"(sql(beta)_0, sql(beta)_1) $

      *Maticově* (lineární v parametrech): $A_(i k) = f_k (x_i)$, $W = "diag"(w_i)$
      $
        sql(beta) = (A^T W A)^(-1) A^T W y \
        C = (A^T W A)^(-1), quad u(sql(beta)_k) = sqrt(C_(k k))
      $

      *Chyby v $x$ i $y$:* místo $u_i^2$ dát $u_(y,i)^2 + (f'(x_i))^2 u_(x,i)^2$.

      - *Lineární regrese* = lineární v *parametrech* (i parabola). Řešení je analytické.
      - *Nelineární*: numericky, záleží na počátečním odhadu, hrozí lokální minimum.
      - *Linearizace*: $y = A e^(-k x) arrow.r ln y = ln A - k x$, #h(3pt) $u_(ln y) = u_y\/y$
    ]
    #sek[$chi^2$-test kvality fitu][
      $nu = n - k$ ($k$ = počet parametrů), #h(4pt) $chi^2_"red" = chi^2\/nu approx 1$
      #table(
        columns: (auto,) + (1fr,) * 8,
        inset: (x: 2pt, y: 2.5pt),
        fill: (x, y) => if y == 0 { luma(225) },
        [$nu$], [3], [4], [5], [8], [10], [15], [20], [30],
        [5 %], [0,35], [0,71], [1,15], [2,73], [3,94], [7,26], [10,85], [18,49],
        [95 %], [7,81], [9,49], [11,07], [15,51], [18,31], [25,00], [31,41], [43,77],
      )
      - $chi^2$ nad horní mezí: model nesedí nebo jsou $u_i$ podhodnocené
      - pod dolní mezí: $u_i$ nadhodnocené nebo moc parametrů
      - obě meze najednou = oboustranný test s $alpha = "10 %"$
      - jde použít jen se skutečně známými $u_i$, ne odhadnutými z RSS
    ]
  ],
)
