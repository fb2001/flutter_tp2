import 'package:flutter/material.dart';
import '../../data/models/question.dart';
import '../themes/app_theme.dart';

class QuestionCard extends StatelessWidget {
  final Question question;
  const QuestionCard({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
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
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: const Offset(0, 6),
            blurRadius: 14,
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.06), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ✨ MODIFIÉ : Image depuis Firebase ou assets
            if (question.imagePath != null)
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      offset: const Offset(0, 6),
                      blurRadius: 12,
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _buildImage(),
                ),
              ),
            if (question.imagePath != null) const SizedBox(height: 12),
            // Texte de la question
            Text(
              question.text,
              textAlign: TextAlign.center,
style: Theme.of(context).textTheme.titleLarge?.copyWith(
color: Colors.white,
shadows: [
Shadow(
color: Colors.black.withOpacity(0.45),
offset: const Offset(0, 3),
blurRadius: 6,
),
],
),
),
],
),
),
);
}
/// ✨ NOUVEAU : Choisir entre Image.network ou Image.asset
Widget _buildImage() {
if (question.imagePath == null) {
return const SizedBox.shrink();
}
// Si l'URL commence par http/https, c'est une URL Firebase
if (question.imagePath!.startsWith('http')) {
  return Image.network(
    question.imagePath!,
    fit: BoxFit.cover,
    loadingBuilder: (context, child, loadingProgress) {
      if (loadingProgress == null) return child;
      return Center(
        child: CircularProgressIndicator(
          color: Colors.white,
          value: loadingProgress.expectedTotalBytes != null
              ? loadingProgress.cumulativeBytesLoaded /
                  loadingProgress.expectedTotalBytes!
              : null,
        ),
      );
    },
    errorBuilder: (context, error, stackTrace) {
      return Container(
        color: Colors.grey[800],
        child: const Center(
          child: Icon(
            Icons.broken_image,
            color: Colors.white,
            size: 48,
          ),
        ),
      );
    },
  );
} else {
  // Sinon, c'est un chemin local (assets)
  return Image.asset(
    question.imagePath!,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        color: Colors.grey[800],
        child: const Center(
          child: Icon(
            Icons.broken_image,
            color: Colors.white,
            size: 48,
          ),
        ),
      );
    },
  );
}
}
}