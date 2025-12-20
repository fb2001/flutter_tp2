import 'package:flutter/material.dart';
import '../../data/models/question.dart';
import '../themes/app_theme.dart';

/// ✅ StatefulWidget qui regroupe IMAGE + QUESTION + BOUTONS
class QuestionWidget extends StatefulWidget {
  final Question question;
  final Function(bool) onAnswer;

  const QuestionWidget({
    super.key,
    required this.question,
    required this.onAnswer,
  });

  @override
  State<QuestionWidget> createState() => _QuestionWidgetState();
}

class _QuestionWidgetState extends State<QuestionWidget> 
    with SingleTickerProviderStateMixin {
  bool? _selectedAnswer;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(QuestionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Réinitialiser l'animation et la sélection quand la question change
    if (oldWidget.question.id != widget.question.id) {
      setState(() => _selectedAnswer = null);
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _handleAnswer(bool answer) {
    setState(() => _selectedAnswer = answer);
    
    // Petit délai visuel avant de passer à la question suivante
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        widget.onAnswer(answer);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ✅ 1. IMAGE (optionnelle)
          if (widget.question.imagePath != null) ...[
            _buildImage(),
            const SizedBox(height: 20),
          ],

          // ✅ 2. QUESTION
          _buildQuestionCard(),

          const SizedBox(height: 28),

          // ✅ 3. BOUTONS VRAI/FAUX
          _buildAnswerButtons(),
        ],
      ),
    );
  }

  /// Image avec support Firebase Storage et Assets
  Widget _buildImage() {
    return Container(
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            offset: const Offset(0, 6),
            blurRadius: 12,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: widget.question.imagePath!.startsWith('http')
            ? _buildNetworkImage()
            : _buildAssetImage(),
      ),
    );
  }

  Widget _buildNetworkImage() {
    return Image.network(
      widget.question.imagePath!,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: AppTheme.darkBordeaux,
          child: Center(
            child: CircularProgressIndicator(
              color: Colors.white,
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded /
                      loadingProgress.expectedTotalBytes!
                  : null,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[800],
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.broken_image, color: Colors.white, size: 48),
                SizedBox(height: 8),
                Text(
                  'Image non disponible',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAssetImage() {
    return Image.asset(
      widget.question.imagePath!,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[800],
          child: const Center(
            child: Icon(Icons.broken_image, color: Colors.white, size: 48),
          ),
        );
      },
    );
  }

  /// Carte de la question avec design bordeaux
  Widget _buildQuestionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.bordeaux, AppTheme.darkBordeaux],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            offset: const Offset(0, 6),
            blurRadius: 14,
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Text(
        widget.question.text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          height: 1.4,
          shadows: [
            Shadow(
              color: Colors.black38,
              offset: Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
      ),
    );
  }

  /// Boutons Vrai/Faux avec feedback visuel
  Widget _buildAnswerButtons() {
    return Row(
      children: [
        // Bouton VRAI
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            child: ElevatedButton(
              onPressed: _selectedAnswer != null ? null : () => _handleAnswer(true),
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedAnswer == true
                    ? Colors.green.shade700
                    : Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: _selectedAnswer == true ? 8 : 4,
                shadowColor: Colors.green.withOpacity(0.5),
                disabledBackgroundColor: Colors.green.shade300,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_selectedAnswer == true) ...[
                    const Icon(Icons.check_circle, size: 20),
                    const SizedBox(width: 8),
                  ],
                  const Text(
                    'VRAI',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(width: 16),

        // Bouton FAUX
        Expanded(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            child: ElevatedButton(
              onPressed: _selectedAnswer != null ? null : () => _handleAnswer(false),
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedAnswer == false
                    ? Colors.red.shade700
                    : Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: _selectedAnswer == false ? 8 : 4,
                shadowColor: Colors.red.withOpacity(0.5),
                disabledBackgroundColor: Colors.red.shade300,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (_selectedAnswer == false) ...[
                    const Icon(Icons.cancel, size: 20),
                    const SizedBox(width: 8),
                  ],
                  const Text(
                    'FAUX',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}