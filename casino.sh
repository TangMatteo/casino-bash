#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/Fonction/commun.sh"
source "${SCRIPT_DIR}/Fonction/devine_nombre.sh"
source "${SCRIPT_DIR}/Fonction/roulette.sh"
source "${SCRIPT_DIR}/Fonction/boutique.sh"

trap 'printf "\033[0m"; clear; exit' INT

charger_ou_nouveau

# ----- Menu principal du casino -------------------------------

afficher_menu() {
    clear
    afficher_separateur
    arc_en_ciel "$(cat << 'EOF'

                               /$$
                              |__/
  /$$$$$$$  /$$$$$$   /$$$$$$$ /$$ /$$$$$$$   /$$$$$$
 /$$_____/ |____  $$ /$$_____/| $$| $$__  $$ /$$__  $$
| $$        /$$$$$$$|  $$$$$$ | $$| $$  \ $$| $$  \ $$
| $$       /$$__  $$ \____  $$| $$| $$  | $$| $$  | $$
|  $$$$$$$|  $$$$$$$ /$$$$$$$/| $$| $$  | $$|  $$$$$$/
 \_______/ \_______/|_______/ |__/|__/  |__/ \______/
EOF
)"
    arc_en_ciel
    arc_en_ciel
    afficher_separateur
    afficher_credits
    arc_en_ciel
    arc_en_ciel "Que veux-tu faire ?"
    arc_en_ciel "  1) Jouer à 'Devine le nombre'"
    arc_en_ciel "  2) Jouer à 'La roulette'"
    arc_en_ciel "  3) Accéder à la 'Boutique'"
    arc_en_ciel "  4) Quitter le casino"
    arc_en_ciel
}

# Boucle principale : tant que le joueur ne choisit pas de quitter
# et qu'il lui reste des crédits, on affiche le menu et on lit son choix.
while true; do
    verifier_faillite
    afficher_menu

    arc_en_ciel -n "Ton choix :"
    read -r choix_menu
    arc_en_ciel

    case "$choix_menu" in
        1)
            jeu_devine_nombre
            ;;
        2)
            jeu_roulette
            ;;
        3)
            boutique
            ;;
        4)
            arc_en_ciel "Merci d'avoir joué au mini-casino. À bientôt !"
            printf '\033[0m\033[2J\033[H'
            exit 0
            ;;
        *)
            arc_en_ciel "Choix invalide. Merci de saisir 1, 2 ou 3."
            pause_retour_menu
            ;;
    esac
done
