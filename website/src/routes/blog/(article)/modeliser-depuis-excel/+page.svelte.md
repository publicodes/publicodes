---
title: 'Transformer un Excel en modèle Publicodes'
description: 'Exemple de transformation d’un fichier Excel en modèle Publicodes avec l’analyse du cycle de vie des usages numériques'
author: Clément et Emile Rolley
date: 2027-01-15
tags: modelisation, langage, open-data
icon: 🧮
featured: true
---

Comme nous le décrivons souvent, une règle publicodes pourrait s’apparenter à une cellule excel. Mais en mieux :)

Fini les A22, B3 et autre AC457, une règle publicodes est nommée, elle possède son unité, son type et même sa propre page de documentation. Dans cet article de blog, on vous montre avec un exemple, comment transformer un excel complexe en un modèle publicodes adapté pour une réutilisation dans une application web, tout en fiabilisant les calculs.

### Un tableur pour calculer l’empreinte multi-critères du streaming, de l’envoi d’un email ou encore du stockage d’un fichier

_Téléchargeable depuis le dépôt_

Pour cet exemple, nous nous appuyons sur un cas récent avec la modélisation de l’empreinte de services numériques réalisées via un tableur excel, réutilisé pour le [simulateur Impact CO2 “Usages Numériques”](https://impactco2.fr/outils/usagenumerique). L’équipe Calinou a assuré la migration.

Il est question ici de calculer l’impact des différentes étapes du cycle de vie de l’envoi d’un mail, de quelques heures de streaming ou visioconférence mais également du téléchargement de fichier. Le périmètre est large : sont pris en compte la fabrication et utilisation des appareils mais également les équipements et data centers alloués pour la transmission et le stockage des données. Chacune des étapes sont modélisées de la même manière, mais avec des paramètres d’entrée différents selon l’usage en question. On considérera pour un mail un temps d’écriture et lecture de quelques secondes alors qu’on parlera d’heure de visionnage pour le streaming. Néanmoins, on retrouve des blocs de calcul communs, dupliqués dans chacun des onglets.

### Publicodes pour factoriser

Les nombreux blocs dupliqués dans cet exemple rend la maintenance et mise à jour des calculs compliquée. L’une des force de Publicodes est la possibilité de factoriser un bloc de formules successives complet pour le réutiliser avec un _contexte_ de paramètres différents, à l’image d’une fonction, alors qu’un tableur est fait d’abord pour répliquer la formule d’une cellule. Ce fonctionnement rend les calculs sujets aux erreurs. Nous avons donc modéliser indépendamment de l’usage les blocs `terminaux`, `transmission`, `data center`. Si on prend l’exemple de la transmission, on a alors, en lieu et place de la duplication d’une cinquantaine de cellules, les appels d'un module "transmission" défini une fois via contextes :

```yaml
streaming . transmission:
    valeur: transmission par défaut
    contexte:
        transmission par défaut . taille par défaut: streaming . taille
        transmission par défaut . réseau par défaut: streaming . transmission . réseau
        transmission par défaut . débit: streaming . qualité . débit
    unité: gCO2e
```

```yaml
email . transmission . récepteur:
    valeur: transmission par défaut
    contexte:
        transmission par défaut . taille par défaut: email . taille en Go * email . destinataires
        transmission par défaut . réseau par défaut: email . réseau
    unité: gCO2e
```

### Publicodes pour corriger des erreurs

Lors de la migration, l’un des élément les plus probant a été la détection d’erreur dans les formules excel via la vérification des unités. En effet, dans le configurateur, plusieurs formules utilisent la cellule du temps de visionnage d’une vidéo. Cette cellule est exprimée en minutes, et doit être convertie en heure pour le calcul du volume de données associée (via le débit en Go/h). Cependant, dans la première version de travail, nous avons noté 2 division successives par 60 dans la chaine de formules des différentes cellules lors de la réécriture vers Publicodes qui impose la conversion explicite des unités. Exemple !

_Excel (ou il faut s’imaginer que les formules ne sont visibles qu’au clic)_

```yaml
A: 60 # min
B: = A / 60 # h
C: 3 # Go/h
D: = C * A / 60 # Go/min erreur difficile à détecter
```

_Publicodes_

```yaml
streaming . durée:
	valeur: 60
	unité: min

streaming . durée en heures:
	valeur: durée / 60 min # conversion explicite obligatoire sinon erreur
	unité: h

streaming . débit:
	valeur: 3
	unité: Go/h

straming . taille:
	valeur: débit * durée en heures / 60 min
	unité: Go # erreur car l'unité attendue ne correspond pas à l'unité inférée
```

<Callout type="warning">

Avertissement ➡️ Dans la règle "streaming . taille"

⚠️ Erreur lors de la conversion d'unité explicite

ℹ️ [ EngineError ]

✖️ Impossible de convertir l'unité 'Go/min' en 'Go'

</Callout>

### Publicodes pour faciliter les mises à jour

L’ajout de tests de non régression lors de ce type de travaux est essentielle et peu évidente dans un Excel (je n’ai pas creusé l’existence de plug-in qui permettraient de le faire). Pour ce configurateur, la seule manière de voir l’impact d’une modification était d’ouvrir 2 tableurs en même temps. Publicodes embarque “gratuitement” cette fonctionnalité avec la possibilité de générer de nombreux cas de tests très facilement. Ainsi, lors de la mise à jour d’un coefficient ou d’une formule, il est possible de vérifier que les résultats attendus sont cohérents. Cela permet de fiabiliser les calculs et de s’assurer que les modifications n’ont pas d'effet de bord sur d’autres usages.

### Publicodes pour l’intégration dans des applicactions web

Passer par un modèle Publicodes plutôt qu’un tableur permet une intégration presque directe dans une application web. En effet, le moteur Publicodes peut être embarqué dans une application web et rendre accessible les calculs aux utilisateur·ices qui renseigneront leurs propres paramètres via un formulaire ludique comme dans le [simulateur Impact CO2](https://impactco2.fr/outils/usagenumerique). La mise à jour des chiffres par l'équipe technique est également simplifiée : il suffit de monter la version du paquet publicodes acv-numérique pour béénficier des dernières modifications du mainteneur·euse.

<Callout type="tip">

Enfin, et c'est sans doute l'un des points les plus différenciants, Publicodes permet de générer automatiquement une <a href="https://incubateur-ademe.github.io/publicodes-acv-numerique/">documentation</a> complète et détaillée de l’ensemble des règles.

</Callout>

### Publicodes n’est pas (encore) la solution miracle

Ce travail a permis de mettre en lumière certaines lacunes du langage. La première est la difficulté pour des personnes non techs de s’emparer de Publicodes. Le langage est simple mais il nécessite aujourd'hui de mettre en place un environnement de développement local pour pouvoir l’utiliser. Un mode "studio" en ligne, poussé, est en cours de réflexion.

Un autre ecueil du langage est la modélisation multi-critères. Dans le cas d'ACV, différents indicateurs sont calculés (et pas seulement l'empreinte carbone). Pour le moment, il est nécessaire de créer des modèle de calcul par indicateur (ex: la brique transmission pour l'empreinte carbone, pour l'empreinte eau etc...). On pourrait imaginer une manière de factoriser ces modèles multi-critères pour éviter la duplication des formules de calculs. Dans la continuité de ce problème, l'écriture des règles relatives aux facteurs d'émission est assez verbeuse. C'est là ou l'excel est pratique : si je souhaite mettre à jour l'ensemble des celulles d'un tableau, c'est immédiat via un copier/coller. Avec Publicodes, il faut passer par un script.
