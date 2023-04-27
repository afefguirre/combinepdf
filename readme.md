# Concaténation de plusieurs fichiers PDF
Il s'agit d'un script, à lancer via `gitbash` pour Windows, permettant de regrouper une série de fichiers PDF dans un fichier PDF.

Le script utilise GhostScript, actuellement en version `10.0.0`. En principe il est inutile de l'installer, car il est embarqué dans le projet, dans le dossier `gs/`, en version 64 bits. Dans le cas contraire, il faudra l'installer en se rendant sur le site `https://ghostscript.com/`.

!> Attention à ne pas ouvrir les fichiers combinés pendant le déroulement du traitement, car ils ne pourraient être modifiés et causeraient des anomalies.


## Installation
Après avoir récupéré le projet via un `git clone`, il faudra idéalement ajouter le dossier qui contient le script dans les variables d'environnements (cf. paragraphe ci-après) :
```sh
cd /c/LeDossierDeVotreChoix/
git clone git@gitlab.com:groupe-jenome/combinepdf.git
```

Le projet contient un dossier `tmp/`, qu'il convient de ne pas supprimer. Il permet de mémoriser, lors du déclenchement du script la liste des fichiers nécessaires au traitement par GhostScript.

### Variable d'environnement
Pour faciliter l'utilisation sans avoir à retaper le chemin complet vers le script, on peut déclarer le dossier qui le contient dans les variables d'environnement.

Aller dans `Panneau de configuration` puis taper `environnement` dans la zone de recherche et cliquer sur `Modifier les variables d'environnement système`. Lorsque la fenêtre s'affiche, cliquer sur le bouton `Variables d'environnement...` et dans le groupe `Variables système` modifier la variable `Path` en double cliquant dessus, puis ajouter le chemin (Dans l'exemple ci-dessus `c:\LeDossierDeVotreChoix\combinepdf\`).

Si la fenêtre de l'invite de commande `Git Bash` est déjà ouverte, il faudra la fermer puis la réouvrir afin qu'elle prenne en compte la modification.


## Utilisation

!> ATTENTION : Les chemins des dossiers et les noms des fichiers à traiter ne doivent pas contenir d'espace. Si c'est le cas, le script va échouer et les fichiers combinés auront des anomalies.

Pour des gros volumes à traiter, il est impératif d'empêcher la mise en veille de l'ordinateur. Ouvrir le `panneau de configuration` et cliquer sur `Options d'alimentation > Modifier les paramètres du mode de gestion de l’alimentation` et choisir :
   - Éteindre l'écran (Sur secteur) : `Jamais`
   - Mettre l'ordinateur en veille (Sur secteur) : `Jamais`

   Dans le lien `Modifier les paramètres d'alimentation avancés` :
   - Choisir `Jamais` dans `Disque dur > Arrêter le disque dur après (sur secteur)`.

Il est également possible d'utiliser des utilitaires comme `Microsoft PowerToys Awake` en mode `Keep awake indefinitely` et `Keep screen on`.


### Paramètres
Pour connaître le liste des paramètres, il suffit de lancer le script directement, sans paramètre. Ex. :
```sh
./combinePdf.sh
```

Mais voici un exemple avec passage de paramètres :
```sh
combinePdf.sh /C/Users/y.anquetil/Downloads/ /C/PDF_combines/ 300 EQB007
```

!> Attention : Remarquez que les chemins doivent être au format Linux `/c/...` au lieu du format Windows `C:\...`.

Ici on demande au script de récupérer tous les PDF contenus dans le dossier `Downloads/` de l'utilisateur, et de réaliser les fusions dans le dossier `PDF_combines/` du disque `C`. On précise aussi que l'on souhaite un maximum de `300` fichiers combinés par fichier de fusion. Dans cet exemple, les noms des fichiers combinés commenceront par `EQB007` (Ex. : `EQB007-0.pdf`, `EQB007-1.pdf`, etc.)


## Estimations de durée
À titre d'information, pour 2 000 fichiers sources contenant chacun 1 page, et étant regroupés dans 2 fichiers de 1 000 pages chacun, la durée du traitement sera d'environ 4 minutes.

On peut alors déterminer l'abaque suivant (pour des fichiers combinés contenant 1 000 pages chacun) :
```
---------------------------------------------------------------
-- Pages sources | Durée                                     --
---------------------------------------------------------------
-- 1 000         | 240 secondes (soit 4 min.)                --
---------------------------------------------------------------
-- 50 000        | 12 000 secondes (soit 200 min. soit 3h30) --
---------------------------------------------------------------
-- 100 000       | 24 000 secondes (soit 400 min. soit 7h00) --
---------------------------------------------------------------

```

?> Mesures effectuées sur un PC avec un processeur 64 bits Intel Core i7 double cœur (9850H CPU @ 2.60 Ghz) et 16 Go de ram, sur Windows 11.



