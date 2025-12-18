
jeu_devine_nombre() {
    local replay=0
    while true; do
        if (( replay == 0 )); then
            clear
        fi
        replay=1

        afficher_separateur
        arc_en_ciel "              MINI-JEU : DEVINE LE NOMBRE"
        afficher_separateur

        # Rappel des règles pour l'utilisateur.
        arc_en_ciel "Règles :"
        arc_en_ciel "- Le casino choisit un nombre entre $MIN_NOMBRE et $MAX_NOMBRE."
        arc_en_ciel "- Tu as $MAX_TENTATIVES tentatives pour le trouver."
        arc_en_ciel "- Si tu trouves : tu gagnes des crédits."
        arc_en_ciel "- Si tu échoues : tu en perds."
        afficher_separateur

        local mise=10

        if (( credits < mise )); then
            arc_en_ciel "Tu n'as pas assez de crédits pour jouer à ce jeu (mise : $mise)."
            pause_retour_menu
            return
        fi

        credits=$(( credits - mise ))
        sauvegarder_jeu
        arc_en_ciel "Tu mises $mise crédits pour jouer. Bonne chance !"
        afficher_credits
        afficher_separateur

        local secret=$(( RANDOM % (MAX_NOMBRE - MIN_NOMBRE + 1) + MIN_NOMBRE ))
        local tentative=1

        while (( tentative <= MAX_TENTATIVES )); do

            arc_en_ciel
            arc_en_ciel "Tentative $tentative / $MAX_TENTATIVES"

            ###########################################
            #   BOUCLE DE SAISIE STYLE CONSOLE        #
            ###########################################
            while true; do
                arc_en_ciel -n "Entre un nombre entre $MIN_NOMBRE et $MAX_NOMBRE (ou q pour abandonner) : "
                read -r choix

                # Abandon
                if [ "$choix" = "q" ]; then
                    while true; do
                        printf '\r\033[2K'
                        arc_en_ciel -n "Es-tu sûr ? Tu perdras tes crédits misés ($mise)... (O/n) : "
                        read -r confirm
                        case "$confirm" in
                            [oO])
                                printf '\r\033[2K'
                                arc_en_ciel "Tu abandonnes la partie en cours."
                                afficher_separateur
                                fin_de_jeu "Devine le jeu"
                                if [ $? -eq 1 ]; then
                                    replay=0
                                    tentative=1   # clear au début de la nouvelle partie
                                    break 3   # recommence la boucle principale
                                else
                                    return
                                fi
                                ;;  # ← SORT DE TOUT (saisie + tentative + jeu)
                            [nN])
                                printf '\r\033[2K'
                                effacer_lignes 2
                                continue 2 ;;   # Retour à la saisie normale
                            *)
                                printf '\r\033[2K'
                                effacer_lignes 1
                                arc_en_ciel "Veuillez répondre que par O pour oui et N pour non."
                                sleep 2
                                effacer_lignes 1 ;;
                        esac
                    done

                # Entrée numérique valide ?
                elif [[ "$choix" =~ ^[0-9]+$ ]]; then
                    break  # sortie de la boucle de saisie
                fi

                    # Sinon erreur : effacer ligne + message
                    effacer_lignes 1
                    arc_en_ciel "Merci de saisir uniquement des chiffres ou \"q\" pour abandonner"
                    sleep 2
                    effacer_lignes 1
            done
            ###########################################
            #   FIN BOUCLE DE SAISIE CONSOLE          #
            ###########################################

            # Vérifier plage
            if (( choix < MIN_NOMBRE || choix > MAX_NOMBRE )); then
                arc_en_ciel "Le nombre doit être compris entre $MIN_NOMBRE et $MAX_NOMBRE."
                continue
            fi

            # Comparaison
            if (( choix == secret )); then
                arc_en_ciel "Bravo ! Tu as trouvé le nombre secret : $secret"
                local gain=$(( (MAX_TENTATIVES - tentative + 2) * 5 ))
                arc_en_ciel "Tu remportes $gain crédits !"
                credits=$(( credits + gain ))
                sauvegarder_jeu
                tentative=1
                afficher_credits
                afficher_separateur

                fin_de_jeu "Devine le jeu"
                if [ $? -eq 1 ]; then
                    replay=0
                    break
                else
                    return
                fi
            elif (( choix < secret )); then
                arc_en_ciel "C'est plus grand."
            else
                arc_en_ciel "C'est plus petit."
            fi
            (( tentative++ ))
        done
        if (( tentative > MAX_TENTATIVES )); then
            arc_en_ciel
            arc_en_ciel "Dommage, tu as utilisé toutes tes tentatives."
            arc_en_ciel "Le nombre secret était : $secret"
            afficher_credits
            afficher_separateur

            # Menu fin de jeu après échec
            fin_de_jeu "Devine le jeu"
            if [ $? -eq 1 ]; then
                replay=0
                continue
            else
                return
            fi
        fi
    done
}
