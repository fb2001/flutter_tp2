import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../data/models/question.dart';
import '../../data/services/quiz_service.dart';
import '../../data/services/storage_service.dart';
import '../widgets/question_card.dart';
import '../themes/app_theme.dart';
import 'add_question_page.dart';
import 'user_profile_page.dart';
import 'user_profile_page.dart';
import 'upload_sounds_page.dart';

class QuizzPage extends StatefulWidget {
  final String title;
  final String? themeId;
const QuizzPage({
    super.key, 
    required this.title,
    this.themeId,
  });
  @override
  State<QuizzPage> createState() => _QuizzPageState();
}

class _QuizzPageState extends State<QuizzPage> {
  final QuizService _quizService = QuizService();
  final StorageService _storageService = StorageService();
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  List<Question> _questions = [];
  int _currentIndex = 0;
  int _score = 0;
  bool _isLoading = true;
  bool _isFinished = false;
  String? _victorySoundUrl;
  String? _defeatSoundUrl;

  @override
  void initState() {
    super.initState();
    print('🎮 QuizzPage initialisée');
    _loadQuestions();
    _loadSounds();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    print('🔄 Début du chargement des questions...');
    setState(() => _isLoading = true);
    
    try {
      // Initialiser les questions par défaut si nécessaire
      await _quizService.initializeDefaultQuestions();
      
      // Charger les questions
  final questions = widget.themeId != null 
      ? await _quizService.getQuestionsByTheme(widget.themeId!)
      : await _quizService.getQuestions();      
      if (mounted) {
        setState(() {
          _questions = questions;
          _isLoading = false;
        });
        print('✅ Questions chargées: ${_questions.length} questions');
      }
    } catch (e) {
      print('❌ Erreur lors du chargement: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loadSounds() async {
    print('🔊 Chargement des sons...');
    _victorySoundUrl = await _storageService.getVictorySoundUrl();
    _defeatSoundUrl = await _storageService.getDefeatSoundUrl();
    
    if (_victorySoundUrl != null) {
      print('✅ Son victoire chargé');
    }
    if (_defeatSoundUrl != null) {
      print('✅ Son défaite chargé');
    }
  }

  Future<void> _playSound(bool isVictory) async {
    try {
      final url = isVictory ? _victorySoundUrl : _defeatSoundUrl;
      if (url != null) {
        await _audioPlayer.play(UrlSource(url));
        print('🔊 Son joué: ${isVictory ? "victoire" : "défaite"}');
      } else {
        print('⚠️ URL du son non disponible');
      }
    } catch (e) {
      print('❌ Erreur lecture son: $e');
    }
  }

  void _answer(bool choice) {
    if (_isFinished || _questions.isEmpty) return;

    final isCorrect = _questions[_currentIndex].answer == choice;
    
    if (isCorrect) {
      setState(() => _score++);
      print('✅ Bonne réponse! Score: $_score');
    } else {
      print('❌ Mauvaise réponse');
    }

    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      setState(() => _isFinished = true);
      print('🏁 Quiz terminé! Score final: $_score/${_questions.length}');
      
      // Jouer son victoire/défaite selon le score
      final percent = (_score / _questions.length) * 100;
      _playSound(percent >= 50);
    }
  }

  void _reset() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _isFinished = false;
    });
    print('🔄 Quiz réinitialisé');
  }

  Future<void> _handleLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Déconnexion'),
        content: const Text('Voulez-vous vraiment vous déconnecter ?'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      print('👋 Déconnexion...');
      await FirebaseAuth.instance.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    print('🏗️ Building QuizzPage - isLoading: $_isLoading, questions: ${_questions.length}');
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          // Bouton profil
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profil',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const UserProfilePage(),
                ),
              );
            },
          ),// Dans l'AppBar actions, modifiez :
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter question',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AddQuestionPage(themeId: widget.themeId), // Passez le themeId
                ),
              ).then((_) {
                _loadQuestions();
              });
            },
          ),
          IconButton(
          icon: const Icon(Icons.volume_up),
          tooltip: 'Gérer les sons',
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const UploadSoundsPage(),
              ),
            );
          },
        ),
          // Bouton ajouter question
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter question',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const AddQuestionPage(),
                ),
              ).then((_) {
                // Recharger les questions après ajout
                _loadQuestions();
              });
            },
          ),
          // Bouton déconnexion
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _questions.isEmpty
              ? _buildEmptyState()
              : Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  color: Theme.of(context).colorScheme.background,
                  child: _isFinished ? _buildResultView() : _buildQuestionView(),
                ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.quiz_outlined, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          const Text(
            'Aucune question disponible',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _loadQuestions,
            icon: const Icon(Icons.refresh),
            label: const Text('Réessayer'),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionView() {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Question ${_currentIndex + 1} / ${_questions.length}',
          style: TextStyle(
            color: primary.withOpacity(0.9),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 24),
        QuestionCard(question: _questions[_currentIndex]),
        const SizedBox(height: 28),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => _answer(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text(
                  'VRAI',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => _answer(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
                child: const Text(
                  'FAUX',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Score: $_score',
          style: TextStyle(
            color: primary.withOpacity(0.9),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildResultView() {
    final percent = (_score / _questions.length) * 100;
    final isVictory = percent >= 50;
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isVictory ? Icons.emoji_events : Icons.sentiment_dissatisfied,
          size: 96,
          color: isVictory ? Colors.amber : Colors.grey,
        ),
        const SizedBox(height: 24),
        Text(
          isVictory ? 'Félicitations !' : 'Quiz Terminé',
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '$_score / ${_questions.length}',
          style: const TextStyle(color: Colors.black87, fontSize: 20),
        ),
        const SizedBox(height: 8),
        Text(
          '${percent.toStringAsFixed(1)}%',
          style: TextStyle(
            color: isVictory ? Colors.amber : Colors.grey,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: _reset,
          icon: const Icon(Icons.refresh),
          label: const Text('Recommencer'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 14),
            backgroundColor: AppTheme.seedColor,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }
}