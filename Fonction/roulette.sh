
# ----- Fonction utilitaire : vérifier si un type est déjà utilisé -----

type_deja_utilise() {
    local type_recherche="$1"
    shift
    local bets=("$@")

    local bet t
    for bet in "${bets[@]}"; do
        IFS=":" read -r t _ _ <<< "$bet"
        if [ "$t" = "$type_recherche" ]; then
            return 0    # trouvé
        fi
    done
    return 1            # pas trouvé
}

# ----- Fonction utilitaire : tirage de la roulette -----

tirage_roulette() {
    local numero couleur

    numero=$(( RANDOM % 37 ))   # 0 à 36

    if [ "$numero" -eq 0 ]; then
        couleur="VERT"
    else
        # Version simplifiée : pairs = ROUGE, impairs = NOIR
        # (tu pourras remplacer par la vraie table de roulette)
        if (( numero % 2 == 0 )); then
            couleur="ROUGE"
        else
            couleur="NOIR"
        fi
    fi

    echo "$numero:$couleur"
}

# ----- Mini-jeu : La roulette ---------------------------------

jeu_roulette() {
    clear
    afficher_separateur
    arc_en_ciel "              MINI-JEU : LA ROULETTE"
    afficher_separateur

    local -a bets=()   # chaque élément : type:valeur:mise

    # ---- Saisie de plusieurs mises ----
    while true; do
        arc_en_ciel ""
        arc_en_ciel "Tu peux placer plusieurs mises, mais une seule par type."
        arc_en_ciel "Types disponibles :"
        arc_en_ciel "  C = Couleur (Rouge/Noir)"
        arc_en_ciel "  P = Parité (Pair/Impair)"
        arc_en_ciel "  I = Intervalle (A=1-9, B=10-18, C=19-27, D=28-36)"
        arc_en_ciel "  N = Nombre précis (0-36)"
        arc_en_ciel "  Q = Terminer les mises"
        arc_en_ciel -n "Choisir le type (C/P/I/N/Q) : "

        local type valeur mise
        read -r type
        type="${type^^}"   # majuscules

        if [ "$type" = "Q" ]; then
            if [ "${#bets[@]}" -eq 0 ]; then
                arc_en_ciel "Aucune mise placée, retour au menu."
                pause_retour_menu
                return
            fi
            break
        fi

        # Vérifier doublon de type
        if type_deja_utilise "$type" "${bets[@]}"; then
            effacer_lignes 6
            arc_en_ciel "Tu as déjà misé sur ce type, choisis-en un autre."
            sleep 2
            continue
        fi

        case "$type" in
            C)
                while true; do
                    arc_en_ciel -n "Choisir la couleur rouge ou noire (R/N) : "
                    read -r valeur
                    valeur="${valeur^^}"
                    if [ "$valeur" = "R" ] || [ "$valeur" = "N" ]; then
                        break
                    else
                        arc_en_ciel "Merci de saisir R ou N uniquement."
                    fi
                done
                lire_mise_valide
            ;;

            P)
                while true; do
                    arc_en_ciel -n "Choisir pair ou impair (P/I) : "
                    read -r valeur
                    valeur="${valeur^^}"
                    if [ "$valeur" = "P" ] || [ "$valeur" = "I" ]; then
                        break
                    else
                        arc_en_ciel "Merci de saisir P ou I uniquement."
                    fi
                done
                lire_mise_valide
            ;;

            I)
                while true; do
                    arc_en_ciel -n "Choisir un intervalle (A=1-9, B=10-18, C=19-27, D=28-36) : "
                    read -r valeur
                    valeur="${valeur^^}"
                    case "$valeur" in
                        A|B|C|D)
                            break
                        ;;
                        *)
                            arc_en_ciel "Merci de saisir A, B, C ou D uniquement."
                        ;;
                    esac
                done
                lire_mise_valide
            ;;

            N)
                while true; do
                    arc_en_ciel -n "Choisir un nombre entre 0 et 36 : "
                    read -r valeur
                    if [[ "$valeur" =~ ^[0-9]+$ ]] && (( valeur >= 0 && valeur <= 36 )); then
                        break
                    else
                        arc_en_ciel "Merci de saisir un nombre entre 0 et 36."
                    fi
                done
                lire_mise_valide
            ;;

            *)
                arc_en_ciel "Merci de saisir C, P, I, N ou Q."
                continue
            ;;
        esac

        # Ajouter la mise au tableau
        bets+=("$type:$valeur:$mise")

        arc_en_ciel "Mise ajoutée : type=$type, valeur=$valeur, mise=$mise"
    done

    # ---- Récapitulatif des mises ----
    arc_en_ciel ""
    arc_en_ciel "Récapitulatif de tes mises :"
    local bet t v m
    for bet in "${bets[@]}"; do
        IFS=":" read -r t v m <<< "$bet"
        arc_en_ciel " - type=$t, valeur=$v, mise=$m"
    done

    # ---- Tirage de la roulette ----
    arc_en_ciel ""
    arc_en_ciel "La roulette tourne..."
    sleep 1

    local resultat numero_tire couleur_tiree
    resultat="$(tirage_roulette)"
    IFS=":" read -r numero_tire couleur_tiree <<< "$resultat"

    arc_en_ciel "La roulette s'arrête sur le $numero_tire ($couleur_tiree)."

    # ---- Calcul des gains/pertes (à compléter selon tes règles) ----
    # Ici tu peux parcourir bets[@] et ajuster les points du joueur
    # selon type / valeur / mise / numero_tire / couleur_tiree.

    pause_retour_menu
    return
}
