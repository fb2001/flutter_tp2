import 'package:firebase_analytics/firebase_analytics.dart';

class AnalyticsService {
  static final AnalyticsService _instance = AnalyticsService._internal();
  factory AnalyticsService() => _instance;
  AnalyticsService._internal();

  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  /// Obtenir l'observer pour la navigation
  FirebaseAnalyticsObserver getAnalyticsObserver() {
    return FirebaseAnalyticsObserver(analytics: _analytics);
  }

  ///     Écran visité - CORRIGÉ avec meilleur logging
  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    try {
      // Nettoyer le nom de l'écran pour éviter les caractères spéciaux
      final cleanScreenName = _cleanString(screenName);
      final cleanScreenClass = screenClass != null ? _cleanString(screenClass) : cleanScreenName;
      
      await _analytics.logScreenView(
        screenName: cleanScreenName,
        screenClass: cleanScreenClass,
      );
      
      //     Log supplémentaire pour vérifier
      await _analytics.logEvent(
        name: 'screen_view',
        parameters: {
          'screen_name': cleanScreenName,
          'screen_class': cleanScreenClass,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      
      print('    Analytics: Screen viewed - $cleanScreenName (class: $cleanScreenClass)');
    } catch (e) {
      print('   Erreur Analytics logScreenView: $e');
    }
  }

  /// 🧹 Nettoyer les chaînes de caractères encodés
  String _cleanString(String input) {
    return input
        .replaceAll('Ã©', 'e')
        .replaceAll('Ã¨', 'e')
        .replaceAll('Ãª', 'e')
        .replaceAll('Ã ', 'a')
        .replaceAll('Ã¢', 'a')
        .replaceAll('Ã®', 'i')
        .replaceAll('Ã´', 'o')
        .replaceAll('Ã»', 'u')
        .replaceAll('Ã§', 'c')
        .trim();
  }

  /// Connexion utilisateur
  Future<void> logLogin({required String method}) async {
    try {
      await _analytics.logLogin(loginMethod: method);
      print('    Analytics: Login - $method');
    } catch (e) {
      print('   Erreur Analytics logLogin: $e');
    }
  }

  /// Inscription utilisateur
  Future<void> logSignUp({required String method}) async {
    try {
      await _analytics.logSignUp(signUpMethod: method);
      print('    Analytics: Sign Up - $method');
    } catch (e) {
      print('   Erreur Analytics logSignUp: $e');
    }
  }

  /// Quiz démarré
  Future<void> logQuizStarted({
    required String themeId,
    required String themeName,
    required int questionCount,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'quiz_started',
        parameters: {
          'theme_id': themeId,
          'theme_name': _cleanString(themeName),
          'question_count': questionCount,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Quiz started - $themeName');
    } catch (e) {
      print('   Erreur Analytics logQuizStarted: $e');
    }
  }

  /// Quiz terminé avec score
  Future<void> logQuizCompleted({
    required String themeId,
    required String themeName,
    required int score,
    required int totalQuestions,
    required double percentage,
    required Duration duration,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'quiz_completed',
        parameters: {
          'theme_id': themeId,
          'theme_name': _cleanString(themeName),
          'score': score,
          'total_questions': totalQuestions,
          'percentage': percentage.toStringAsFixed(1),
          'duration_seconds': duration.inSeconds,
          'is_victory': percentage >= 50 ? 'yes' : 'no',
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Quiz completed - Score: $score/$totalQuestions (${percentage.toStringAsFixed(1)}%)');
    } catch (e) {
      print('   Erreur Analytics logQuizCompleted: $e');
    }
  }

  /// Réponse à une question
  Future<void> logQuestionAnswered({
    required String questionId,
    required bool isCorrect,
    required int questionNumber,
    required String themeId,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'question_answered',
        parameters: {
          'question_id': questionId,
          'is_correct': isCorrect ? 'yes' : 'no',
          'question_number': questionNumber,
          'theme_id': themeId,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Question answered - ${isCorrect ? "correcte" : "incorrecte"}');
    } catch (e) {
      print('   Erreur Analytics logQuestionAnswered: $e');
    }
  }

  /// Question ajoutée
  Future<void> logQuestionAdded({
    required String themeId,
    required String themeName,
    bool hasImage = false,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'question_added',
        parameters: {
          'theme_id': themeId,
          'theme_name': _cleanString(themeName),
          'has_image': hasImage ? 'yes' : 'no',
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Question added - $themeName');
    } catch (e) {
      print('   Erreur Analytics logQuestionAdded: $e');
    }
  }

  /// Thème créé
  Future<void> logThemeCreated({
    required String themeName,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'theme_created',
        parameters: {
          'theme_name': _cleanString(themeName),
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Theme created - $themeName');
    } catch (e) {
      print('   Erreur Analytics logThemeCreated: $e');
    }
  }

  /// Thème sélectionné
  Future<void> logThemeSelected({
    required String themeId,
    required String themeName,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'theme_selected',
        parameters: {
          'theme_id': themeId,
          'theme_name': _cleanString(themeName),
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Theme selected - $themeName');
    } catch (e) {
      print('   Erreur Analytics logThemeSelected: $e');
    }
  }

  /// Son uploadé
  Future<void> logSoundUploaded({
    required String soundType,
  }) async {
    try {
      await _analytics.logEvent(
        name: 'sound_uploaded',
        parameters: {
          'sound_type': soundType,
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Sound uploaded - $soundType');
    } catch (e) {
      print('   Erreur Analytics logSoundUploaded: $e');
    }
  }

  /// Avatar uploadé
  Future<void> logAvatarUploaded() async {
    try {
      await _analytics.logEvent(
        name: 'avatar_uploaded',
        parameters: {
          'timestamp': DateTime.now().toIso8601String(),
        },
      );
      print('    Analytics: Avatar uploaded');
    } catch (e) {
      print('   Erreur Analytics logAvatarUploaded: $e');
    }
  }

  ///     Activer la collecte analytics (IMPORTANT pour le debug)
  Future<void> enableAnalytics() async {
    try {
      await _analytics.setAnalyticsCollectionEnabled(true);
      print('    Analytics collection enabled');
    } catch (e) {
      print('   Erreur enableAnalytics: $e');
    }
  }

  ///     Log d'événement personnalisé
  Future<void> logEvent({
  required String name,
  Map<String, Object>? parameters,
}) async {
  try {
    await _analytics.logEvent(
      name: name,
      parameters: parameters == null
          ? null
          : Map<String, Object>.from(parameters),
    );
    print('    Analytics: Custom event - $name');
  } catch (e) {
    print('   Erreur Analytics logEvent: $e');
  }
}


  /// Définir l'ID utilisateur
  Future<void> setUserId(String userId) async {
    try {
      await _analytics.setUserId(id: userId);
      print('    Analytics: User ID set - $userId');
    } catch (e) {
      print('   Erreur Analytics setUserId: $e');
    }
  }

  /// Définir une propriété utilisateur
  Future<void> setUserProperty({
    required String name,
    required String value,
  }) async {
    try {
      await _analytics.setUserProperty(name: name, value: value);
      print('    Analytics: User property set - $name: $value');
    } catch (e) {
      print('   Erreur Analytics setUserProperty: $e');
    }
  }

  /// Effacer l'ID utilisateur (lors de la déconnexion)
  Future<void> clearUserId() async {
    try {
      await _analytics.setUserId(id: null);
      print('    Analytics: User ID cleared');
    } catch (e) {
      print('   Erreur Analytics clearUserId: $e');
    }
  }
}