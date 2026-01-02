# Calculatrice Mobile Flutter

## Informations du Projet

- **Institut** : IGIT (Institut du Génie Informatique et Télécommunications)
- **Cours** : Programmation Mobile
- **Date** : Janvier 2026
- **Auteurs** : BAKOUAN Roufaye Abass et ILBOUDO Marcel
- **Enseignant** : COMPAORE MOCTAR

## Description

Application de calculatrice mobile développée en Flutter permettant d'effectuer des opérations mathématiques de base conformément à la maquette fournie.

## ✨ Fonctionnalités Implémentées

### Opérations Mathématiques
- ✅ Addition (+)
- ✅ Soustraction (-)
- ✅ Multiplication (×)
- ✅ Division (÷)
- ✅ Modulo (%) - Calcule le reste de la division euclidienne
- ✅ Gestion des nombres décimaux
- ✅ Changement de signe (+/-)

### Interface Utilisateur
- ✅ Affichage du résultat en grand (texte blanc sur fond noir)
- ✅ Affichage de l'expression en cours (texte gris, plus petit)
- ✅ Curseur clignotant lorsque aucune saisie n'est en cours
- ✅ Boutons circulaires gris foncé pour les chiffres
- ✅ Boutons orange pour les opérateurs
- ✅ Bouton = allongé verticalement (orange)
- ✅ Interface responsive s'adaptant à différentes tailles d'écran

### Boutons Spéciaux
- **C** : Réinitialise complètement la calculatrice
- **%** : Opération MODULO (reste de la division, ex: 10 % 3 = 1)
- **.** : Permet la saisie de nombres décimaux
- **+/-** : Change le signe du nombre en cours
- **=** : Calcule et affiche le résultat

##  Technologies Utilisées

- **Flutter** : Framework de développement
- **Dart** : Langage de programmation
- **Material Design** : Bibliothèque de widgets UI

##  Compatibilité

- ✅ Émulateur Android
- ✅ Smartphone Android physique
- ✅ Interface responsive

## Installation et Exécution

### Prérequis
```bash
# Vérifier que Flutter est installé
flutter --version

# Vérifier les appareils disponibles
flutter devices
```

### Étapes d'installation
```bash
# 1. Cloner le dépôt
git clone [URL_DE_VOTRE_DEPOT]

# 2. Naviguer dans le dossier
cd calculatrice_mobile

# 3. Récupérer les dépendances
flutter pub get

# 4. Lancer l'application
flutter run
```

## Captures d'Écran

![Interface principale](assets/icon/interface.png)
*Interface principale de la calculatrice*

## video demo
* assets/video/demo.mp4*

## Choix d'Implémentation

### Bouton % (MODULO)
Le bouton % effectue l'opération **MODULO**, c'est-à-dire le calcul du reste de la division euclidienne.

**Exemple** :
- 10 % 3 = 1 (car 10 ÷ 3 = 3 reste **1**)
- 17 % 5 = 2 (car 17 ÷ 5 = 3 reste **2**)

Ce n'est **pas** une opération de pourcentage classique (comme calculer 10% de 100).

### Architecture du Code
- **setState()** : Gestion de l'état de l'application
- **FittedBox** : Adaptation automatique de la taille du texte
- **LayoutBuilder** : Interface responsive
- **Timer.periodic** : Curseur clignotant


## Contact

Pour toute question concernant ce projet :
- Num étudiant 1 : 64958224
- Email étudiant 2 : zongomarcel2000gmail.com



Projet académique - IGIT2 2026