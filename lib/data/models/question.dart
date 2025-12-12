class Question {
  final String text;
  final bool answer;
  final String? imagePath;

  const Question({
    required this.text,
    required this.answer,
    this.imagePath,
  });
}
