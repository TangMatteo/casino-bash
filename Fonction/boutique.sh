#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "${SCRIPT_DIR}/commun.sh"

# ----- Boutique -----------------------------------------------

boutique() {
    clear
    afficher_separateur
    arc_en_ciel "               BOUTIQUE : ESTHETIQUE"
    afficher_separateur

    # Couleur du texte
    arc_en_ciel "Voici les différentes couleurs pour le texte."
    arc_en_ciel "   1) Noir
   2) Rouge
   3) Vert
   4) Jaune
   5) Bleu
   6) Magenta
   7) Cyan
   8) Blanc
   9) Arc-en-Ciel"
    arc_en_ciel
    arc_en_ciel -n "Ton choix: "
    read -r choix_txt
    case "$choix_txt" in
        1) COULEUR_TEXTE="noir" ;;
        2) COULEUR_TEXTE="rouge" ;;
        3) COULEUR_TEXTE="vert" ;;
        4) COULEUR_TEXTE="jaune" ;;
        5) COULEUR_TEXTE="bleu" ;;
        6) COULEUR_TEXTE="magenta" ;;
        7) COULEUR_TEXTE="cyan" ;;
        8) COULEUR_TEXTE="blanc" ;;
        9) COULEUR_TEXTE="rainbow" ;;
        *) arc_en_ciel "Choix invalide"; return 1 ;;
    esac

    clear
    afficher_separateur
    arc_en_ciel "               BOUTIQUE : ESTHETIQUE"
    afficher_separateur

    # Couleur du fond
    arc_en_ciel "Voici les différentes couleurs pour le fond."
    arc_en_ciel "   1) Noir
   2) Rouge
   3) Vert
   4) Jaune
   5) Bleu
   6) Magenta
   7) Cyan
   8) Blanc"
    arc_en_ciel
    arc_en_ciel -n "Ton choix: "
    read -r choix_backg
    case "$choix_backg" in
        1) COULEUR_FOND="noir" ;;
        2) COULEUR_FOND="rouge" ;;
        3) COULEUR_FOND="vert" ;;
        4) COULEUR_FOND="jaune" ;;
        5) COULEUR_FOND="bleu" ;;
        6) COULEUR_FOND="magenta" ;;
        7) COULEUR_FOND="cyan" ;;
        8) COULEUR_FOND="blanc" ;;
        *) arc_en_ciel "Choix invalide"; return 1 ;;
    esac

    appliquer_couleurs      # reconstruit COULEUR_ACTIVE/FOND_ACTIF
    sauvegarder_jeu         # enregistre credits + couleurs
    arc_en_ciel "Couleurs mises à jour !"
}
