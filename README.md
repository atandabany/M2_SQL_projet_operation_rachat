# Projet SQL Opération rachat — Groupe BAS (Belle Assiette)

### Avant d'installer

Vérifie d'abord ce qui est déjà installé sur ton ordinateur pour ne pas installer deux fois la même chose.

**Ouvre un terminal :**
- **Windows** : clique sur la **barre de recherche** dans la barre des tâches en bas de l'écran, écris **PowerShell**, puis clique sur **Windows PowerShell**.
- **macOS** : clique sur la loupe en haut à droite de l'écran, écris **Terminal**, puis clique sur **Terminal**.
- **Linux** : ouvre le menu des applications, écris **Terminal** dans la barre de recherche, puis clique sur **Terminal**.

**Tape ces commandes une par une** puis appuie sur `Entrée`.

```bash
docker --version
```
```bash
git --version
```
```bash
code --version
```

| Si tu vois… | Ça veut dire… |
|---|---|
| `Docker version 29.1.0, build ...` | ✅ Docker est installé |
| `git version 2.47.1` | ✅ Git est installé |
| `1.106.0` (suivi de deux autres lignes) | ✅ VS Code est installé |
| `n'est pas reconnu en tant que nom d'applet de commande` (Windows) ou `command not found` (Mac/Linux) | ❌ pas installé |

Les numéros de version peuvent être différents, ce n'est pas grave.

Pour **DBeaver**, cherche simplement « DBeaver » dans le menu Démarrer (Windows), le Launchpad (Mac) ou tes applications (Linux).

## Étape 1 - Installer les 4 logiciels

| Logiciel | À quoi il sert | Windows | macOS | Linux |
|---|---|---|---|---|
| **Docker** | Fait tourner la base de données sur ton ordi sans installations spécifiques. | [Docker Desktop](https://docs.docker.com/desktop/setup/install/windows-install/) | [Docker Desktop](https://docs.docker.com/desktop/setup/install/mac-install/) | [Docker Engine](https://docs.docker.com/engine/install/) |
| **Git** | Récupère les fichiers du projet et permet de partager le travail avec le groupe. | [Git pour Windows](https://git-scm.com/downloads/win) | [Git pour macOS](https://git-scm.com/downloads/mac) | [Git pour Linux](https://git-scm.com/downloads/linux) |
| **VS Code** | Éditeur de texte où on ouvre le projet et où on tape les commandes. | [VS Code](https://code.visualstudio.com/download) | [VS Code](https://code.visualstudio.com/download) | [VS Code](https://code.visualstudio.com/download) |
| **DBeaver** | Logiciel qui permet d'écrire et d'exécuter les requêtes SQL. | [DBeaver Community](https://dbeaver.io/download/) | [DBeaver Community](https://dbeaver.io/download/) | [DBeaver Community](https://dbeaver.io/download/) |


### ✅ Ça marche si…

Ouvre un terminal et tape ces commandes une par une. Chacune doit afficher un numéro de version, pas une erreur.

**Comment ouvrir le terminal :**
- **Windows** : ouvre l'Explorateur de fichiers, va sur ton **Bureau** et fais un **clic droit dans le vide** -> **Open Git Bash here** (sous Windows 11 : clic droit -> **Afficher d'autres options** -> **Open Git Bash here**). Une fenêtre noire s'ouvre : c'est Git Bash.
- **macOS** : clique sur la **loupe** en haut à droite de l'écran, écris **Terminal**, puis clique sur **Terminal**.
- **Linux** : ouvre le menu des applications, écris **Terminal** dans la barre de recherche, puis clique sur **Terminal**.

```bash
docker --version
```
```bash
docker compose version
```
```bash
git --version
```
**Exemple de réponses** (tes numéros peuvent être différents) :

```
$ docker --version
Docker version 29.1.0, build 1234abc

$ docker compose version
Docker Compose version v2.40.0

$ git --version
git version 2.47.1.windows.1
```

Si `docker` répond `Cannot connect to the Docker daemon` ou une erreur, vérifie que **Docker Desktop est bien ouvert**.

---

## Étape 2 - Récupérer le projet

1. Va sur ton **Bureau** (ou le dossier où tu veux ranger le projet) et ouvre un terminal à cet endroit :
   - **Windows** : **clic droit dans le vide** -> **Open Git Bash here** ;
   - **macOS / Linux** : ouvre le Terminal, puis tape `cd ~/Desktop` (ou `cd ~/Bureau` si ton ordi est en français).
2. Copie cette commande, colle-la dans le terminal avec un **clic droit**, ou **clic molette** puis appuie sur `Entrée` :

```bash
git clone https://github.com/atandabany/M2_SQL_projet_operation_rachat.git
```

3. Ouvre **VS Code** -> menu **File** -> **Open Folder…** -> choisis le dossier **`M2_SQL_projet_operation_rachat`** (qui vient d'apparaître sur ton Bureau) -> **Ouvrir**.
4. Si VS Code demande « Do you trust the authors of the files in this folder? », clique sur **Yes, I trust the authors**.


### ✅ Ça marche si…

Dans le terminal, la commande se termine par une ligne du type `Resolving deltas: 100% ... done.`

Et dans VS Code à gauche, tu vois les fichiers du projet :

```
M2_SQL_PROJET_OPERATION_RACHAT
├── init
├── outils
├── scripts
├── .gitattributes
├── .gitignore
├── docker-compose.yml
├── enonce_projet_rachat.pdf
├── livraison_2024-07_BAS.sql
├── notice_BAS.pdf
└── README.md
```

---

## Étape 3 - Démarrer la base de données

1. Dans VS Code, ouvre un terminal : dans les onglet en haut clique sur **Terminal** -> **New Terminal**. Il s'ouvre en bas de la fenêtre, déjà placé dans le dossier du projet.
2. Tape :

```bash
docker compose up -d
```

Laisse le chargement se terminer : **la première fois, ça prend une ou deux minutes** (Docker télécharge PostgreSQL puis charge les données). Les fois suivantes, c'est quasi instantané.

### ✅ Ça marche si…


```bash
docker compose ps
```

Tu dois voir quelque chose d'équivalent :

```
NAME           IMAGE         COMMAND                  SERVICE   CREATED       STATUS       PORTS
bas_postgres   postgres:15   "docker-entrypoint.s…"   db        6 hours ago   Up 6 hours (healthy)   0.0.0.0:5432->5432/tcp, [::]:5432->5432/tcp
```

Puis tape la commande : 
```bash
docker compose logs db
```

Tout en bas, tu dois voir **`PostgreSQL init process complete`** suivi de **`database system is ready to accept connections`** et **aucune ligne avec `ERROR`**.

Enfin, tape la commande :
```bash
docker compose logs maj
```

La dernière ligne doit commencer par **`>>> OK`** ou **`>>> Aucun script`**. C'est la preuve que les scripts du projet ont bien été lancés dans ta base.

---

## Étape 4 - Se connecter avec DBeaver

1. Ouvre **DBeaver**.
2. Clique sur l'icône **prise électrique avec un +** en haut à gauche (« Nouvelle connexion »).
3. Choisis **PostgreSQL** (l'éléphant bleu) → **Suivant**.
4. Remplis exactement ces champs :

| Champ | Valeur |
|---|---|
| Host | `localhost` |
| Port | `5432` |
| Database | `rachat` |
| Username | `bas` |
| Password | `bas` |

5. Coche **Save password** (enregistrer le mot de passe).
6. Clique sur **Test Connection…** en bas à gauche. La première fois, DBeaver propose de **télécharger le pilote** : accepte.

### ✅ Ça marche si…

DBeaver affiche **« Connected »**. Clique sur **OK** puis **Terminer**.

### Dernière vérification : les données sont là

1. Dans la colonne de gauche, **clique sur ta connexion** (`rachat`) pour la sélectionner.
2. Dans la barre des menus, clique sur **SQL Editor** → **New SQL script**. Un onglet vide s'ouvre.
3. Copie cette requête dedans :

```sql
SELECT * FROM brut.produits;
```

4. Exécute-la : clique sur le **petit triangle ▶ orange** dans la barre d'outils verticale à gauche de l'éditeur (en passant la souris dessus, il affiche « Execute SQL query »).

### ✅ Ça marche si…

En bas de l'écran, un tableau s'affiche avec les colonnes `ref_produit`, `libelle`, `rayon`, `prix_vente`…). Si c'est le cas, **tout est prêt**.


---

## Au quotidien

Toutes ces commandes se tapent dans le terminal de VS Code dans le dossier du projet.

| Je veux… | Commande |
|---|---|
| Démarrer la base (par exemple après avoir redémarré l'ordi) | `docker compose up -d` |
| Vérifier qu'elle tourne | `docker compose ps` |
| L'arrêter (les données sont conservées) | `docker compose stop` |
| **Mettre à jour ma base** après un message d'Adrien (voir ci-dessous) | `git pull` puis `docker compose up -d` |
| **Tout remettre à zéro** (efface tout ce qu'on a créé et recharge les données d'origine) | `docker compose down -v` puis `docker compose up -d` |
| Récupérer les derniers fichiers du groupe | `git pull` |


---

## Mettre à jour ma base

Quand une personne annonce une mise à jour (nouvelles tables `silver`, `gold`…), tape ces deux commandes dans le terminal de VS Code, l'une après l'autre :

```bash
git pull
```
```bash
docker compose up -d
```

La première récupère les nouveaux fichiers, la seconde les exécute dans ta base. **Tes requêtes et les tables que tu as créées toi-même ne sont pas effacées.**

### ✅ Ça marche si…

Tape la commande :
```bash
docker compose logs maj
```

La dernière ligne doit être **`>>> OK : ... script(s) exécuté(s) sans erreur.`** 

Ensuite, dans DBeaver : **clic droit sur ta connexion** `rachat` -> **Refresh** (Actualiser). Les nouvelles tables apparaissent dans la liste.

---

## Où est enregistré mon travail ?

Tes requêtes écrites dans DBeaver sont des **scripts enregistrés sur ton ordinateur**, pas dans la base. Elles ne sont **jamais effacées**, ni par une mise à jour, ni par une remise à zéro.

- **Enregistrer** : menu **File** -> **Save**.
- **Retrouver un script** : dans la colonne de gauche, onglet **Projects** -> dossier **Scripts**, puis double-clic sur le script.
- **Envoyer une requête** : sélectionne le texte du script avec la souris, clic droit -> **Copy**, puis colle-le dans la conversation du groupe.

---
