#!/bin/bash

# Récupération des paramètres :
cheminDesPdf=$1
cheminDesPdfCombines=$2

# Si le troisième paramètre est vide, on choisi une valeur par défaut :
if [ "$3" != "" ]; then
    nbFichiersCombines=$3
else
    nbFichiersCombines=400
fi

# Si le quatrième paramètre est vide, on choisi une valeur par défaut :
if [ "$4" != "" ]; then
    complementNomFichiersCombines=$4
else
    complementNomFichiersCombines="combine"
fi

# Si les paramètres nécessaires sont manquants, on affiche une petite aide :
if [[ "$cheminDesPdf" == "" || "$cheminDesPdfCombines" == "" ]]; then
	echo "---------------------------"
	echo "-- Utilisation du bash : --"
	echo "---------------------------"
	printf "\n"
	printf "Liste des paramètres :\n\n"
	printf "  - Le premier paramètre indique le chemin du dossier où se trouve les fichiers PDF que l'on désire combiner. Ex. :\n"
	printf "    /C/Users/y.anquetil/Downloads/\n\n"

	printf "  - Le deuxième paramètre correspond au chemin du dossier qui contiendra les fichiers une fois combinés. Ex. :\n"
	printf "    /C/PDF_combines/\n\n"

	printf "  - [Facultatif] Le troisième paramètre correspond au nombre de fichiers que l'on souhaite prendre en charge (par défaut 400). Ex. :\n"
	printf "    3000\n\n"

	printf "  - [Facultatif] Le quatrième paramètre contient une chaîne de caractères avec laquelle on nommera les fichiers combinés (par défaut 'combine'). Ex. :\n"
	printf "    EQB007 (Ici les fichiers seront nommés : 'EQB007-0', 'EQB007-1', etc.)\n\n"

	printf "Exemples d'utilisation :\n"
	printf "  - combinePdf.sh /C/Users/y.anquetil/Downloads/ /C/PDF_combines/\n"
	printf "  - combinePdf.sh /C/Users/y.anquetil/Downloads/ /C/PDF_combines/ 2000\n"
	printf "  - combinePdf.sh \"/C/Users/y.anquetil/Downloads/\" \"/C/PDF_combines/\" 3000 \"EQB007\"\n"
	printf "  - combinePdf.sh \"/C/Users/y.anquetil/Downloads/\" \"/C/PDF_combines/\" 3000 \"Mon fichier combiné\"\n"
	printf "\n\n"

	exit
fi



# Détection automatique du chemin du script ici présent :
cheminscript=$(dirname $(readlink -f $0))/
printf "Chemin du script : '${cheminscript}'.\n\n"



# Affichage de la date et de l'heure de démarrage :
dateHeureDebutTraitement=$(date '+%d/%m/%Y à %H:%M:%S')
printf "Démarrage du traitement : $dateHeureDebutTraitement.\n"


# Suppression des anciennes listes :
rm -rf "${cheminscript}tmp/"*.lst


# Initialisation des compteurs :
indexEnCours=0
numeroFichier=0

# On parcours la liste des fichiers PDF afin de constituer les fichiers qui seront utilisés plus bas par GhostScript :
while IFS= read -r pdf; do
    # Récupération du lecteur (format Linux) :
    lecteur="${pdf:0:3}"

    # Récupération de la lettre (format Windows) :
    lettre="${lecteur:1:1}:/"

    # Enregistrement du morceau de liste dans un fichier dédié (entre guillemets pour gérer les espaces) :
    echo -n " \"${pdf/$lecteur/$lettre}\"" >> "${cheminscript}tmp/${numeroFichier}.lst"

    # Incrémentation :
    ((indexEnCours=indexEnCours+1))

    # On réinitialise l'index et on incrémente le compteur utilisé pour nommer les fichiers de listes :
    if ((indexEnCours>=nbFichiersCombines)); then
        indexEnCours=0
        ((numeroFichier=numeroFichier+1))
    fi
done < <(find "${cheminDesPdf}" -name "*.pdf" | sort)




# Raz des variables :
indexEnCours=0

# Récupération du lecteur (format Linux) :
lecteur="${cheminDesPdfCombines:0:3}"

# Récupération de la lettre (format Windows) :
lettre="${lecteur:1:1}:/"

# Déclenchement de la fusion des fichiers PDF :
for liste in "${cheminscript}tmp/"*.lst; do
    # Construction du chemin de sortie :
    fichierSortie="${cheminDesPdfCombines/$lecteur/$lettre}${complementNomFichiersCombines}-${indexEnCours}.pdf"

    # Éxecution des fusions de fichiers :
    "${cheminscript}gs/gswin64c.exe" -dNOPAUSE -dBATCH -sDEVICE=pdfwrite "-sOUTPUTFILE=${fichierSortie}" "@${liste}"

    ## Incrémentation du compteur :
    ((indexEnCours=indexEnCours+1))
done;

# Suppression des fichiers "*.lst" :
rm -rf "${cheminscript}tmp/"*.lst



# Affichage de la date et de l'heure de fin :
printf "\n\n"
echo "----------------------------------------------------"
printf "Début du traitement : Le $dateHeureDebutTraitement.\n"
printf "Fin du traitement : Le $(date '+%d/%m/%Y à %H:%M:%S').\n"
