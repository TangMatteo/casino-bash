FICHIER_SAVE="$HOME/ScriptBash/Casino/save.cfg"

credits=100   # valeur de départ

charger_ou_nouveau() {
    if [ -f "$FICHIER_SAVE" ]; then
        # shellcheck source=/dev/null
        . "$FICHIER_SAVE"

        : "${credits:=100}"
        : "${COULEUR_TEXTE:=blanc}"
        : "${COULEUR_FOND:=noir}"

        appliquer_couleurs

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
        arc_en_ciel

        arc_en_ciel "Une sauvegarde a été trouvée."
        arc_en_ciel "Sauvegarde actuelle : $credits crédits, texte : $COULEUR_TEXTE et fond : $COULEUR_FOND."
        arc_en_ciel
        arc_en_ciel -n "Reprendre cette partie ? (o/n) : " 
        read -r rep
        rep="${rep,,}"

        if [ "$rep" != "o" ]; then
            arc_en_ciel "Nouvelle partie, crédits remis à 100."
            credits=100
            COULEUR_TEXTE="blanc"
            COULEUR_FOND="noir"
            appliquer_couleurs
            sauvegarder_jeu
        fi
    else
        arc_en_ciel "Aucune sauvegarde trouvée. Nouvelle partie."
        credits=100
        COULEUR_TEXTE="blanc"
        COULEUR_FOND="noir"
        appliquer_couleurs
        sauvegarder_jeu
    fi
    effacer_lignes 6
}

# Nombre maximum d'essais pour le jeu "Devine le nombre".
MAX_TENTATIVES=8

# Plage des nombres à deviner (1 à 100).
MIN_NOMBRE=1
MAX_NOMBRE=100

# Affiche une ligne de séparation pour rendre l'affichage plus lisible.
afficher_separateur() {
    arc_en_ciel "----------------------------------------------------------"
}

effacer_lignes() {
    local n="$1"
    for ((i=0; i<n; i++)); do
        printf '\033[1A\033[2K'
    done
}

# Affiche l'état actuel des crédits du joueur.
afficher_credits() {
    arc_en_ciel "Crédits actuels : $credits"
}

# Attend que l'utilisateur appuie sur Entrée avant de revenir au menu.
pause_retour_menu() {
    arc_en_ciel
    read -rp "$(arc_en_ciel 'Appuie sur Entrée pour revenir au menu...')" _
}

# Vérifie si le joueur a encore des crédits.
# Si les crédits sont à 0 ou moins, le script se termine.
verifier_faillite() {
    if (( credits <= 0 )); then
        afficher_separateur
        arc_en_ciel "Tu n'as plus de crédits... le casino te remercie de ta visite !"
        afficher_separateur
        exit 0
    fi
}

# Vérifie que la mise soit un entier positif et inférieur à mes crédits
lire_mise_valide() {
    local saisie
    while true; do
        arc_en_ciel -n "Veuillez entrer la mise : "
        read -r saisie

        # Vérifier que c'est un entier positif
        if ! [[ "$saisie" =~ ^[0-9]+$ ]]; then
            arc_en_ciel "Mise invalide : merci de saisir uniquement des chiffres."
            continue
        fi

        # Convertir en nombre et vérifier par rapport aux crédits
        if (( saisie <= 0 )); then
            arc_en_ciel "La mise doit être strictement positive."
            continue
        fi

        if (( saisie > credits )); then
            arc_en_ciel "Tu n'as pas assez de crédits pour miser $saisie (crédits actuels : $credits)."
            continue
        fi

        # Si on arrive ici, la mise est valide
        mise="$saisie"
        return 0
    done
}

appliquer_couleurs() {

    if [[ "$COULEUR_TEXTE" == "rainbow" ]]; then
        COULEUR_ACTIVE="rainbow"
        return
    fi

    case "$COULEUR_TEXTE" in
        noir)   TXT="\e[30m" ;;
        rouge)  TXT="\e[31m" ;;
        vert)   TXT="\e[32m" ;;
        jaune)  TXT="\e[33m" ;;
        bleu)   TXT="\e[34m" ;;
        magenta)TXT="\e[35m" ;;
        cyan)   TXT="\e[36m" ;;
        blanc|*)TXT="\e[37m" ;;
    esac

    case "$COULEUR_FOND" in
        noir)   BKG="\e[40m" ;;
        rouge)  BKG="\e[41m" ;;
        vert)   BKG="\e[42m" ;;
        jaune)  BKG="\e[43m" ;;
        bleu)   BKG="\e[44m" ;;
        magenta)BKG="\e[45m" ;;
        cyan)   BKG="\e[46m" ;;
        blanc)  BKG="\e[47m" ;;
        *)      BKG="\e[49m" ;; # fond par défaut
    esac

    COULEUR_ACTIVE="${BKG}${TXT}"
}

arc_en_ciel() {
    local opt_n=""
    local text=""

    # Si le premier argument est -n, on l'interprète comme "sans retour à la ligne"
    if [[ "$1" == "-n" ]]; then
        opt_n="-n"
        text="$2"
    else
        text="$1"
    fi

    if [[ "$COULEUR_ACTIVE" == "rainbow" ]]; then
        if [[ -n "$opt_n" ]]; then
            # sans \n
            printf "%b" "$text" | lolcat
        else
            # avec \n
            printf "%b\n" "$text" | lolcat
        fi
    else
        if [[ -n "$opt_n" ]]; then
            # sans \n
            printf "%b%s%b" "${COULEUR_ACTIVE}" "$text" "$RESET"
        else
            # avec \n
            printf "%b%s%b\n" "${COULEUR_ACTIVE}" "$text" "$RESET"
        fi
    fi
}

fin_de_jeu() {
    local nom_jeu="$1"   # nom du jeu passé en argument

    while true; do
        arc_en_ciel
        arc_en_ciel "Que veux-tu faire ?"
        arc_en_ciel "  1) Rejouer à $nom_jeu"
        arc_en_ciel "  2) Retourner au menu du casino"
        arc_en_ciel -n "Ton choix : "
        read -r choix

        case "$choix" in
            1) return 1 
               clear ;;  # code retour 1 = rejouer
            2) return 0 ;;  # code retour 0 = menu
            *) arc_en_ciel "Choix invalide. Merci de saisir 1 ou 2." ;;
        esac
    done
}

sauvegarder_jeu() {
    cat > "$FICHIER_SAVE" << EOF
credits=$credits
COULEUR_TEXTE="$COULEUR_TEXTE"
COULEUR_FOND="$COULEUR_FOND"
EOF
}
