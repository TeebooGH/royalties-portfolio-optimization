#import "mod-ilm-template.typ": *
#set text(lang: "fr")

#show: ilm.with(
  title: [RVMANO Records : Survivre au flop d'un album],
  authors: "Thibaud Ou",
  date: datetime.today(),
  bibliography: bibliography("bib.yml"),
  figure-index: (enabled: true),
  table-index: (enabled: true),
  listing-index: (enabled: true),
  cover-page: [#include "custom-cover.typ"],

  // 1. On désactive la table des matières par défaut du template
  table-of-contents: none,

  // 2. On utilise 'preface' pour regrouper le Résumé et la Table des matières
  preface: [
    // (Optionnel) En-têtes centrés si vous souhaitez reproduire le haut de la page 2 du PDF


    // Section Résumé (outlined: false empêche le résumé d'apparaître dans le sommaire)
    #align(center)[#heading(level: 1, outlined: false)[Résumé]]
    Insérez ici le résumé de votre étude de cas sur la sécurisation des investissements
    de RVMANO Records face à la volatilité et au risque d'échec commercial d'un album.

    #v(3em) // Espace vertical pour aérer la page entre le résumé et le sommaire

    // Appel manuel de la table des matières
    #outline(
      title: "Table des matières",
      indent: auto,
    )
  ],
)


= Introduction

== Le Contexte

_La Rvfleuze _et _La Mano 1.9_ sont deux de mes artistes musicaux favoris et d'incontestables étoiles montantes de la scène rap française. \
Leurs récents succès en témoignent : la sortie de l'album _"Numéro d'écrou"_ de _La Rvfleuze _connaît déjà un franc succès (2,34 millions d'écoutes sur Spotify France en seulement 24h @tweet_billboard), tandis que l'album _"R.A.T."_ de _La Mano_ est déjà certifié Or en France. \ Ce dernier enchaîne d'ailleurs les certifications avec des singles Diamant (_Sexy Woman_), Platine (_I'm Sorry_), et Or (_Businessman_, _SWAT_ feat SDM et _Crime ensoleillé_ feat Tiakola).

Ils ne connaissent manifestement que le début d'une ascension prometteuse.

== Le Problème

Mais derrière ces succès artistiques, une question financière cruciale se pose : comment un label de musique peut-il investir intelligemment sur le développement de ces artistes, tout en se couvrant sur le long terme face au risque de volatilité, ou dans le pire des scénarii, d'un album qui "floppe" ?

== La Démarche

C'est dans ce contexte que j'ai imaginé *RVMANO Records*, un label fictif rachetant les catalogues de ces deux artistes. À travers ce cas d'étude, je me positionne en tant que Quant Actuaire ALM afin de construire un portefeuille obligataire capable d'immuniser ce label imaginaire et de sécuriser ses investissements.
