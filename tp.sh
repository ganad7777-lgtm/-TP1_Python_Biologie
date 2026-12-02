#!/bin/bash
affiche_m() {
    echo "Gestion des échantillons biologiques."
    echo "Bienvenue dans notre laboratoire."
}
affiche_m
read -p "Nom du projet : " projet
read -p "Nom du chercheur : " chercheur
read -p "Nombre d'echantillons : " nombre
echo "Projet : $projet"
echo "Chercheur : $chercheur"

if [ "$nombre" -gt 0 ]; then
    echo "Nombre valide"
else
    echo "Erreur : nombre invalide"
fi
    for i in $(seq 1 $nombre)
    do
        echo "Echantillon $i enregistré"
    done
temperature=0
while [ "$temperature" -lt 2 ] || [ "$temperature" -gt 8 ]
do
    read -p "Saisir une température entre 2 et 8 °C : " temperature

    if [ "$temperature" -lt 2 ] || [ "$temperature" -gt 8 ]; then
        echo "Erreur : température invalide"
    fi
done
affiche_fin() {
    echo "Fin du traitement."
}
affiche_fin

