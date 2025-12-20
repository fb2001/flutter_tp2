import 'package:cloud_firestore/cloud_firestore.dart';

enum QuestionDifficulty {
  easy,
  medium,
  hard;

  String get displayName {
    switch (this) {
      case QuestionDifficulty.easy:
        return 'Facile';
      case QuestionDifficulty.medium:
        return 'Moyen';
      case QuestionDifficulty.hard:
        return 'Difficile';
    }
  }

  static QuestionDifficulty fromString(String value) {
    switch (value.toLowerCase()) {
      case 'easy':
      case 'facile':
        return QuestionDifficulty.easy;
      case 'hard':
      case 'difficile':
        return QuestionDifficulty.hard;
      default:
        return QuestionDifficulty.medium;
    }
  }
}

class Question {
  final String id;
  final String text;
  final bool answer;
  final String? imagePath;
  final int order;
  final String themeId;
  final QuestionDifficulty difficulty;
  final DateTime createdAt;

  const Question({
    required this.id,
    required this.text,
    required this.answer,
    this.imagePath,
    this.order = 999,
    this.themeId = 'default',
    this.difficulty = QuestionDifficulty.medium,
    required this.createdAt,
  });

  factory Question.fromFirestore(Map<String, dynamic> data, String id) {
    return Question(
      id: id,
      text: data['text'] ?? '',
      answer: data['answer'] ?? false,
      imagePath: data['imagePath'],
      order: data['order'] ?? 999,
      themeId: data['themeId'] ?? 'default',
      difficulty: data['difficulty'] != null
          ? QuestionDifficulty.fromString(data['difficulty'])
          : QuestionDifficulty.medium,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'answer': answer,
      'imagePath': imagePath,
      'order': order,
      'themeId': themeId,
      'difficulty': difficulty.name,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Créer une copie avec des modifications
  Question copyWith({
    String? id,
    String? text,
    bool? answer,
    String? imagePath,
    int? order,
    String? themeId,
    QuestionDifficulty? difficulty,
    DateTime? createdAt,
  }) {
    return Question(
      id: id ?? this.id,
      text: text ?? this.text,
      answer: answer ?? this.answer,
      imagePath: imagePath ?? this.imagePath,
      order: order ?? this.order,
      themeId: themeId ?? this.themeId,
      difficulty: difficulty ?? this.difficulty,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}