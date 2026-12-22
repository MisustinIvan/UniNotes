#import "@local/mod:0.1.0": *
#show: boilerplate

#align(right)[Ivan Mišustin]
#align(right)[_ivan.misustin\@proton.me_]

#align(center)[
  #title[Teplotní roztažnost - přelomení litinové tyčky]
  Metodický list
]

= Teoretický základ
== Teplotní roztažnost
Z pohledu kinetické teorie látek odpovídá teplota _kinetické energii_ jednotlivých atomů látky. Speciálně pro krystalické látky, tj. látky s pravidelnou krystalickou strukturou hovoříme o oscilačním pohybu kolem nějaké rovnovážné polohy v krystalické struktuře, ke které je částice vázána meziatomovými silami. Při vyšší teplotě, tedy vyšší kinetické energii pohybu, kmitají částice s vyšší amplitudou a jejich střední vzdálenost se zvětšuje. Tento jev nazýváme *teplotní roztažností* @hrw[s. 501]. Při jednom stupni volnosti, tedy představme si tenkou dlouhou tyč délky $l_0$, popisujeme tento jev následujícím vztahem:

$
  l = l_0 (1 + alpha Delta T)
$

kde $alpha$ je koeficient teplotní roztažnosti a $Delta T$ je změna teploty tělesa.

Obdobně popisujeme objemovou roztažnost jako roztažení ve 3 směrech následujícím vztahem:

$
  V = V_0 (1 + beta Delta T)
$

kde platí $beta =^~ 3 alpha$ @hrw[s. 502].
== Elastická deformace
Pro popis deformací a napětí zavádíme pojem *kontinua*, idealizovaného spojitého prostředí. V tom popisujeme vztah mezi napětí a deformací následujícím vztahem, který nazýváme *Hookův zákon*:

$
  ts(tau) = ts(c) space ts(e)
$

kde $ts(tau)$ je tenzor napětí, $ts(c)$ je tenzor 4. řádu nazývaný *tenzor elastických koeficientů* a $ts(e)$ je *tenzor deformace*.

Pro izotropní látky se díky symetriím zmenší počet konstant na dvě - $lambda, mu$, kterým říkáme *Lamého konstanty*. Platí následující vztah:

$
  E = (mu(3 lambda + 2 mu))/(lambda + mu)
$

Kde $E$ je tzv. *Youngův modul v tahu* @hrw[s. 343--344], s jehož pomocí se zjednoduší předchozí tenzorový vztah pro tlak nebo tah ve směru deformace na:

$
  tau_11 = E e_11
$

#pb()
= Experiment
== Pomůcky
- kahan
- železná tyč s otvorem na jednom konci a závitem na druhém
- matice
- klíč
- litinová tyčka
- držák na železnou tyč

== Nákres experimentu

#align(center)[
  #cetz.canvas(length: 1cm, {
    import cetz.draw: *

    // železná tyč
    rect((0.5, 1), (13.5, 2), fill: silver)

    content((7, 1.5), [železná tyč])

    // držák
    rect((0, -0.5), (14, 0), fill: gray)
    rect((11.5, 0), (12, 3), fill: gray)
    rect((2, 0), (2.5, 3), fill: gray)

    content((7, -0.25), "držák")

    // závit
    for i in range(5) {
      let x = 0.55 + i * 0.15
      line((x, 1), (x + 0.1, 2))
    }

    // matice
    rect((1.3, 0.6), (2, 2.4), fill: silver)
    line((1.3, 1.05), (2, 1.05))
    line((1.3, 1.95), (2, 1.95))

    content((-1, 1.5), "matice")
    line((-0.25, 1.5), (1.8, 1.5), mark: (end: "stealth"))

    // litinová tyčka
    circle((12.25, 1.5), radius: 0.25, fill: black)

    content((15.5, 1.5), "litinová tyčka")
    line((14, 1.5), (12.5, 1.5), mark: (end: "stealth"))
  })
]

== Provedení experimentu
Železnou tyč nahřejeme kahanem patřičně dlouho, pak vložíme do držáku (viz nákres), zasuneme do otvoru litinovou tyčku a pevně utáhneme maticí. Dále pak čekáme, dokud se tepelnou výměnou s okolím železná tyč neochladí a nevznikne v ní dostatečně velké napětí na přelomení litinové tyčky upevněné v otvoru.

Tyč se tedy díky teplotní roztažnosti roztáhla a v tomto roztaženém stavu jsme ji upevnili do držáku. Tyč se postupně ochlazuje a stahuje se do původní polohy, čemuž ale brání držák. V tyči tedy vzniká napětí, které po dostatečně dlouhé době přelomí litinovou tyčku.

#pb()
== Poznámky - Ověření platnosti teoretických vztahů
Předpokládáme, že "železná" tyč je reálně z nízkouhlíkové oceli (např. S235). Počítáme s ohřátím tyče o $Delta T = 400 unit("kelvin")$, dále používáme tabulkovou hodnotu modulu pružnosti v tahu pro S235 $E = 210 unit("giga pascal")$ @ec3-table a koeficientu teplotní roztažnosti \ $alpha = 12 dp 10^(-6) unit("kelvin-1")$ @ec3-table. Počítáme s tyčí o délce $L_0 = 0.2 unit("meter")$ a plošným průřezem \ $a^2 = 0.0004 space unit("meter^2")$.

Prodloužení po ohřátí tedy bude:

$
  Delta L = L_0 alpha Delta T = 0.2 dp 12 dp 10^(-6) dp 400 = 0.00096 unit("meter") = 0.96 unit("mm")
$

Maximální napětí v železné tyči tedy bude:

$
  sigma_"max" = E (Delta L)/L_0 = 210 dp 10^9 dp 0.00096/0.2 = 1008000000 unit("pascal") eq.dot 1 unit("giga pascal")
$

To je sice větší, než je mez pevnosti a mez kluzu oceli S235, které jsou přibližně $360 unit("mega pascal")$ a $235 unit("mega pascal")$, ale litinová tyčka není dostatečně pevná a tak praskne dříve.

\
\

Maximální síla, kterou může železná tyč tedy působit na litinovou tyčku bude:

$
  F_"max" = sigma a^2 = E (Delta L)/L_0 a^2 = 210 dp 10^9 dp 0.00096/0.2 dp 0.0004 = 403200 unit("newton") eq.dot 0.4 unit("mega newton")
$

Pro litinovou tyčku předpokládáme, že je např. z GJL-150, a používáme tedy tabulkovou hodnotu meze pevnosti ve smyku $tau_"ps" = 170 unit("mega pascal")$ @roeth-gjl.

Pro přelomení tyčky o průměru $d = 0.01 unit("meter")$ podepřené ze stran ve dvou bodech bude tedy potřeba síla

$
  F_"zlom" = 2 tau_"ps" pi d^2/4 = 2 dp 170 dp 10^6 dp pi dp 0.01^2/4 eq.dot 26700 unit("newton")
$

Touto silou bude železná tyč působit před dosažením její meze kluzu, takže výpočet odpovídá pozorování.

#pb()
#bibliography("refs.yml", title: "Použitá literatura")
