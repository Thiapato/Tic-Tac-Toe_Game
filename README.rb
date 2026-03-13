# Morpion en Ruby

## Description

Ce projet est une implémentation du jeu **Morpion (Tic-Tac-Toe)** réalisée en **Ruby** en utilisant la **programmation orientée objet (POO)**.

Le jeu se joue dans le terminal entre **deux joueurs humains**.
Chaque joueur choisit une case du plateau jusqu’à ce que l’un des joueurs gagne ou que la partie se termine par un match nul.

---

## Fonctionnalités

* Demande le **prénom des deux joueurs au début du jeu**
* Plateau de jeu composé de **9 cases (A1 à C3)**
* Les joueurs jouent **chacun leur tour**
* Le programme vérifie :

  * si une case est déjà occupée
  * si un joueur a gagné
  * si la partie est nulle
* Possibilité de **rejouer une nouvelle partie**
* Affichage du plateau dans le terminal avec **couleurs et emojis**

---

## Structure du projet

```text
morpion/
│
├── app.rb
├── Gemfile
├── README.md
│
└── lib/
    ├── application.rb
    ├── game.rb
    ├── player.rb
    ├── board.rb
    ├── board_case.rb
    └── show.rb
```

Chaque classe a un rôle précis :

* **Application** : lance le jeu
* **Game** : gère la partie
* **Player** : représente un joueur
* **Board** : représente le plateau
* **BoardCase** : représente une case
* **Show** : gère l’affichage du plateau

---

## Installation

1. Cloner le projet :

```
git clone <url_du_repo>
cd morpion
```

2. Installer les dépendances :

```
bundle install
```

---

## Lancer le jeu

Dans le terminal :

```
ruby app.rb
```

Le programme va ensuite demander le prénom des deux joueurs et la partie peut commencer.

