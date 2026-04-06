

#set text(
  font: "Libertinus Serif",
  size: 11pt,
)

#let accent = rgb("#063bcc")
#let separateur = line(length: 100%, stroke: (paint: accent, thickness: 1.2pt))

#align(center)[

  // --- Header / affiliation ---
  #text(size: 13pt, fill: accent)[
    Télécom SudParis
  ]

  #text(size: 12pt)[
    Étudiant en deuxième année - Mathématiques appliquées et informatique
  ]

  #v(8mm)
  #separateur

  // Le block agit comme un conteneur avec un "padding" en haut et en bas
  #block(inset: (y: 5mm))[
    #stack(
      dir: ttb,
      spacing: 8mm,
      text(size: 20pt, weight: "bold")[Projet personnel - Asset Liability Management],
      text(size: 16pt)[RVMANO Records : Survivre au flop d'un album musical],
      text(size: 12pt, style: "italic")[Étude de cas : sécurisation financière d’un label musical],
    )
  ]

  #separateur

  #v(12mm)

  // --- IMAGES (ZONE IMPORTANTE) ---
  // --- IMAGES (ZONE IMPORTANTE) ---
  #grid(
    columns: (1fr, 1fr),
    // Divise l'espace en deux colonnes strictement égales
    gutter: 10mm,
    align: center + horizon,
    // Centre les images horizontalement et verticalement
    image("image1.png", width: 100%), image("image2.png", width: 100%),
  )

  #v(15mm)

  // --- Infos projet ---
  #grid(
    columns: 1,
    gutter: 4mm,
  )[
    #text(size: 11pt)[
      *Auteur *: Thibaud OU
    ]

    #text(size: 11pt)[
      Quantitative Research – Asset Liability Management
    ]

    #text(size: 11pt)[
      *Type *: Étude de cas en finance quantitative
    ]

    #text(size: 11pt)[
      *Cas d’étude* : RVMANO Records (label fictif)
    ]
  ]

  #v(10mm)

  // --- Mots-clés ---
  #text(size: 10pt)[
    *Mots-clés* : ALM, immunisation, duration, convexité,
    gestion actif-passif, obligations
  ]

  #v(10mm)

  // --- Footer ---
  #text(size: 10pt)[
    Paris, France — 2026
  ]
]
