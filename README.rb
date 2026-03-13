# Morpion en Ruby

## Présentation

Ce projet est une version du jeu Morpion développée en Ruby en utilisant la programmation orientée objet.

Le jeu se joue directement dans le terminal entre deux joueurs humains.
Au lancement du programme, le jeu demande le prénom des deux joueurs puis la partie commence.

Les joueurs jouent chacun leur tour en choisissant une case du plateau.

Une partie se termine lorsqu’un joueur aligne trois symboles ou lorsque toutes les cases sont remplies.

Le programme annonce alors le gagnant ou indique qu’il y a match nul.
Les joueurs peuvent ensuite choisir de lancer une nouvelle partie.

## Fonctionnement du jeu

Le plateau est composé de 9 cases.

Les cases sont identifiées par une lettre et un chiffre :

A1  A2  A3
B1  B2  B3
C1  C2  C3

Chaque joueur choisit une case libre à son tour.

Le programme vérifie automatiquement :

si la case choisie est libre
si un joueur a réussi à aligner trois symboles
si toutes les cases sont remplies

Le plateau est affiché dans le terminal avec des couleurs et des emojis.

## Organisation du projet

Le projet est organisé de la manière suivante.

morpion

app.rb
Gemfile
README.md

lib
application.rb
game.rb
player.rb
board.rb
board_case.rb
show.rb

Chaque fichier correspond à une classe.

Application lance le programme et permet de rejouer.
Game gère le déroulement de la partie.
Player représente un joueur.
Board représente le plateau de jeu.
BoardCase représente une case du plateau.
Show s’occupe de l’affichage dans le terminal.

## Installation

Cloner le projet.

git clone url_du_repo

Entrer dans le dossier du projet.

cd morpion

Installer les dépendances.

bundle install

## Lancer le jeu

Dans le terminal, lancer la commande suivante.

ruby app.rb

Le programme demandera ensuite le prénom des joueurs et la partie commencera.


