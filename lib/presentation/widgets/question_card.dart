import 'package:flutter/material.dart';
import '../../data/models/question.dart';
import '../themes/app_theme.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  const QuestionCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    // Conteneur principal avec gradient et arrondis
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.bordeaux, AppTheme.darkBordeaux],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.25), offset: const Offset(0, 6), blurRadius: 14),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.06), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drapeau encadré et légèrement élevé
            if (question.imagePath != null)
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage(question.imagePath!),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(Colors.black26, BlendMode.darken),
                  ),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), offset: const Offset(0, 6), blurRadius: 12)],
                ),
              ),
            if (question.imagePath != null) const SizedBox(height: 12),
            // Texte de la question avec ombre pour meilleure lisibilité
            Text(
              question.text,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                shadows: [
                  Shadow(color: Colors.black.withOpacity(0.45), offset: const Offset(0, 3), blurRadius: 6),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
