# Mini-Casino Bash

Mini-Casino est un jeu de casino en terminal écrit en Bash.
Il inclut plusieurs mini-jeux et une boutique d’esthétique pour personnaliser l’expérience.

## Jeux inclus
### Devine le nombre :

- Le casino choisit un nombre dans une plage définie (1–100 par défaut).

- Vous avez un nombre limité de tentatives pour deviner le nombre.

- Plus vous trouvez vite, plus vous gagnez de crédits.

### Roulette :

- Pariez sur la couleur, la parité, un intervalle ou un nombre précis.

- Les gains ou pertes de crédits dépendent du résultat de la roulette.

## Crédits

- Chaque joueur commence avec 100 crédits.

- Chaque jeu a une mise fixe (modifiable dans le script).

- Les crédits sont gagnés ou perdus selon vos résultats.

- Si vos crédits tombent à 0, le jeu se termine.

## Boutique d’esthétique

### Personnalisez votre expérience de jeu :

- Couleur du texte : Noir, Rouge, Vert, Jaune, Bleu, Magenta, Cyan, Blanc, Arc-en-ciel.

- Couleur du fond : Noir, Rouge, Vert, Jaune, Bleu, Magenta, Cyan, Blanc.

- Thème complet : texte + fond + séparateurs personnalisables.

Note : la couleur arc-en-ciel du texte utilise lolcat. Le fond ne peut pas être multicolore à cause des limitations de lolcat.

## Installation

- Clonez le dépôt :

git clone https://github.com/votre-utilisateur/mini-casino-bash.git
cd mini-casino-bash


- Rendez les scripts exécutables :

chmod +x casino.sh


- Lancez le casino :

./casino.sh

## Structure des fichiers
Mini-Casino/  
│  
├─ casino.sh           # Script principal avec menu  
|  
├─ Fonction/   
|  ├─ communs.sh        # Fonctions communes (affichage, crédits, etc.)    
│  ├─ devine_nombre.sh  # Mini-jeu "Devine le nombre"  
│  └─ roulette.sh       # Mini-jeu "Roulette"  
└─ README.md           # Documentation  

## Fonctionnalités techniques

- Interface entièrement en terminal.

- Couleurs personnalisables et option arc-en-ciel grâce à lolcat.

- Gestion des tentatives et des crédits avec messages interactifs.

- Possibilité d’abandonner un jeu et de rejouer ou retourner au menu.

## Licence

- Ce projet est sous MIT License – libre à utiliser, modifier et partager.
