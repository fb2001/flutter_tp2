class Question {
  final String id;
  final String text;
  final bool answer;
  final String? imagePath;

  const Question({
    required this.id,
    required this.text,
    required this.answer,
    this.imagePath,
  });

  // Constructeur pour questions par défaut (sans id obligatoire)
  const Question.def({
    this.id = '',
    required this.text,
    required this.answer,
    this.imagePath,
  });

  // Convertir depuis Firestore
  factory Question.fromFirestore(Map<String, dynamic> data, String id) {
    return Question(
      id: id,
      text: data['text'] ?? '',
      answer: data['answer'] ?? false,
      imagePath: data['imagePath'],
    );
  }

  // Convertir vers Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'text': text,
      'answer': answer,
      'imagePath': imagePath,
    };
  }
}