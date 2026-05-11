// lib/game_page.dart
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:ultralytics_yolo/ultralytics_yolo.dart';

class GamePage extends StatefulWidget {
  const GamePage({Key? key}) : super(key: key);

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  // Mapping of English COCO labels to Indonesian UI strings
  static const Map<String, String> _targetMap = {
    'umbrella': 'Payung',
    'cup': 'Cangkir',
    'bottle': 'Botol',
    'cell phone': 'Ponsel',
    'book': 'Buku',
    'chair': 'Kursi',
    'keyboard': 'Keyboard',
    'mouse': 'Mouse',
  };

  late String _currentTargetKey; // English label of current target
  int _score = 0;
  int _remainingSeconds = 60;
  double _fps = 0.0;
  Timer? _gameTimer;
  bool _isPaused = false; // pause after a correct detection

  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _startNewGame();
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    super.dispose();
  }

  void _startNewGame() {
    setState(() {
      _score = 0;
      _remainingSeconds = 60;
      _pickNewTarget();
    });

    // Start countdown timer
    _gameTimer?.cancel();
    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        _showGameOver();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  void _pickNewTarget() {
    final keys = _targetMap.keys.toList();
    _currentTargetKey = keys[_random.nextInt(keys.length)];
  }

  void _handleCorrectDetection() async {
    if (_isPaused) return;
    setState(() {
      _score += 10;
      _isPaused = true;
    });
    // Show success snackbar
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Benar!'),
          duration: Duration(milliseconds: 800),
        ),
      );
    }
    // Wait 1.5 seconds before allowing next detection and picking new target
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    setState(() {
      _pickNewTarget();
      _isPaused = false;
    });
  }

  void _showGameOver() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Waktu Habis!'),
        content: Text('Skor akhir: $_score'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _startNewGame();
            },
            child: const Text('Main Lagi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final indonesianTarget = _targetMap[_currentTargetKey] ?? '';
    return Scaffold(
      body: Stack(
        children: [
          // Full‑screen YOLOView as background
          YOLOView(
            modelPath: 'assets/models/yolo11n_int8.tflite',
            confidenceThreshold: 0.6,
            iouThreshold: 0.45,
            lensFacing: LensFacing.back,
            showOverlays: true,
            onResult: (results) {
              if (_isPaused || _remainingSeconds <= 0) return;
              for (final r in results) {
                // YOLOResult uses `className`
                if (r.className.toLowerCase() == _currentTargetKey.toLowerCase() &&
                    r.confidence >= 0.6) {
                  _handleCorrectDetection();
                  break;
                }
              }
            },
            onPerformanceMetrics: (metrics) {
              setState(() {
                _fps = metrics.fps;
              });
            },
          ),
          // Top overlay: timer, FPS, score
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Timer
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '⏱ $_remainingSeconds s',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                // FPS (center)
                Text(
                  'FPS: ${_fps.toStringAsFixed(1)}',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                // Score (right)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '⭐ $_score',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
          // Bottom center challenge card
          Positioned(
            bottom: 40,
            left: 24,
            right: 24,
            child: Card(
              color: Colors.black87.withOpacity(0.6),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Tantangan:',
                      style: TextStyle(color: Colors.white70, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      indonesianTarget,
                      style: const TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(offset: Offset(0, 2), blurRadius: 4, color: Colors.black45),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
