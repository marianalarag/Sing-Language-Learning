// screens/practice_screen.dart
import 'package:flutter/material.dart';
import 'dart:math';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({Key? key}) : super(key: key);

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> with TickerProviderStateMixin {
  final List<Map<String, String>> _quiz = [
    {'letter': 'A', 'emoji': '✊', 'hint': 'Puño cerrado'},
    {'letter': 'B', 'emoji': '✋', 'hint': 'Mano abierta'},
    {'letter': 'C', 'emoji': '👌', 'hint': 'Forma de C'},
    {'letter': 'D', 'emoji': '☝️', 'hint': 'Índice arriba'},
  ];

  int _currentIndex = 0;
  int _score = 0;
  bool _showAnswer = false;
  late AnimationController _slideController;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOut,
    ));
    _slideController.forward();
  }

  // GESTO 5: Swipe horizontal para siguiente/anterior
  void _onHorizontalDragEnd(DragEndDetails details) {
    if (details.primaryVelocity! > 0) {
      // Swipe derecha - anterior
      if (_currentIndex > 0) {
        _previousQuestion();
      }
    } else if (details.primaryVelocity! < 0) {
      // Swipe izquierda - siguiente
      if (_currentIndex < _quiz.length - 1) {
        _nextQuestion();
      }
    }
  }

  void _nextQuestion() {
    _slideController.reset();
    setState(() {
      _currentIndex++;
      _showAnswer = false;
    });
    _slideController.forward();
  }

  void _previousQuestion() {
    _slideController.reset();
    setState(() {
      _currentIndex--;
      _showAnswer = false;
    });
    _slideController.forward();
  }

  void _revealAnswer() {
    setState(() {
      _showAnswer = true;
      _score++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = _quiz[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Chip(
                avatar: const Icon(Icons.star, size: 16, color: Colors.amber),
                label: Text('$_score pts'),
                backgroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onHorizontalDragEnd: _onHorizontalDragEnd,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).colorScheme.primary.withOpacity(0.1),
                Colors.white,
              ],
            ),
          ),
          child: Column(
            children: [
              // Indicador de progreso
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Pregunta ${_currentIndex + 1} de ${_quiz.length}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (_currentIndex + 1) / _quiz.length,
                      backgroundColor: Colors.grey[200],
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ],
                ),
              ),

              // Tarjeta de pregunta con animación
              Expanded(
                child: Center(
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: GestureDetector(
                        // GESTO: Tap para revelar respuesta
                        onTap: () {
                          if (!_showAnswer) {
                            _revealAnswer();
                          }
                        },
                        child: Card(
                          elevation: 8,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.blue[300]!,
                                  Colors.purple[400]!,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '¿Qué letra es esta?',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 40),
                                Text(
                                  currentQuestion['emoji']!,
                                  style: const TextStyle(fontSize: 120),
                                ),
                                const SizedBox(height: 30),
                                if (!_showAnswer) ...[
                                  Text(
                                    currentQuestion['hint']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.white70,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  const SizedBox(height: 30),
                                  const Icon(
                                    Icons.touch_app,
                                    color: Colors.white70,
                                    size: 30,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Toca para revelar',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ] else ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 40,
                                      vertical: 20,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text(
                                      currentQuestion['letter']!,
                                      style: TextStyle(
                                        fontSize: 60,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue[700],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                    size: 40,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // Instrucciones de gestos
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.grey[100],
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildGestureHint(
                          Icons.swipe_left,
                          'Desliza izq/der\npara navegar',
                        ),
                        _buildGestureHint(
                          Icons.touch_app,
                          'Toca la tarjeta\npara revelar',
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (_currentIndex > 0)
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _previousQuestion,
                              icon: const Icon(Icons.arrow_back),
                              label: const Text('Anterior'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[300],
                                foregroundColor: Colors.black87,
                              ),
                            ),
                          ),
                        if (_currentIndex > 0) const SizedBox(width: 16),
                        if (_currentIndex < _quiz.length - 1)
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: _showAnswer ? _nextQuestion : null,
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text('Siguiente'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGestureHint(IconData icon, String text) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.grey[600]),
        const SizedBox(height: 4),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }
}