import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'analytics_service.dart';
import '../models/question.dart';

class UserPreferencesService {
  static final UserPreferencesService _instance = UserPreferencesService._internal();
  factory UserPreferencesService() => _instance;
  UserPreferencesService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AnalyticsService _analytics = AnalyticsService();

  // Clés de préférences
  static const String _keyFavoriteThemeId = 'favorite_theme_id';
  static const String _keyFavoriteThemeName = 'favorite_theme_name';
  static const String _keyShootQuestionCount = 'shoot_question_count';
  static const String _keyShootDifficulty = 'shoot_difficulty';
  static const String _keyShootMaxQuestions = 'shoot_max_questions';

  //  Obtenir le thème favori pour le mode SHOOT
  Future<Map<String, String>?> getFavoriteTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final themeId = prefs.getString(_keyFavoriteThemeId);
      final themeName = prefs.getString(_keyFavoriteThemeName);

      if (themeId != null && themeName != null) {
        return {
          'id': themeId,
          'name': themeName,
        };
      }

      // Si pas de préférence locale, essayer Firestore
      final user = _auth.currentUser;
      if (user != null) {
        final doc = await _firestore.collection('users').doc(user.uid).get();
        final data = doc.data();
        
        if (data != null && data['favoriteThemeId'] != null) {
          // Synchroniser localement
          await prefs.setString(_keyFavoriteThemeId, data['favoriteThemeId']);
          await prefs.setString(_keyFavoriteThemeName, data['favoriteThemeName'] ?? 'Thème favori');
          
          return {
            'id': data['favoriteThemeId'],
            'name': data['favoriteThemeName'] ?? 'Thème favori',
          };
        }
      }

      return null;
    } catch (e) {
      print(' Erreur getFavoriteTheme: $e');
      return null;
    }
  }

  //  Définir le thème favori pour le mode SHOOT avec Analytics
  Future<bool> setFavoriteTheme({
    required String themeId,
    required String themeName,
  }) async {
    try {
      // 1. Sauvegarder localement
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyFavoriteThemeId, themeId);
      await prefs.setString(_keyFavoriteThemeName, themeName);

      // 2. Sauvegarder dans Firestore
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection('users').doc(user.uid).set({
          'favoriteThemeId': themeId,
          'favoriteThemeName': themeName,
          'updatedAt': FieldValue.serverTimestamp(),
        }, SetOptions(merge: true));
      }

      //IMPORTANT: Définir les User Properties Analytics
      await _analytics.setUserProperty(
        name: 'shoot_favorite_theme',
        value: themeName,
      );

      await _analytics.setUserProperty(
        name: 'shoot_favorite_theme_id',
        value: themeId,
      );

      // 4. Logger l'événement
      await _analytics.logEvent(
        name: 'shoot_favorite_theme_set',
        parameters: {
          'theme_id': themeId,
          'theme_name': themeName,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );

      print(' Thème favori défini: $themeName (Analytics synchro OK)');
      return true;
    } catch (e) {
      print(' Erreur setFavoriteTheme: $e');
      return false;
    }
  }

  //  Obtenir le nombre maximum de questions pour le mode SHOOT
  Future<int> getShootMaxQuestions() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getInt(_keyShootMaxQuestions) ?? 10;
    } catch (e) {
      print(' Erreur getShootMaxQuestions: $e');
      return 10;
    }
  }

  //  Définir le nombre maximum de questions pour le mode SHOOT
  Future<void> setShootMaxQuestions(int count) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_keyShootMaxQuestions, count);

      //  User Property Analytics
      await _analytics.setUserProperty(
        name: 'shoot_max_questions',
        value: count.toString(),
      );

      print(' Nombre max de questions SHOOT: $count (Analytics OK)');
    } catch (e) {
      print(' Erreur setShootMaxQuestions: $e');
    }
  }

  //  Obtenir la difficulté pour le mode SHOOT
  Future<QuestionDifficulty> getShootDifficulty() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final value = prefs.getString(_keyShootDifficulty);
      return value != null 
          ? QuestionDifficulty.fromString(value) 
          : QuestionDifficulty.medium;
    } catch (e) {
      print(' Erreur getShootDifficulty: $e');
      return QuestionDifficulty.medium;
    }
  }

  //  Définir la difficulté pour le mode SHOOT
  Future<void> setShootDifficulty(QuestionDifficulty difficulty) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyShootDifficulty, difficulty.name);

      //  User Property Analytics
      await _analytics.setUserProperty(
        name: 'shoot_difficulty',
        value: difficulty.name,
      );

      print(' Difficulté SHOOT: ${difficulty.displayName} (Analytics OK)');
    } catch (e) {
      print(' Erreur setShootDifficulty: $e');
    }
  }

  //  Obtenir la configuration complète du mode SHOOT
  Future<Map<String, dynamic>> getShootConfig() async {
    final favoriteTheme = await getFavoriteTheme();
    final maxQuestions = await getShootMaxQuestions();
    final difficulty = await getShootDifficulty();

    return {
      'themeId': favoriteTheme?['id'],
      'themeName': favoriteTheme?['name'] ?? 'Aléatoire',
      'maxQuestions': maxQuestions,
      'difficulty': difficulty,
      'difficultyName': difficulty.displayName,
      'hasTheme': favoriteTheme != null,
    };
  }

  //  Logger le lancement du mode SHOOT avec toutes les infos
  Future<void> logShootModeStarted({
    required String themeId,
    required String themeName,
    required int questionCount,
    required QuestionDifficulty difficulty,
  }) async {
    await _analytics.logEvent(
      name: 'shoot_mode_started',
      parameters: {
        'theme_id': themeId,
        'theme_name': themeName,
        'question_count': questionCount,
        'difficulty': difficulty.name,
        'difficulty_display': difficulty.displayName,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
    
    print('⚡ Mode SHOOT lancé: $themeName ($questionCount questions, ${difficulty.displayName})');
  }

  //  Effacer les préférences et Analytics
  Future<void> clearPreferences() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_keyFavoriteThemeId);
      await prefs.remove(_keyFavoriteThemeName);
      await prefs.remove(_keyShootMaxQuestions);
      await prefs.remove(_keyShootDifficulty);

      // Effacer les User Properties Analytics (en utilisant une chaîne vide)
      await _analytics.setUserProperty(name: 'shoot_favorite_theme', value: '');
      await _analytics.setUserProperty(name: 'shoot_favorite_theme_id', value: '');
      await _analytics.setUserProperty(name: 'shoot_max_questions', value: '');
      await _analytics.setUserProperty(name: 'shoot_difficulty', value: '');
      
      print(' Préférences effacées (local + Analytics)');
    } catch (e) {
      print(' Erreur clearPreferences: $e');
    }
  }

  //  Synchroniser toutes les préférences avec Analytics
  Future<void> syncAllPreferencesWithAnalytics() async {
    try {
      final config = await getShootConfig();
      
      if (config['hasTheme']) {
        await _analytics.setUserProperty(
          name: 'shoot_favorite_theme',
          value: config['themeName'],
        );
        await _analytics.setUserProperty(
          name: 'shoot_favorite_theme_id',
          value: config['themeId'],
        );
      }
      
      await _analytics.setUserProperty(
        name: 'shoot_max_questions',
        value: config['maxQuestions'].toString(),
      );
      
      final difficulty = config['difficulty'] as QuestionDifficulty;
      await _analytics.setUserProperty(
        name: 'shoot_difficulty',
        value: difficulty.name,
      );
      
      print(' Toutes les préférences synchronisées avec Analytics');
    } catch (e) {
      print(' Erreur syncAllPreferencesWithAnalytics: $e');
    }
  }
}