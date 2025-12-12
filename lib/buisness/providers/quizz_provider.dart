import 'package:flutter/material.dart';
import '/data/models/question.dart';

class QuizzProvider extends ChangeNotifier {
  final List<Question> _questions = const [
    Question(text: 'La France est le plus grand pays du monde', answer: false, imagePath: 'assets/images/france.png'),
    Question(text: 'Le Canada est connu pour ses lacs et ses forêts', answer: true , imagePath: 'assets/images/canada.png'),
    Question(text: 'Le Japon est situé en Europe', answer: false,imagePath: 'assets/images/japan.png'),
    Question(text: 'La Chine a plus de 1 milliard d’habitants', answer: true,imagePath: 'assets/images/china.png'),
    Question(text: 'L’Égypte se trouve en Amérique du Sud', answer: false,imagePath: 'assets/images/egypt.png'),
  ];


  int _index = 0;
  int _score = 0;
  bool _finished = false;

  int get index => _index;
  int get score => _score;
  bool get finished => _finished;
  List<Question> get questions => _questions;

  Question get currentQuestion => _questions[_index];

  void answer(bool choice) {
    if (_finished) return;

    if (currentQuestion.answer == choice) {
      _score++;
    }

    if (_index < _questions.length - 1) {
      _index++;
    } else {
      _finished = true;
    }

    notifyListeners();
  }

  void reset() {
    _index = 0;
    _score = 0;
    _finished = false;
    notifyListeners();
  }
}
