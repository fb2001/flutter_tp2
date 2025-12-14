import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../buisness//providers/quizz_provider.dart';
import '../widgets/question_card.dart';
import '../themes/app_theme.dart';

class QuizzPage extends StatelessWidget {
  final String title;
  const QuizzPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Consumer<QuizzProvider>(
        builder: (context, quizz, _) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Theme.of(context).colorScheme.background,
            child: quizz.finished ? _resultView(quizz, context) : _questionView(quizz, context),
          );
        },
      ),
    );
  }

  Widget _questionView(QuizzProvider quizz, BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Question ${quizz.index + 1} / ${quizz.questions.length}', style: TextStyle(color: primary.withOpacity(0.9), fontSize: 16)),
        const SizedBox(height: 24),
        QuestionCard(question: quizz.currentQuestion),
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => quizz.answer(true),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, padding: const EdgeInsets.all(14)),
                child: const Text('VRAI', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => quizz.answer(false),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, padding: const EdgeInsets.all(14)),
                child: const Text('FAUX', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text('Score: ${quizz.score}', style: TextStyle(color: primary.withOpacity(0.9), fontSize: 18)),
      ],
    );
  }

  Widget _resultView(QuizzProvider quizz, BuildContext context) {
    final percent = (quizz.score / quizz.questions.length) * 100;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.emoji_events, size: 96, color: Colors.amber),
        const SizedBox(height: 24),
        const Text('Quizz Terminé', style: TextStyle(color: Colors.black87, fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Text('${quizz.score} / ${quizz.questions.length}', style: const TextStyle(color: Colors.black87, fontSize: 20)),
        const SizedBox(height: 8),
        Text('${percent.toStringAsFixed(1)} %', style: const TextStyle(color: Colors.amber, fontSize: 22)),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: quizz.reset,
          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14), backgroundColor: AppTheme.seedColor),
          child: const Text('Recommencer'),
        ),
      ],
    );
  }
}
//flutter pub get
// flutter pub run flutter_launcher_icons:main