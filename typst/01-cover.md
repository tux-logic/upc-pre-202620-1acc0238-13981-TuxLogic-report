``` {=typst}
#import "typst/header.typ": *
#align(center)[
  #v(0.5cm)
  #image("assets/general/UPC_logo.png", width: 130pt)
  #v(1em)
  #text(size: 15pt, weight: "bold", fill: rgb("#1e3a8a"))[Universidad Peruana de Ciencias Aplicadas]
  
  #text(size: 12pt, fill: rgb("#334155"))[Carrera de Ingeniería de Software]

  #v(1em)

  #text(size: 13pt, weight: "bold", fill: rgb("#b91c1c"))[1ACC0238 -- Aplicaciones para Dispositivos Móviles]

  #text(size: 11pt)[*NRC:* 13981]

  #v(1.5em)

  #rect(width: 100%, fill: rgb("#f8fafc"), stroke: 1pt + rgb("#1e3a8a"), radius: 6pt, inset: 14pt)[
    #text(size: 20pt, weight: "bold", fill: rgb("#1e3a8a"))[Informe del Trabajo Final]
  ]

  #v(1.2em)

  #grid(
    columns: (1fr, 1fr),
    gutter: 20pt,
    align: (left, left),
    [
      #text(weight: "bold", fill: rgb("#1e3a8a"))[Docente:] Mayta Guillermo, Jorge Luis \
      #text(weight: "bold", fill: rgb("#1e3a8a"))[Equipo:] TuxLogic
    ],
    [
      #text(weight: "bold", fill: rgb("#1e3a8a"))[Proyecto:] ShiftIq
    ]
  )

  #v(1.2em)

  #text(size: 12pt, weight: "bold", fill: rgb("#1e3a8a"))[Integrantes]
  #v(0.4em)
  #table(
    columns: (110pt, 1fr),
    align: (center, left),
    table.header([Código], [Apellidos y Nombres]),
    [u20241e299], [Mamani Vilca, Alan Jaivi],
    [u202419485], [Machacca Soto, Aldo Jeanfranco],
    [U202319440], [Mallqui Vilca, Dhilsen Armil],
    [u202224130], [Ramos Hinostroza, Diego Antonio],
    [u202316878], [Vidal Malaga, Jareth Beycker],
  )

  #v(1.5cm)

  #text(size: 11pt, weight: "bold", fill: rgb("#64748b"))[Período 202620 -- Noviembre 2026]
]
#pagebreak()
```
