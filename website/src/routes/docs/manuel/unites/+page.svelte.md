---
sidebar_position: 2
title: Unités
---

## Comprendre et utiliser les unités

Publicodes permet de préciser l'unité d'une valeur de type
[nombre](/docs/manuel/types/#nombres). L'objectif est de permettre une meilleure
compréhension des calculs en précisant directement dans le calcul l'unité des
valeurs manipulées. La **cohérence de ces unités est vérifiée automatiquement à
la compilation**, ce qui permet de détecter des erreurs de logique dans les
formules.

```publicodes title="Exemple avec unité"
prix d'un repas: 10 €/repas
nombre de repas: 5 repas

prix total: nombre de repas * prix d'un repas
```

Le calcul est inchangé, mais on a indiqué que le `prix d'un repas` s'exprime en
`€/repas` et que le `nombre de repas` est un nombre de `repas`. L'unité du `prix
total` est inférée automatiquement comme étant en `€`. En effet, le **système
d'inférence d'unité applique les simplifications usuelles** des multiplications
et divisions, l'expression `repas * €/repas`, l'unité `repas` est simplifié et
on obtient donc `€`.

Ce système d'unités permet de typer les formules de calcul et de rejeter
automatiquement des formules incohérentes :

```publicodes
prix d'un repas: 10 €/repas
nombre de repas: 5 repas
frais de réservation: 1 €/repas

prix total: nombre de repas * prix d'un repas + frais de réservation
```

Dans l'exemple ci-dessus, Publicodes détecte une erreur car les termes de
l'addition ont des unités incompatibles : d'un côté on a des `€` et de l'autre
des `€/repas`.

Cette incohérence d'unité témoigne d'une erreur de logique. Ici, une manière de
corriger l'erreur peut être de factoriser la variable `nombre de repas` dans la
formule du `prix total`.

```publicodes
prix d'un repas: 10 €/repas
nombre de repas: 5 repas
frais de réservation: 1 €/repas

prix total: nombre de repas * (prix d'un repas + frais de réservation)
```

<Callout type="info" title="Les noms d'unités sont exacts">

Publicodes n'applique ni règle de conversion ni pluralisation aux noms des
facteurs. `jour` et `jours` sont donc deux noms d'unités différents. Il faut
utiliser la même orthographe dans les valeurs qui seront combinées ou
comparées.

</Callout>

### Conversion d'unités

<Callout type="info" title="Plus de conversion automatique">

Depuis la version 2.0, il n'y a plus de conversion automatique entre les unités.
Il faut désormais l'exprimer explicitement dans le modèle.

La conversion automatique de certaines unités était source d'incompréhensions.
Des refléxion sont en cours pour pouvoir définir directement dans les modèles
des règles de conversion entre unités.

</Callout>

Le mécanisme [`unité`](/docs/mecanismes/#unité) permet quant à lui de préciser
ou de contraindre l'unité du résultat d'une règle. Il ne modifie pas sa valeur
numérique :

```publicodes
montant mensuel:
  valeur: 2500
  unité: €/mois
```

La valeur ci-dessus n'avait pas encore d'unité : `unité: €/mois` lui en affecte
une. Si la valeur avait déjà une unité incompatible, le compilateur signalerait
une erreur de cohérence.

### Puissances

Une puissance est exprimée dans le texte source en répétant le facteur. Ainsi,
`s.s` représente `s` à la puissance deux :

```publicodes
accélération: 9.81 m/s.s
vitesse après 3 secondes: accélération * 3 s
```

L'unité de `vitesse après 3 secondes` est `m/s`. Un facteur suivi directement
d'un chiffre forme un autre nom d'unité : `m2` désigne le facteur `m2`, pas
`m.m`. Les résultats inférés peuvent être affichés avec une notation telle que
`m/s^2` ; cette notation avec `^` est une représentation du résultat, et non la
syntaxe à utiliser dans le fichier source.

### Pourcentage `%`

Le symbole `%` est une unité particulière qui permet de représenter un taux.
Lorsqu'un pourcentage est multiplié par une valeur portant une autre unité, il
agit comme une échelle :

```publicodes
montant: 40 kg
moitié du montant: montant * 50%
```

Le résultat de `moitié du montant` est `20 kg`. De même, `2000 € * 10%` vaut
`200 €`. Concrètement cela est équivalent à l'expression `(2000 € * 10) * 0.01`.

Comme pour les autres unités, les pourcentages s'additionnent et se soustraient
entre eux :

```publicodes
réduction:
  valeur: 2.4% + 5.0%
  unité: '%'

taux restant:
  valeur: 100% - réduction
  unité: '%'
```

En revanche, il **n'est pas possible d'additionner ou soustraire un pourcentage
à une valeur sans unité ([ratio](#unité-ratio))**. Il est donc nécessaire
d'expliciter la conversion avec une multiplication :

```publicodes
employé à vélo: 10 employé
employé total: 100 employé

part utilisateur vélo:
  valeur: (employé à vélo / employé total) * 100%
  unité: '%'
```

Un pourcentage peut aussi être combiné à d'autres facteurs :

```publicodes
taux par voiture: 2.4%/voiture
résultat pour cinq voitures: taux par voiture * 5 voiture
```

Le résultat a pour unité `%`. Pour l'addition et la soustraction, deux unités
composées qui utilisent `%` restent soumises aux mêmes règles de compatibilité
que les autres unités.

---

## Référence

Cette partie décrit de manière systématique le comportement actuel des unités
dans Publicodes. Elle peut être utilisée pour vérifier la syntaxe d'une valeur et
l'unité produite par une opération.

### Modèle

Une unité est un produit de facteurs nommés, chacun étant associé à une
puissance entière.

- Un facteur au numérateur a une puissance positive.
- Un facteur au dénominateur a une puissance négative.
- Un facteur présent plusieurs fois voit ses puissances additionnées.
- Un facteur dont la puissance finale est nulle disparaît du résultat.
- L'ordre des facteurs n'a pas d'effet sur le sens de l'unité.

Il n'existe pas de catalogue physique fermé et les noms ne sont pas
interprétés. Publicodes compare les chaînes de caractères exactement : `kg`,
`kilogramme` et `kilo` sont trois unités différentes, de même que `jour` et
`jours`.

### Syntaxe

| Écriture           | Signification                                                   |
| ------------------ | --------------------------------------------------------------- |
| `€`                | facteur `€` au numérateur                                       |
| `kW.h`             | produit des facteurs `kW` et `h`                                |
| `€/repas`          | facteur `€` divisé par le facteur `repas`                       |
| `kW.h/personne`    | énergie par personne, avec les facteurs `kW`, `h` et `personne` |
| `/s`               | facteur `s` au dénominateur seulement                           |
| `m/s.s`            | `m` divisé par `s` deux fois                                    |
| `kW.h/panneau/m.m` | `kW.h` au numérateur, `panneau.m.m` au dénominateur             |

Un point `.` sépare deux facteurs au numérateur ou au dénominateur. Une barre
oblique `/` introduit les facteurs du dénominateur. Tous les facteurs qui
suivent la première barre oblique sont au dénominateur : `€/mois/personne` a le
même sens que `€/mois.personne`.

Un espace peut séparer le nombre de son unité. Les espaces immédiatement après
`.` ou `/` ne font pas partie de l'unité. Ainsi, `10 € /mois` a bien l'unité
`€/mois`, tandis que `10 € / mois` est lu comme une division de la valeur `10 €`
par une règle nommée `mois`. Pour éviter cette ambiguïté, une écriture compacte
telle que `€/mois` reste préférable.

Une unité est directement attachée à une valeur numérique :

```publicodes
surface: 12 m.m
puissance par panneau: 3 kW/panneau
```

La répétition d'un facteur est la manière d'exprimer une puissance dans le
fichier source :

| Écriture source | Puissance du facteur | Affichage possible du résultat |
| --------------- | -------------------: | ------------------------------ |
| `m`             |                    1 | `m`                            |
| `m.m`           |                    2 | `m^2`                          |
| `/m`            |                   -1 | `/m`                           |
| `/m.m`          |                   -2 | `/m^2`                         |

Écrire un chiffre directement à la suite d'un nom ne crée pas une puissance.
`m2` est le nom complet du facteur.

### Unité `ratio`

Une unité dont tous les facteurs se sont annulés n'a pas de dimension. Elle est
affichée sous la forme `ratio` :

```publicodes
longueur en mètres: 120 m
longueur de référence: 30 m
rapport: longueur en mètres / longueur de référence
```

Le résultat `rapport` vaut `4` et son unité est `ratio`.

Un nombre écrit sans suffixe n'a pas nécessairement une unité définitivement
fixée. Publicodes peut inférer son unité à partir du contexte :

```publicodes
prix unitaire: 12 €/article
prix de trois articles: 3 * prix unitaire
```

Ici, `3` peut être utilisé comme coefficient et le résultat reste en `€/article`.

### Déclaration explicite avec `unité`

L'attribut `unité` déclare l'unité attendue pour la valeur d'une règle. Il peut :

- donner une unité à une valeur dont l'unité n'était pas encore fixée ;
- vérifier qu'une unité inférée par une formule est celle attendue ;
- rendre le contrat de la règle explicite pour ses utilisateurs.

```publicodes
montant:
  valeur: 25
  unité: €
```

Il ne transforme ni le nom de l'unité ni la valeur numérique. Par exemple, une
valeur déjà exprimée en `k€/an` ne peut pas être déclarée en `€/mois` sans une
formule explicite qui effectue la conversion.

### Inférence et compatibilité

Publicodes propage les unités à travers les expressions. Deux unités sont
compatibles lorsqu'elles contiennent exactement les mêmes facteurs avec les
mêmes puissances, après annulation.

| Expression | Compatible avec       |
| ---------- | --------------------- |
| `€/mois`   | `€/mois`              |
| `kg.m/s`   | `m.kg/s`              |
| `m/s.s`    | `m/s/s`               |
| `€/mois`   | pas avec `€/an`       |
| `kg`       | pas avec `kilogramme` |

Un nombre sans unité fixe peut être spécialisé par le contexte. En revanche,
deux unités déjà fixées ne sont jamais considérées comme équivalentes par un
alias, une conversion ou une règle de pluralisation.

### Opérations

Le tableau suivant décrit l'unité du résultat pour des expressions ordinaires.
Les lettres `U` et `V` représentent deux unités.

| Opération                                | Condition                    | Unité du résultat  | Sémantique                                                         |
| ---------------------------------------- | ---------------------------- | ------------------ | ------------------------------------------------------------------ |
| `-a U`                                   | aucune                       | `U`                | La négation conserve l'unité.                                      |
| `a U + b U`                              | unités compatibles           | `U`                | Addition de grandeurs comparables.                                 |
| `a U - b U`                              | unités compatibles           | `U`                | Soustraction de grandeurs comparables.                             |
| `a U * b V`                              | aucune                       | `U.V`              | Les puissances des facteurs s'additionnent.                        |
| `a U / b V`                              | aucune                       | `U/V`              | Les puissances des facteurs de `V` sont inversées.                 |
| `a U // b V`                             | aucune                       | `U/V`              | Même traitement des unités que pour `/`.                           |
| `a U /% b V`                             | aucune                       | `U/V`              | Même traitement des unités que pour `/`.                           |
| `a U ** n`                               | `n` sans unité               | unité sans facteur | La puissance numérique ne propage actuellement pas l'unité de `a`. |
| `a U = b U`                              | unités compatibles           | booléen            | Égalité de valeurs portant des unités compatibles.                 |
| `a U < b U`                              | unités compatibles           | booléen            | Comparaison de valeurs portant des unités compatibles.             |
| `minimum`, `maximum`, `somme`, `moyenne` | valeurs d'unités compatibles | unité commune      | Les valeurs sont combinées avec l'unité commune.                   |
| `produit`                                | aucune                       | produit des unités | Les facteurs des valeurs s'additionnent.                           |

Les autres opérateurs de comparaison (`!=`, `<=`, `>`, `>=`) suivent la même règle
que l'égalité et `<`.

L'opérateur de puissance `**` constitue un cas particulier dans l'état actuel
du langage : l'exposant doit être sans unité, et le résultat perd l'unité de la
base. Pour obtenir `m.m`, il faut donc écrire cette unité comme suffixe d'une
valeur ou combiner deux grandeurs ayant `m` comme unité ; il ne faut pas déduire
une puissance d'unité de `m ** 2`.

#### Exemples de multiplication et de division

| Expression           | Valeur | Unité       |
| -------------------- | -----: | ----------- |
| `5 kg * 4 €/kg`      |   `20` | `€`         |
| `120 € / 4 article`  |   `30` | `€/article` |
| `100 m / 20 m`       |    `5` | `ratio`     |
| `100 kW / 2 m / 2 m` |   `25` | `kW/m^2`    |

### Pourcentages

Un pourcentage possède l'unité `%`. Sa valeur numérique reste exprimée en points
de pourcentage : `20%` a la valeur numérique `20` et l'unité `%`.

Les règles générales de compatibilité s'appliquent aux additions, soustractions
et comparaisons de pourcentages :

```publicodes
taux initial: 100%
rabais: 15%
taux final: taux initial - rabais
```

Le résultat de `taux final` vaut `85%`.

La multiplication et la division comportent une normalisation particulière :

| Expression               | Valeur | Unité du résultat |
| ------------------------ | -----: | ----------------- |
| `20% * 50 €`             |   `10` | `€`               |
| `100 € * 200%`           |  `200` | `€`               |
| `50 W / 200%`            |   `25` | `W`               |
| `20 * 5%`                |  `100` | `%`               |
| `20% * 50%`              |   `10` | `%`               |
| `20% / 100%`             |  `0.2` | `ratio`           |
| `10 %/étoile * 5 étoile` |   `50` | `%`               |

Ainsi, un pourcentage est conservé lorsqu'il constitue le seul facteur positif
du résultat. S'il est combiné avec une autre unité positive, il agit comme un
coefficient sur cette unité et n'apparaît plus dans le résultat.

Pour augmenter ou diminuer une grandeur d'un pourcentage, il faut écrire le
coefficient explicitement. Par exemple :

```publicodes
prix initial: 80 €
prix après réduction: prix initial * (100% - 20%)
```

Une addition directe entre une valeur en `%` et une valeur en `€` est invalide.
Les expressions `10 € + 20%` et `2.4%/voiture + 3 €/voiture` ne sont pas
compatibles, car leurs unités diffèrent.

### Mécanismes et unités

Les mécanismes qui combinent plusieurs valeurs suivent les mêmes règles que les
opérateurs correspondants :

- `somme`, `moyenne`, `minimum` et `maximum` exigent des unités compatibles ;
- `produit` compose les unités des facteurs ;
- `plafond` et `plancher` comparent le résultat à une valeur de même unité ;
- `abattement` accepte une valeur de même unité ou un pourcentage, dans ce cas
  appliqué relativement à la valeur abattue ;
- `arrondi` conserve l'unité de la valeur arrondie.

L'unité `décimales` est utilisée pour exprimer la précision du mécanisme
`arrondi` :

```publicodes
montant arrondi:
  valeur: 12.345 €
  arrondi: 2 décimales
```

Elle désigne ici un paramètre du mécanisme, et non une unité physique ordinaire.
