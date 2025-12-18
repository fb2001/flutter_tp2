import 'package:cloud_firestore/cloud_firestore.dart';

class QuizTheme {
  final String id;
  final String name;
  final String description;
  final String? iconPath;
  final int questionCount;
  final DateTime createdAt;

  const QuizTheme({
    required this.id,
    required this.name,
    required this.description,
    this.iconPath,
    this.questionCount = 0,
    required this.createdAt,
  });

  factory QuizTheme.fromFirestore(Map<String, dynamic> data, String id) {
    return QuizTheme(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      iconPath: data['iconPath'],
      questionCount: data['questionCount'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'iconPath': iconPath,
      'questionCount': questionCount,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}