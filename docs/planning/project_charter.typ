#import "../report/mod-ilm-template.typ": *
#set text(lang: "fr")

#show: ilm.with(
  title: [Cahier des Charges : RVMANO Records],
  authors: "Thibaud Ou",
  date: datetime.today(),

  // On active la table des matières pour ce document
  table-of-contents: outline(title: "Sommaire", indent: auto),

  cover-page: [
    #set text(font: "Libertinus Serif", size: 11pt)
    #let accent = rgb("#1d4ed8")
    #let separateur = line(length: 100%, stroke: (paint: accent, thickness: 1.2pt))

    #align(center)[

      // --- En-tête ---
      #grid(
        columns: (1fr, 1fr),
        align: (left, right),
        text(size: 11pt, fill: accent, weight: "bold")[TÉLÉCOM SUDPARIS],
        text(size: 10pt, fill: rgb("#d93025"), weight: "bold")[CONFIDENTIEL],
      )
      #v(2mm)
      #separateur

      #v(20mm)

      // --- Bloc Titre Principal ---
      #block(inset: (y: 10mm))[
        #stack(
          dir: ttb,
          spacing: 8mm,
          text(size: 26pt, weight: "bold", fill: accent)[CAHIER DES CHARGES],
          text(size: 18pt)[Projet ALM \ RVMANO Records : Survivre au "flop" d'un album musical],
          text(
            size: 14pt,
            style: "italic",
          )[Étude de cas : Comment la gestion actif-passif sécurise l'industrie musicale.],
        )
      ]

      #v(15mm)

      // --- Résumé de la mission (Pitch) ---
      #block(
        width: 85%,
        inset: 15pt,
        fill: luma(250),
        radius: 4pt,
      )[
        #text(size: 11pt, style: "italic")[
          "Un label fictif rachète les catalogues de deux artistes. Comment placer 500 000€ en obligations pour honorer ses engagements même si un album flop ?"
        ]
      ]

      #v(15mm)

      // --- Tableau des Métadonnées ---
      #align(center)[
        #table(
          columns: (auto, auto, auto, auto),
          align: left,
          stroke: 0.5pt + luma(200),
          fill: (_, y) => if y == 0 { fill-color } else { none },

          [*Référence Projet*], [*Niveau d'étude*], [*Durée allouée*], [*Statut*],
          [CDC-RVMANO-2026], [Master 1 (M1)], [5 Semaines], [Validation J1],
        )
      ]

      #v(20mm)

      // --- Identification des parties ---
      #grid(
        columns: (1fr, 1fr),
        gutter: 15mm,
        align: left,

        block(
          width: 100%,
          inset: 10pt,
          stroke: (left: 2pt + accent),
          fill: luma(250),
        )[
          #text(size: 12pt, weight: "bold", fill: accent)[MAÎTRISE D'OUVRAGE (MOA)] \
          #v(3mm)
          *Client :* RVMANO Records \
          *Secteur :* Label Musical Indépendant \
          *Bénéficiaires :* La Rvfleuze, La Mano 1.9
        ],

        block(
          width: 100%,
          inset: 10pt,
          stroke: (left: 2pt + accent),
          fill: luma(250),
        )[
          #text(size: 12pt, weight: "bold", fill: accent)[MAÎTRISE D'ŒUVRE (MOE)] \
          #v(3mm)
          *Consultant / Étudiant :* Thibaud OU \
          *Entité :* Télécom SudParis \
          *Département :* Mathématiques & Finance
        ],
      )

      #v(1fr)

      // --- Footer ---
      #separateur
      #v(2mm)
      #text(size: 10pt, luma(100))[
        Ce document définit les jalons de l'étude de cas RVMANO Records. \
        Livrables attendus : Rapport Typst, Notebook Python, Publications LinkedIn et Instagram.
      ]
    ]
  ],
)

// ==========================================
// CONTENU DU CAHIER DES CHARGES
// ==========================================

= La méthode de planification

Tout projet technique et de communication se planifie en 4 couches, dans cet ordre précis :

#align(center)[
  #table(
    columns: (auto, auto, 1fr),
    align: left,
    stroke: 0.5pt + luma(200),
    fill: (_, y) => if y == 0 { fill-color } else { none },
    [*Niveau*], [*Étape*], [*Question directrice*],
    [1], [*LIVRABLE FINAL*], [Qu'est-ce que je veux montrer au monde ?],
    [2], [*JALONS*], [Quels états intermédiaires prouvent que j'avance ?],
    [3], [*TÂCHES*], [Qu'est-ce que je fais concrètement chaque session ?],
    [4], [*APPRENTISSAGE*], [Qu'est-ce que je dois comprendre avant chaque tâche ?],
  )
]

#blockquote[
  *Règle d'or :* La plupart des gens commencent par la couche 4 (lire des livres) et n'atteignent jamais la couche 1. On fait l'inverse — on part du livrable et on remonte.
]

= Les livrables finaux

Complète ces phrases avant de coder quoi que ce soit. Ce sont tes boussoles.

- *Rapport Typst* \
  Mon rapport montre que les royalties de _R.A.T_ et _Numéro d'écrou_ peuvent être modélisées comme des flux financiers, et qu'un portefeuille obligataire peut immuniser RVMANO Records contre leur volatilité.

- *Post LinkedIn* \
  Mon LinkedIn prouve aux recruteurs que je sais formuler un problème ALM réel, l'implémenter, et l'interpréter avec le vocabulaire d'un actuaire.

- *Reel Instagram* \
  Mon Reel explique à n'importe qui pourquoi un label musical doit penser comme un assureur.

= Les 5 jalons du projet

Un jalon est un état vérifiable de l'extérieur — pas "j'ai compris", mais "je peux faire".

#align(center)[
  #table(
    columns: (auto, auto, 1fr, auto),
    align: (center, left, left, center),
    stroke: 0.5pt + luma(200),
    fill: (_, y) => if y == 0 { fill-color } else { none },
    [*Jalon*], [*Nom*], [*Critère de validation*], [*Semaine cible*],
    [*J1*], [Je comprends le problème], [Tu expliques RVMANO Records en 3 phrases à un non-matheux], [Semaine 1],
    [*J2*], [Je maîtrise les briques], [Tu codes actualisation + duration from scratch sans copier], [Semaine 2],
    [*J3*], [Prototype qui tourne], [Graphique flux royalties R.A.T + Numéro d'écrou vs coûts], [Semaine 3],
    [*J4*], [Projet complet], [Optimisation + stress test + graphiques exportés proprement], [Semaine 4],
    [*J5*], [Projet communiqué], [Rapport Typst PDF + LinkedIn publié + Reel filmé et monté], [Semaine 5],
  )
]

= Planning semaine par semaine

Basé sur 1 à 2h par soir en semaine, complété par un sprint le weekend en semaine 2.

== S1 — Comprendre avant de coder (J1 + base J2)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Jour*], [*Durée*], [*Tâche*],
  [Lundi], [1h], [Shiller Yale ep.1 (YouTube) — intuition de l'actualisation. Prendre des notes sur papier.],
  [Mardi], [1h], [Fabozzi chap.1 (20 pages) — prix d'une obligation, duration. Faire un exemple numérique à la main.],
  [Mercredi], [1h30], [Coder ces deux concepts from scratch en Python (numpy uniquement, pas de librairie finance).],
  [Jeudi], [1h], [Chercher données publiques La Mano (Spotify, certifications). Rédiger `hypotheses.md`.],
  [Vendredi], [1h], [Écrire 3 paragraphes : le problème RVMANO Records. C'est ton future intro du rapport.],
)
*Livrable de la semaine :* Notebook Python prix/duration + `hypotheses.md` + 3 paragraphes d'introduction.

== S2 — Le prototype du weekend (J3)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Jour*], [*Durée*], [*Tâche*],
  [Lundi], [1h], [Coder : fonction royalties R.A.T calée sur certifications réelles (30M streams, 15M streams).],
  [Mardi], [1h], [Coder : fonction royalties Numéro d'écrou — 3 scénarios (optimiste / central / pessimiste).],
  [Mercredi], [1h], [Coder : modèle de coûts fixes RVMANO Records sur 5 ans.],
  [Jeudi], [1h], [Coder : courbe des taux Nelson-Siegel + prix obligations zéro-coupon.],
  [Sam. matin], [3h], [Sprint : assembler toutes les briques. Premier graphique flux actif/passif.],
  [Sam. apr-m], [2h], [Sprint : optimisation du portefeuille obligataire avec `scipy.optimize`.],
  [Dim. matin], [2h], [Sprint : stress test "Numéro d'écrou qui flop" — scénario pessimiste.],
  [Dim. apr-m], [1h], [Nettoyer graphiques, les exporter en PNG haute résolution. Push sur GitHub.],
)
*Livrable de la semaine :* 4 graphiques PNG propres + code commenté sur GitHub.

== S3 — Approfondir et rédiger (J4 + début J5)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Jour*], [*Durée*], [*Tâche*],
  [Lundi], [1h], [Boyd chapitres 1-2 (convex optimization) — comprendre pourquoi le problème est convexe.],
  [Mardi], [1h], [Boyd chapitre 2 suite — intuition de la dualité. Relier à la duration matching.],
  [Mercredi], [1h30], [Ajouter stress test de taux : choc +100bps EIOPA. Vérifier que le surplus reste positif.],
  [Jeudi], [1h], [Démarrer rapport Typst : structure uniquement (6 sections), pas encore le contenu.],
  [Vendredi],
  [1h30],
  [Rédiger sections 1 et 2 du rapport. Règle : chaque formule = une phrase d'intuition en français.],
)
*Livrable de la semaine :* Rapport Typst sections 1-2 rédigées + stress test taux implémenté.

== S4 — Finir le rapport + préparer LinkedIn (Fin J4 + J5 en cours)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Jour*], [*Durée*], [*Tâche*],
  [Lundi], [1h], [Rédiger section 3 du rapport : le portefeuille obligataire et Nelson-Siegel.],
  [Mardi], [1h], [Rédiger section 4 : immunisation et duration matching. Relier à la dualité de Legendre.],
  [Mercredi], [1h], [Rédiger sections 5-6 : stress tests + conclusion + perspectives.],
  [Jeudi], [1h30], [Construire le carousel LinkedIn (10 slides) sur Canva. Template sobre, graphiques intégrés.],
  [Vendredi], [1h], [Rédiger 3 versions du post LinkedIn : accroche courte / post principal / commentaire technique.],
)
*Livrable de la semaine :* Rapport Typst complet (PDF exporté) + carousel LinkedIn prêt à publier.

== S5 — Publication et Reels (J5 complet)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Jour*], [*Durée*], [*Tâche*],
  [Lundi], [45min], [Filmer le Reel : répéter le script 2-3 fois, filmer en lumière naturelle, téléphone suffit.],
  [Mardi], [1h30], [Monter le Reel sur CapCut : sous-titres auto + correction, musique discrète, cuts rythmés.],
  [Mercredi], [1h], [Pousser rapport sur GitHub avec README propre. Mettre le lien dans ta bio LinkedIn.],
  [Jeudi], [30min], [Publier LinkedIn à 8h-9h (meilleure portée). Répondre à chaque commentaire dans les 2h.],
  [Vendredi], [30min], [Publier Reel Instagram à 18h. Crossposter le lien en commentaire du post LinkedIn.],
)
*Livrable de la semaine :* Projet 100% publié : GitHub + LinkedIn + Instagram.

= Ce que tu apprends et quand

Liste minimale, dans l'ordre. Chaque lecture débloque une brique du code.

#table(
  columns: (auto, 1fr, 1fr, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*Quand*], [*Quoi lire*], [*Où*], [*Ce que ça débloque*],
  [Sem. 1 — Lun.], [Shiller Yale ep.1], [YouTube (gratuit)], [Intuition actualisation],
  [Sem. 1 — Mar.], [Fabozzi chap.1 (20p)], [PDF en ligne], [Prix obligation, duration],
  [Sem. 2], [Rien — tu codes], [—], [Prototype : apprentissage par la pratique],
  [Sem. 3], [Boyd chap.1-2 (40p)], [PDF gratuit stanford.edu], [Comprendre pourquoi scipy marche],
  [Sem. 4], [Cours ISFA actuariat chap.1], [En ligne gratuit], [Expliquer la mortalité dans le rapport],
  [Après projet], [Hull chap.4-6], [Bibliothèque / PDF], [Swaps de taux, ALM avancé],
)

#blockquote[
  *Anti-procrastination :* Tu n'as pas le droit de lire plus d'1h avant de coder. Lire sans coder, c'est de la fausse progression.
]

= Communication — LinkedIn & Instagram

== Carousel LinkedIn (10 slides)

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + luma(200),
  fill: (_, y) => if y == 0 { fill-color } else { none },
  [*N°*], [*Titre*], [*Contenu*],
  [1], [Hook], ["Les labels musicaux ont besoin de maths d'assureur pour survivre"],
  [2], [Le problème ALM], [RVMANO Records — actif vs passif en une image],
  [3], [C'est quoi la duration ?], [Intuition visuelle, pas de formule],
  [4], [Les royalties comme flux], [Courbe R.A.T vs Numéro d'écrou],
  [5], [L'optimisation convexe], [Formule + intuition en une phrase],
  [6], [Résultat avant immunisation], [Graphique surplus qui s'effondre],
  [7], [Résultat après immunisation], [Graphique surplus qui tient],
  [8], [Stress test — album qui flop], [Scénario pessimiste Numéro d'écrou],
  [9], [Le lien avec la thermodynamique], [Ton angle original — Legendre en 2 lignes],
  [10], [Ce que j'ai appris + GitHub], [Call to action, lien rapport],
)

== Script Reel Instagram (60-90 secondes)

- *0-5s — Hook visuel :* "Les assureurs gèrent des milliards avec des maths musicales"
- *5-20s — Le problème :* RVMANO Records : royalties irrégulières, coûts fixes. Comment survivre ?
- *20-40s — La solution :* Montrer le graphique flux actif/passif animé. Duration matching en une phrase.
- *40-60s — Le résultat :* Stress test — album qui flop. Surplus qui tient avec immunisation.
- *60-75s — Call to action :* "Code sur GitHub, rapport complet sur LinkedIn, follow pour la suite"

_Timing de publication : LinkedIn le jeudi matin (8h-9h). Instagram Reels le vendredi 18h. Ne publie pas tout le même jour — l'algorithme pénalise ça._

= Les 3 questions à poser avant chaque session

1. *Quel jalon est-ce que je vise ce soir ?* \
  Ne commence jamais une session sans avoir répondu à ça.
2. *Quel est le livrable vérifiable de cette session ?* \
  Pas "comprendre" — un fichier, un graphique, un paragraphe.
3. *Si je bloque, quelle est la ressource minimale ?* \
  Pas un livre entier — la page précise dont j'ai besoin.
