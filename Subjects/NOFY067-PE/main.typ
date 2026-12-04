#import "@preview/cetz:0.5.2"
#import "@local/mod:0.1.0": *

#show: boilerplate

= Fyzika v experimentech - teplotní roztažnost

#cetz.canvas({
  import cetz.draw: *
  rect((0, 0), (8, 1), fill: gray.lighten(70%), stroke: gray.darken(40%))
  rect((2.5, -2.2), (5.5, -1.5), fill: orange.lighten(70%), stroke: orange.darken(30%))
  content((4, -1.85), [Plamen], anchor: "center")
  bezier((3.2, -1.4), (3.2, -0.1), (2.9, -1.0), (3.5, -0.6))
  bezier((4.0, -1.4), (4.0, -0.1), (3.7, -1.0), (4.3, -0.6))
  bezier((4.8, -1.4), (4.8, -0.1), (4.5, -1.0), (5.1, -0.6))
  line((0, 0.5), (-1.2, 0.5), mark: (end: ">"))
  line((8, 0.5), (9.2, 0.5), mark: (end: ">"))
  content((4, 1.05), [Železná tyč], anchor: "south", padding: 0.1)
  content((4, -2.6), [$Delta T = 400$ °C], anchor: "north", padding: 0.1)
})

máme železnou tyč kterou nahřejeme, roztáhne se podle:
$
     V & = V_0 (1 + beta Delta T) \
  beta & = 3 alpha \
$

pro Fe je $alpha = 12 dp 10^(-6) space unit("kelvin-1")$

Začínáme s tyčí $L_0 &= 0.2 space unit("meter")$ a plošným průřezem $a^2 = 0.0004 space unit("meter2")$

můžeme předpokládat že natažení v delším rozměru tyče bude:

$
          L' & = L_0 (1 + alpha Delta T) \
          L' & = 0.2 (1 + 12 dp 10^(-6) dp 400) = 0.20096 unit("meter") \
  => Delta L & = L' - L_0 = 0.00096 unit("meter") = 0.96 unit("mm") \
$

Pro železo je Youngův modul $E eq.dot 210 unit("GPa")$, maximální napětí tedy bude:

$
  sigma & = E (L' - L_0)/L_0 =E (Delta L)/L_0
$

a maximální síla na litinovou tyčku

$
  F & = sigma S & = E (Delta L)/L_0 a^2 = 210 dp 10^9 0.00096/0.2 0.0004 = 403200 unit("newton") = 0.4 unit("mega newton")
$

dává smysl, potvrzuje clanker

Poznámka: tato hodnota je vyšší než se standardně udává mez pevnosti železa, takže předtím než touto silou zapůsobí by vzorek prasknul

Musíme tedy srovnat s mezí pevnosti ve smyku litiny(nejspíše tzv. *šedé litiny* - krystalická struktura *perlit* nebo *ferit*), k té jsem našel hodnoty kolem $tau_"ps" 0.2 unit("giga pascal")$

což víceméně vychází
