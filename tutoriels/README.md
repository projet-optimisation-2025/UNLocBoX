# Tutoriels UNLocBoX pour l'Optimisation Convexe

Ce dépôt contient deux tutoriels (au format Notebook MATLAB + PDF explicatif) illustrant l'utilisation de la **boîte à outils UNLocBoX**, une librairie MATLAB conçue pour résoudre des problèmes d'optimisation convexe par des méthodes de fractionnement proximal (proximal splitting).

L'objectif de l'UNLocBoX est de résoudre des problèmes de la forme :
$$
\min_{x \in \mathbb{R}^N} \sum_{n=1}^{K} f_n(x)
$$

---

## 1. Installation et Configuration Requise

### Logiciels Requis

* **MATLAB** : L'environnement d'exécution principal.
* **UNLocBoX** : La boîte à outils de base (https://lts2.epfl.ch/unlocbox/).
* **(Optionnel)** : LTFAT, GSPBox pour des cas d'usage spécifiques.
* **(Optionnel)** : NVIDIA CUDA pour l'accélération GPU de certains opérateurs (e.g., Variation Totale).

### Étapes d'Installation

1.  **Télécharger UNLocBoX** : Obtenez l'archive de la boîte à outils.
2.  **Extraire** : Décompressez l'archive dans un répertoire de travail MATLAB.
3.  **Initialiser** : Ouvrez MATLAB, naviguez jusqu'au dossier racine de l'UNLocBoX et exécutez la fonction d'initialisation :
    ```matlab
    >> init_unlocbox()
    ```

### Points Techniques pour la Configuration

* **Gestion des Dépendances** : L'UNLocBoX gère automatiquement les chemins d'accès (`path`) pour ses propres fonctions via `init_unlocbox`.
* **Accélération GPU** : Pour tirer parti de la vitesse de calcul (e.g., pour `prox_tv`), vous pouvez activer le support GPU en modifiant la variable globale appropriée dans le fichier `init_unlocbox.m`.

---

## 2. Tutoriel 1 : Proximalité vs Gradient (Le Problème LASSO)

Ce tutoriel introduit le concept central des méthodes de fractionnement proximal en résolvant le problème de régularisation **LASSO** :
$$
\min_x \underbrace{||Ax-y||_2^2}_{f_1(x) \text{ (Lisse)}} + \underbrace{\lambda||x||_1}_{f_2(x) \text{ (Non Lisse)}}
$$

### Fonctions Requises

| Fonction ($f_n$) | Nature | Opérateur Fourni | Opérateur UNLocBoX |
| :--- | :--- | :--- | :--- |
| **$f_1$ (Fidélité $l_2$)** | **Lisse** | Gradient (`.grad`) | Fonction définie par l'utilisateur |
| **$f_2$ (Régularisation $l_1$)** | **Non Lisse** | Proximal (`.prox`) | `prox_l1` (Seuillage doux) |

### Points Techniques Clés

* **Calcul de la Constante de Lipschitz** : Pour la fonction lisse $f_1$, vous devez fournir la constante de Lipschitz `.beta` (i.e., $\beta = ||\nabla f_1||$) pour garantir la convergence du solveur.
* **Sélection du Solver** : Pour ce cas (1 Lisse + 1 Non Lisse), le solveur idéal est `forward_backward` (ou FISTA). L'utilisation de `solvep(x0, {f1, f2}, param)` permet à la boîte à outils de choisir cet algorithme automatiquement.

---

## 3. Tutoriel 2 : Restauration d'Images (Variation Totale)

Ce tutoriel explore l'utilisation d'opérateurs proximaux plus complexes (Variation Totale) et la gestion des contraintes.

### Les Deux Formulations Abordées

1.  **Problème I (Contrainte)** : $\min_x ||x||_{TV} \quad \text{s.a.} \quad ||Ax-y||_2 \le \epsilon$.
    * **$f_n$ sont non lisses** : `prox_tv` et `proj_b2` (projection sur la boule $l_2$).
    * **Solver** : Nécessite **`douglas_rachford`**.

2.  **Problème II (Régularisation)** : $\min_x ||Ax-y||_2^2 + \lambda||x||_{TV}$.
    * **$f_n$ est Lisse et Non Lisse** : $f_3$ (Lisse - `.grad`) et $f_1$ (Non Lisse - `prox_tv`).
    * **Solver** : Utilise **`forward_backward`** ou `solvep`.

### Points Techniques Clés

* **Contraintes vs Pénalisation** : La contrainte dans le Problème I est implémentée via un opérateur proximal de type **projection** (`proj_b2`), généralisation du proximal d'une fonction indicatrice.
* **Gestion des Paramètres de Convergence** :
    * Dans `forward_backward` (Problème II), le pas de temps est **automatique** car il dépend de `.beta`.
    * Dans `douglas_rachford` (Problème I), vous devez souvent régler manuellement le pas de temps **`param.gamma`**.
* **Plugins pour le Débogage** : L'utilisation de `param.do_sol = @(x) ma_fonction(x)` permet d'insérer des fonctions de visualisation (e.g., `plot_objective` ou affichage de l'image partielle) à chaque itération, facilitant le débogage et l'analyse de la convergence.

---

## 4. Documentation et Support

Pour plus de détails sur les opérateurs proximaux et les solveurs, veuillez consulter les fichiers PDF associés et la documentation officielle de l'UNLocBoX.
