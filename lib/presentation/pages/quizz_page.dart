import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:audioplayers/audioplayers.dart';
import '../../data/models/question.dart';
import '../../data/services/quiz_service.dart';
import '../../data/services/storage_service.dart';
import '../widgets/question_widget.dart';
import '../themes/app_theme.dart';
import 'add_question_page.dart';
import 'user_profile_page.dart';
import 'upload_sounds_page.dart';
import '../../data/services/analytics_service.dart';

class QuizzPage extends StatefulWidget {
  final String title;
  final String? themeId;
  final bool isShootMode;
  final int? maxQuestions;
  final QuestionDifficulty? difficulty;
  
  const QuizzPage({
    super.key, 
    required this.title,
    this.themeId,
    this.isShootMode = false,
    this.maxQuestions,
    this.difficulty,
  });
  
  @override
  State<QuizzPage> createState() => _QuizzPageState();
}

class _QuizzPageState extends State<QuizzPage> {
  final QuizService _quizService = QuizService();
  final StorageService _storageService = StorageService();
  final AudioPlayer _audioPlayer = AudioPlayer();
  final AnalyticsService _analyticsService = AnalyticsService();
  DateTime? _quizStartTime;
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
    print('🎮 QuizzPage initialisée pour thème: ${widget.themeId ?? "tous"}');

    _analyticsService.logScreenView(
      screenName: 'QuizzPage',
      screenClass: 'Quiz - ${widget.title}',
    );
    _loadQuestions();
    _loadSounds();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    print('📋 Début du chargement des questions...');
    setState(() => _isLoading = true);
    
    try {
      List<Question> questions;
      
      if (widget.themeId != null) {
        // Charger questions par thème avec difficulté optionnelle
        questions = await _quizService.getQuestionsByTheme(
          widget.themeId!,
          difficulty: widget.difficulty,
          maxQuestions: widget.maxQuestions,
        );
      } else {
        // Charger toutes les questions
        questions = await _quizService.getQuestions();
        
        if (widget.isShootMode && widget.maxQuestions != null) {
          questions.shuffle();
          questions = questions.take(widget.maxQuestions!).toList();
        }
      }

      if (mounted) {
        setState(() {
          _questions = questions;
          _isLoading = false;
          _quizStartTime = DateTime.now();
        });
        
        if (questions.isNotEmpty) {
          await _analyticsService.logQuizStarted(
            themeId: widget.themeId ?? 'all',
            themeName: widget.title,
            questionCount: questions.length,
          );
        }
        
        if (widget.isShootMode) {
          await _analyticsService.logEvent(
            name: 'shoot_mode_quiz_started',
            parameters: {
              'theme_id': widget.themeId ?? 'all',
              'theme_name': widget.title,
              'question_count': questions.length,
              'difficulty': widget.difficulty?.name ?? 'mixed',
              'timestamp': DateTime.now().toIso8601String(),
            },
          );
        }
        
        print(' ${_questions.length} questions chargées');
      }
    } catch (e) {
      print(' Erreur lors du chargement: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _loadSounds() async {
    print(' Chargement des sons...');
    
    final victory = await _storageService.getVictorySoundUrl();
    final defeat = await _storageService.getDefeatSoundUrl();

    if (!mounted) return;

    setState(() {
      _victorySoundUrl = victory;
      _defeatSoundUrl = defeat;
    });

    if (_victorySoundUrl != null) print(' Son victoire prêt');
    if (_defeatSoundUrl != null) print(' Son défaite prêt');
  }

  Future<void> _playSound(bool isVictory) async {
    try {
      final url = isVictory ? _victorySoundUrl : _defeatSoundUrl;

      if (url == null) {
        print(' Aucun son disponible (${isVictory ? "victoire" : "défaite"})');
        return;
      }

      await _audioPlayer.play(UrlSource(url));
      print(' Son joué: ${isVictory ? "victoire" : "défaite"}');
    } catch (e) {
      print(' Erreur lecture son: $e');
    }
  }

  void _answer(bool choice) {
    if (_isFinished || _questions.isEmpty) return;

    final isCorrect = _questions[_currentIndex].answer == choice;
    final currentQuestion = _questions[_currentIndex];

    _analyticsService.logQuestionAnswered(
      questionId: currentQuestion.id,
      isCorrect: isCorrect,
      questionNumber: _currentIndex + 1,
      themeId: widget.themeId ?? 'all',
    );

    if (isCorrect) {
      setState(() => _score++);
      print(' Bonne réponse! Score: $_score');
    } else {
      print(' Mauvaise réponse');
    }

    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      setState(() => _isFinished = true);
      print('🏁 Quiz terminé! Score final: $_score/${_questions.length}');
      
      final percent = (_score / _questions.length) * 100;

      final duration = _quizStartTime != null 
        ? DateTime.now().difference(_quizStartTime!)
        : Duration.zero;
    
      _analyticsService.logQuizCompleted(
        themeId: widget.themeId ?? 'all',
        themeName: widget.title,
        score: _score,
        totalQuestions: _questions.length,
        percentage: percent,
        duration: duration,
      );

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
      await _analyticsService.clearUserId();
      await FirebaseAuth.instance.signOut();
      
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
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
          ),
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Ajouter question',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AddQuestionPage(themeId: widget.themeId),
                ),
              ).then((_) => _loadQuestions());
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
          Text(
            widget.themeId != null 
                ? 'Aucune question disponible pour cette thématique'
                : 'Aucune question disponible',
            style: const TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => AddQuestionPage(themeId: widget.themeId),
                ),
              ).then((_) => _loadQuestions());
            },
            icon: const Icon(Icons.add),
            label: const Text('Ajouter une question'),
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
        // Indicateur de progression
        Text(
          'Question ${_currentIndex + 1} / ${_questions.length}',
          style: TextStyle(
            color: primary.withOpacity(0.9),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 24),
        
        // Question Widget
        QuestionWidget(
          key: ValueKey(_questions[_currentIndex].id),
          question: _questions[_currentIndex],
          onAnswer: _answer,
        ),
        
        const SizedBox(height: 20),
        
        // Score
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: primary.withOpacity(0.3)),
          ),
          child: Text(
            'Score: $_score / ${_questions.length}',
            style: TextStyle(
              color: primary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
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
        if (widget.isShootMode)
          Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flash_on, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text(
                  'MODE SHOOT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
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