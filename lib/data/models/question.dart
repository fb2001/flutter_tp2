import 'package:cloud_firestore/cloud_firestore.dart';
class Question {
  final String id;
  final String text;
  final bool answer;
  final String? imagePath;
  final int order;
  final String themeId; // Nouvelle propriété
  final DateTime createdAt;

  const Question({
    required this.id,
    required this.text,
    required this.answer,
    this.imagePath,
    this.order = 999,
    this.themeId = 'default',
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
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}