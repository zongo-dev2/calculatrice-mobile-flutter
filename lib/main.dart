import 'dart:async';
import 'package:flutter/material.dart';

/// =======================================================
/// APPLICATION CALCULATRICE MOBILE
/// Projet : Développement d'une Calculatrice Mobile avec Flutter
/// Auteur : BAKOUAN Roufaye Abass et ILBOUDO Marcel
/// Date : Janvier 2026
/// Institut : IGIT - Burkina Faso
///
/// Description :
/// Cette application est une calculatrice mobile développée en Flutter
/// qui permet d'effectuer des opérations arithmétiques de base :
/// - Addition (+)
/// - Soustraction (-)
/// - Multiplication (×)
/// - Division (÷)
/// - Modulo (%) : calcule le reste de la division euclidienne
/// - Gestion des nombres décimaux
/// - Changement de signe (+/-)
/// =======================================================

void main() {
  runApp(const CalculatorApp());
}

/// =======================================================
/// APPLICATION PRINCIPALE
/// =======================================================
/// Widget racine de l'application qui configure le thème
/// et définit l'écran principal de la calculatrice
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const CalculatorScreen(),
    );
  }
}

/// =======================================================
/// ÉCRAN PRINCIPAL DE LA CALCULATRICE
/// =======================================================
/// Widget principal qui gère l'interface et la logique de calcul.
/// Utilise setState() pour gérer l'état dynamique de l'application.
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // ================== VARIABLES D'ÉTAT ==================

  /// Texte affiché comme résultat final (en grand)
  String _displayText = '';

  /// Expression mathématique en cours de saisie (affichée en petit)
  String _expressionText = '';

  /// Contrôle l'affichage du curseur clignotant
  bool _showCursor = true;

  /// Timer pour gérer le clignotement du curseur
  late Timer _cursorTimer;

  /// Valeur accumulée lors des calculs successifs
  double _currentValue = 0.0;

  /// Dernier opérateur saisi (+, -, ×, ÷, %)
  String _operator = '';

  // ================== INITIALISATION ==================
  @override
  void initState() {
    super.initState();

    // Configure un curseur clignotant toutes les 500 millisecondes
    // Le curseur n'apparaît que lorsque l'expression est vide
    _cursorTimer = Timer.periodic(
      const Duration(milliseconds: 500),
          (_) {
        if (_expressionText.isEmpty) {
          setState(() => _showCursor = !_showCursor);
        }
      },
    );
  }

  /// Libère les ressources (timer) lorsque le widget est détruit
  @override
  void dispose() {
    _cursorTimer.cancel();
    super.dispose();
  }

  // ================== LOGIQUE PRINCIPALE ==================

  /// Fonction principale appelée lors de l'appui sur un bouton
  /// Paramètre : value - le texte du bouton pressé
  void _onButtonPressed(String value) {
    setState(() {
      if (value == 'C') {
        // Bouton Clear : réinitialise tout
        _clearAll();
      } else if (value == '=') {
        // Bouton égal : calcule et affiche le résultat
        _calculateResult();
      } else if (['+', '-', '×', '÷', '%'].contains(value)) {
        // Opérateurs mathématiques
        _handleOperator(value);
      } else if (value == '.') {
        // Point décimal
        _handleDecimal();
      } else if (value == '+/-') {
        // Changement de signe
        _toggleSign();
      } else {
        // Chiffres 0-9
        _handleNumber(value);
      }
    });
  }

  /// Réinitialise complètement la calculatrice (bouton C)
  /// Remet toutes les variables à leur état initial
  void _clearAll() {
    _displayText = '';
    _expressionText = '';
    _currentValue = 0.0;
    _operator = '';
    _showCursor = true;
  }

  /// Gère la saisie d'un chiffre (0-9)
  /// Ajoute le chiffre à l'expression en cours
  void _handleNumber(String number) {
    _showCursor = false;
    _expressionText += number;
  }

  /// Gère la saisie du point décimal (.)
  /// Empêche l'ajout de plusieurs points dans le même nombre
  void _handleDecimal() {
    _showCursor = false;

    // Sépare l'expression en nombres individuels
    List<String> parts = _expressionText.split(RegExp(r'[\+\-\×\÷\% ]'));
    String last = parts.isNotEmpty ? parts.last : '';

    // Ajoute le point seulement s'il n'y en a pas déjà un
    if (!last.contains('.')) {
      _expressionText += '.';
    }
  }

  /// Change le signe du nombre en cours (bouton +/-)
  /// Ajoute ou retire un signe moins devant le nombre
  void _toggleSign() {
    if (_expressionText.startsWith('-')) {
      _expressionText = _expressionText.substring(1);
    } else {
      _expressionText = '-$_expressionText';
    }
  }

  /// Finalise l'affichage d'un nombre entier en ajoutant .0
  /// Cela permet de distinguer visuellement les entiers des décimaux
  void _finalizeLastNumber() {
    if (_expressionText.isEmpty) return;

    List<String> parts = _expressionText.split(' ');
    String last = parts.last;

    double? lastValue = double.tryParse(last);
    if (lastValue != null && lastValue == lastValue.toInt()) {
      last = lastValue.toInt().toString() + '.0';
      parts[parts.length - 1] = last;
      _expressionText = parts.join(' ');
    }
  }

  /// Gère l'appui sur un opérateur (+, -, ×, ÷, %)
  /// Effectue le calcul de l'opération précédente si nécessaire
  /// et prépare la prochaine opération
  void _handleOperator(String op) {
    _finalizeLastNumber();

    // Récupère la dernière valeur saisie
    double value = double.tryParse(_expressionText.split(' ').last) ?? 0.0;

    // Calcule le résultat intermédiaire si un opérateur était déjà en attente
    _currentValue = _operator.isEmpty
        ? value
        : _calculate(_currentValue, value, _operator);

    // Ajoute l'opérateur à l'expression
    _expressionText += ' $op ';
    _operator = op;
  }

  /// Calcule et affiche le résultat final (bouton =)
  /// Gère également les erreurs (division par zéro)
  void _calculateResult() {
    _finalizeLastNumber();

    if (_operator.isEmpty) return;

    // Récupère la dernière valeur saisie
    double value = double.tryParse(_expressionText.split(' ').last) ?? 0.0;

    // Vérifie la division par zéro
    if (_operator == '÷' && value == 0) {
      _displayText = 'Erreur';
      return;
    }

    // Effectue le calcul final
    double result = _calculate(_currentValue, value, _operator);

    // Affiche le résultat
    _expressionText += ' =';
    _displayText = _formatDisplay(result);
    _operator = '';
  }

  /// Effectue le calcul selon l'opérateur donné
  /// Paramètres :
  ///   - a : premier nombre
  ///   - b : second nombre
  ///   - op : opérateur (+, -, ×, ÷, %)
  /// Retourne : le résultat du calcul
  ///
  /// Note sur l'opérateur % (MODULO) :
  /// Le bouton % effectue l'opération MODULO (reste de la division euclidienne)
  /// Exemple : 10 % 3 = 1 (car 10 ÷ 3 = 3 reste 1)
  /// Ce n'est PAS une opération de pourcentage
  double _calculate(double a, double b, String op) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return a / b;
      case '%':
      // MODULO : retourne le reste de la division a ÷ b
        return a % b;
      default:
        return b;
    }
  }

  /// Formate l'affichage du résultat
  /// Supprime le .0 pour les nombres entiers
  /// Exemple : 5.0 devient 5, mais 5.5 reste 5.5
  String _formatDisplay(double value) {
    if (value == value.toInt()) {
      return value.toInt().toString();
    }
    return value.toString();
  }

  // ================== INTERFACE UTILISATEUR ==================

  /// Crée un bouton circulaire de la calculatrice
  /// Paramètres :
  ///   - text : le texte affiché sur le bouton
  ///   - color : la couleur de fond du bouton
  Widget _buildButton(String text, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        child: AspectRatio(
          aspectRatio: 1, // Maintient les boutons carrés
          child: ElevatedButton(
            onPressed: () => _onButtonPressed(text),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              shape: const CircleBorder(), // Boutons circulaires
              padding: EdgeInsets.zero,
            ),
            child: Center(
              child: Text(
                text,
                style: const TextStyle(fontSize: 30, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Définition des couleurs selon la maquette
    const darkGrey = Color(0xFF505050); // Gris foncé pour les boutons normaux
    const orange = Color(0xFFFF9500);   // Orange pour les opérateurs et =

    // Curseur clignotant (visible seulement quand l'expression est vide)
    final cursor = _showCursor ? '|' : '';

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // ================= ZONE D'AFFICHAGE (35% de l'écran) =================
            Expanded(
              flex: 35,
              child: Container(
                padding: const EdgeInsets.all(24),
                alignment: Alignment.bottomRight,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Expression en cours (petit texte gris)
                    // FittedBox permet de réduire automatiquement le texte s'il est trop long
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _expressionText + cursor,
                        style: const TextStyle(
                          fontSize: 26,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Résultat final (grand texte blanc)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _displayText,
                        style: const TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= CLAVIER NUMÉRIQUE (65% de l'écran) =================
            Expanded(
              flex: 65,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final rowHeight = constraints.maxHeight / 5;

                    return Stack(
                      children: [
                        // Grille de boutons
                        Column(
                          children: [
                            // Ligne 1 : C % ÷ ×
                            Row(children: [
                              _buildButton('C', darkGrey),
                              _buildButton('%', darkGrey),
                              _buildButton('÷', orange),
                              _buildButton('×', orange),
                            ]),

                            // Ligne 2 : 7 8 9 -
                            Row(children: [
                              _buildButton('7', darkGrey),
                              _buildButton('8', darkGrey),
                              _buildButton('9', darkGrey),
                              _buildButton('-', orange),
                            ]),

                            // Ligne 3 : 4 5 6 +
                            Row(children: [
                              _buildButton('4', darkGrey),
                              _buildButton('5', darkGrey),
                              _buildButton('6', darkGrey),
                              _buildButton('+', orange),
                            ]),

                            // Ligne 4 : 1 2 3 [espace pour =]
                            Row(children: [
                              _buildButton('1', darkGrey),
                              _buildButton('2', darkGrey),
                              _buildButton('3', darkGrey),
                              const Expanded(child: SizedBox()),
                            ]),

                            // Ligne 5 : +/- 0 . [espace pour =]
                            Row(children: [
                              _buildButton('+/-', darkGrey),
                              _buildButton('0', darkGrey),
                              _buildButton('.', darkGrey),
                              const Expanded(child: SizedBox()),
                            ]),
                          ],
                        ),

                        // ================= BOUTON "=" (allongé verticalement) =================
                        // Positionné en absolu pour couvrir 2 lignes
                        Positioned(
                          right: 0,
                          bottom: 41,
                          child: SizedBox(
                            width: constraints.maxWidth / 4,
                            height: rowHeight * 1.8, // Hauteur de 2 boutons
                            child: Container(
                              margin: const EdgeInsets.all(6),
                              child: ElevatedButton(
                                onPressed: () => _onButtonPressed('='),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: orange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                ),
                                child: const Text(
                                  '=',
                                  style: TextStyle(
                                    fontSize: 42,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}