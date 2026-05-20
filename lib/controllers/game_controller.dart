import 'dart:async';
import 'package:flutter/material.dart';
import '../models/memory_card.dart';

class GameController extends ChangeNotifier {
  List<MemoryCard> _cards = [];
  int _flippedCount = 0;
  MemoryCard? _firstFlipped;
  MemoryCard? _secondFlipped;
  bool _isChecking = false;
  int _moves = 0;
  int _matches = 0;
  bool _gameWon = false;
  int _seconds = 0;
  Timer? _timer;

  List<MemoryCard> get cards => _cards;
  int get moves => _moves;
  int get matches => _matches;
  bool get gameWon => _gameWon;
  int get seconds => _seconds;
  int get totalPairs => _cards.length ~/ 2;

  // Emoji pairs used as card content (10 pairs for 4x5 = 20 cards)
  static const List<String> _emojis = [
    '🐶', '🐱', '🐭', '🐹', '🐰',
    '🦊', '🐻', '🐼', '🐨', '🐯',
  ];

  GameController() {
    _initGame();
  }

  void _initGame() {
    _moves = 0;
    _matches = 0;
    _gameWon = false;
    _firstFlipped = null;
    _secondFlipped = null;
    _isChecking = false;
    _seconds = 0;
    _timer?.cancel();

    List<MemoryCard> deck = [];
    for (int i = 0; i < _emojis.length; i++) {
      deck.add(MemoryCard(
        id: i * 2,
        imagePath: _emojis[i],
        pairId: _emojis[i],
      ));
      deck.add(MemoryCard(
        id: i * 2 + 1,
        imagePath: _emojis[i],
        pairId: _emojis[i],
      ));
    }

    deck.shuffle();
    _cards = deck;
    notifyListeners();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _seconds++;
      notifyListeners();
    });
  }

  void flipCard(int index) {
    if (_isChecking) return;
    final card = _cards[index];
    if (card.isFlipped || card.isMatched) return;

    // Start timer on first flip
    if (_moves == 0 && _firstFlipped == null) {
      _startTimer();
    }

    _cards[index] = card.copyWith(isFlipped: true);
    _flippedCount++;

    if (_flippedCount == 1) {
      _firstFlipped = _cards[index];
    } else if (_flippedCount == 2) {
      _secondFlipped = _cards[index];
      _moves++;
      _isChecking = true;
      notifyListeners();
      _checkMatch();
      return;
    }

    notifyListeners();
  }

  void _checkMatch() {
    Future.delayed(const Duration(milliseconds: 800), () {
      if (_firstFlipped!.pairId == _secondFlipped!.pairId) {
        // Match found
        for (int i = 0; i < _cards.length; i++) {
          if (_cards[i].pairId == _firstFlipped!.pairId) {
            _cards[i] = _cards[i].copyWith(isMatched: true, isFlipped: true);
          }
        }
        _matches++;
        if (_matches == totalPairs) {
          _gameWon = true;
          _timer?.cancel();
        }
      } else {
        // No match — flip back
        for (int i = 0; i < _cards.length; i++) {
          if (!_cards[i].isMatched) {
            _cards[i] = _cards[i].copyWith(isFlipped: false);
          }
        }
      }

      _firstFlipped = null;
      _secondFlipped = null;
      _flippedCount = 0;
      _isChecking = false;
      notifyListeners();
    });
  }

  void restartGame() {
    _timer?.cancel();
    _initGame();
  }

  String get formattedTime {
    final m = (_seconds ~/ 60).toString().padLeft(2, '0');
    final s = (_seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
