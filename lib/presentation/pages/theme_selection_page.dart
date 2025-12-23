import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/models/theme.dart';
import '../../data/models/question.dart';
import '../../data/services/theme_service.dart';
import '../../data/services/quiz_service.dart';
import '../themes/app_theme.dart';
import 'quizz_page.dart';
import 'add_theme_page.dart';
import '../../data/services/analytics_service.dart';
import '../../data/services/user_preferences_service.dart';
import 'shoot_settings_page.dart';
import 'package:tp2_flutter/l10n/app_localizations.dart';

class ThemeSelectionPage extends StatefulWidget {
  const ThemeSelectionPage({super.key});

  @override
  State<ThemeSelectionPage> createState() => _ThemeSelectionPageState();
}

class _ThemeSelectionPageState extends State<ThemeSelectionPage> {
  final ThemeService _themeService = ThemeService();
  final QuizService _quizService = QuizService();
  final AnalyticsService _analyticsService = AnalyticsService();
  final UserPreferencesService _prefsService = UserPreferencesService();
  
  List<QuizTheme> _themes = [];
  bool _isLoading = true;
  bool _hasShootConfig = false;
  String _shootThemeName = '';
  int _shootMaxQuestions = 10;
  String _shootDifficulty = 'Moyen';

  @override
  void initState() {
    super.initState();
    _analyticsService.logScreenView(
      screenName: 'ThemeSelectionPage',
      screenClass: 'ThemeSelection',
    );
    _loadThemes();
    _checkShootConfig();
  }

  Future<void> _loadThemes() async {
    setState(() => _isLoading = true);
    
    try {
      await _themeService.initializeDefaultThemes();
      final themes = await _themeService.getThemes();
      
      if (mounted) {
        setState(() {
          _themes = themes;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('❌ Erreur chargement thématiques: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _checkShootConfig() async {
    final config = await _prefsService.getShootConfig();
    if (mounted) {
      final difficulty = config['difficulty'] as QuestionDifficulty;
      setState(() {
        _hasShootConfig = config['hasTheme'] as bool;
        _shootThemeName = config['themeName'] as String;
        _shootMaxQuestions = config['maxQuestions'] as int;
        _shootDifficulty = difficulty.displayName;
      });
    }
  }

  Future<void> _launchShootMode() async {
    try {
      final config = await _prefsService.getShootConfig();
      final maxQuestions = config['maxQuestions'] as int;
      final difficulty = config['difficulty'] as QuestionDifficulty;
      final hasTheme = config['hasTheme'] as bool;
      final l10n = AppLocalizations.of(context)!;

      print('🔧 Config SHOOT: $maxQuestions questions, difficulté: ${difficulty.displayName}');

      String themeId;
      String themeName;
      int actualQuestionCount;

      if (!hasTheme) {
        if (_themes.isEmpty) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.noThemesAvailable),
              backgroundColor: Colors.orange,
            ),
          );
          return;
        }

        _themes.shuffle();
        final randomTheme = _themes.first;
        themeId = randomTheme.id;
        themeName = randomTheme.name;

        print('🎲 SHOOT: Thème ALÉATOIRE: $themeName');
      } else {
        themeId = config['themeId'] as String;
        themeName = config['themeName'] as String;

        print('⭐ SHOOT: Thème FAVORI: $themeName');
      }

      final totalCount = await _quizService.countQuestions(themeId);
      
      print('📊 Questions disponibles pour $themeName: $totalCount');

      if (totalCount == 0) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.noQuestionsForTheme(themeName)),
            backgroundColor: Colors.red,
            action: SnackBarAction(
              label: 'OK',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );
        return;
      }

      actualQuestionCount = totalCount < maxQuestions ? totalCount : maxQuestions;

      if (actualQuestionCount < maxQuestions && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.limitedQuestions(actualQuestionCount, maxQuestions)),
            backgroundColor: Colors.orange,
            duration: const Duration(seconds: 2),
          ),
        );
      }

      await _prefsService.logShootModeStarted(
        themeId: themeId,
        themeName: themeName,
        questionCount: actualQuestionCount,
        difficulty: difficulty,
      );

      if (!mounted) return;
      
      print('🚀 Lancement du quiz: $actualQuestionCount questions, difficulté: ${difficulty.displayName}');
      
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => QuizzPage(
            title: l10n.shootTitle(themeName),
            themeId: themeId,
            isShootMode: true,
            maxQuestions: actualQuestionCount,
            difficulty: difficulty,
          ),
        ),
      );
    } catch (e) {
      print('❌ Erreur lancement mode SHOOT: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.errorGeneric),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _navigateToQuiz(QuizTheme theme) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QuizzPage(
          title: theme.name,
          themeId: theme.id,
        ),
      ),
    );
  }

  void _navigateToAddTheme() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const AddThemePage(),
      ),
    ).then((_) => _loadThemes());
  }

  Future<void> _confirmDeleteTheme(QuizTheme theme) async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteThemeTitle),
        content: Text(l10n.deleteThemeMessage(theme.name, theme.questionCount)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await _themeService.deleteTheme(theme.id);
      
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.themeDeleted),
              backgroundColor: Colors.green,
            ),
          );
          _loadThemes();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(l10n.deletionError),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  Future<void> _handleLogout() async {
    final l10n = AppLocalizations.of(context)!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirmation),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );

    if (confirm == true) {
      print('👋 Déconnexion depuis ThemeSelectionPage...');
      await FirebaseAuth.instance.signOut();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.chooseTheme), 
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: l10n.configureShootMode,
            onPressed: () async {
              final result = await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const ShootSettingsPage(),
                ),
              );

              if (result == true) {
                await _checkShootConfig();
                if (mounted) {
                  final l10n = AppLocalizations.of(context)!;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.shootPreferencesUpdated),
                      backgroundColor: Colors.green,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            tooltip: l10n.createTheme,
            onPressed: _navigateToAddTheme,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: l10n.logout,
            onPressed: _handleLogout,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                _buildShootButton(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey[300])),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          l10n.orChooseTheme,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      Expanded(child: Divider(color: Colors.grey[300])),
                    ],
                  ),
                ),
                Expanded(
                  child: _themes.isEmpty
                      ? _buildEmptyState()
                      : RefreshIndicator(
                          onRefresh: _loadThemes,
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _themes.length,
                            itemBuilder: (context, index) {
                              final theme = _themes[index];
                              return _buildThemeCard(theme);
                            },
                          ),
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildShootButton() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A1B9A), Color(0xFF8E24AA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6A1B9A).withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _launchShootMode,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.flash_on,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.shootMode,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l10n.shootSummary(_shootThemeName, _shootMaxQuestions, _shootDifficulty),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.tapToStartImmediately,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: 28,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.category_outlined, size: 80, color: Colors.grey),
          const SizedBox(height: 20),
          Text(
            l10n.noThemesAvailable,
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),  
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _navigateToAddTheme,
            icon: const Icon(Icons.add),
            label: Text(l10n.createTheme),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeCard(QuizTheme theme) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () {
          _analyticsService.logThemeSelected(
            themeId: theme.id,
            themeName: theme.name,
          );
          _navigateToQuiz(theme);
        },
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.bordeaux, AppTheme.darkBordeaux],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: theme.iconPath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            theme.iconPath!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.category,
                                color: Colors.white,
                                size: 32,
                              );
                            },
                          ),
                        )
                      : const Icon(
                          Icons.category,
                          color: Colors.white,
                          size: 32,
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        theme.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        theme.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.8),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(
                            Icons.quiz,
                            size: 16,
                            color: Colors.white.withOpacity(0.9),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.questionsCount(theme.questionCount),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onSelected: (value) {
                    if (value == 'delete') {
                      _confirmDeleteTheme(theme);
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          const Icon(Icons.delete, color: Colors.red, size: 20),
                          const SizedBox(width: 8),
                          Text(l10n.delete),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}