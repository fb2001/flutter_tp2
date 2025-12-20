import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/theme.dart';
import '../models/quizz_data_initi.dart';
class ThemeService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'themes';

  // Récupérer tous les thèmes
  Future<List<QuizTheme>> getThemes() async {
    try {
      print(' Récupération des thèmes...');
      
      final snapshot = await _firestore
          .collection(_collection)
          .orderBy('name')
          .get();

      final themes = snapshot.docs
          .map((doc) => QuizTheme.fromFirestore(doc.data(), doc.id))
          .toList();

      print(' ${themes.length} thèmes récupérés');
      return themes;
    } catch (e) {
      print(' Erreur getThemes: $e');
      return [];
    }
  }

  // Ajouter un nouveau thème
  Future<String?> addTheme(QuizTheme theme) async {
    try {
      print('📝 Ajout du thème: ${theme.name}');
      
      final docRef = await _firestore
          .collection(_collection)
          .add(theme.toFirestore());

      print(' Thème ajouté avec ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      print(' Erreur addTheme: $e');
      return null;
    }
  }

  // Supprimer un thème et toutes ses questions
  Future<bool> deleteTheme(String themeId) async {
    try {
      print(' Suppression du thème: $themeId');
      
      // Supprimer d'abord toutes les questions du thème
      final questionsSnapshot = await _firestore
          .collection('questions')
          .where('themeId', isEqualTo: themeId)
          .get();

      final batch = _firestore.batch();
      
      for (var doc in questionsSnapshot.docs) {
        batch.delete(doc.reference);
      }
      
      // Supprimer le thème
      batch.delete(_firestore.collection(_collection).doc(themeId));
      
      await batch.commit();
      
      print(' Thème et ${questionsSnapshot.docs.length} questions supprimés');
      return true;
    } catch (e) {
      print(' Erreur deleteTheme: $e');
      return false;
    }
  }

  // Mettre à jour le compteur de questions d'un thème
  Future<void> updateQuestionCount(String themeId) async {
    try {
      final questionsSnapshot = await _firestore
          .collection('questions')
          .where('themeId', isEqualTo: themeId)
          .get();

      final count = questionsSnapshot.docs.length;

      await _firestore.collection(_collection).doc(themeId).update({
        'questionCount': count,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      print(' Compteur du thème $themeId mis à jour: $count questions');
    } catch (e) {
      print(' Erreur updateQuestionCount: $e');
    }
  }

  // Initialiser les thèmes par défaut (5 thèmes)
  Future<void> initializeDefaultThemes() async {
    print('🔍 Vérification des thèmes existants...');

    final existing = await _firestore.collection(_collection).limit(1).get();
    if (existing.docs.isNotEmpty) {
      print(' Thèmes déjà initialisés');
      return;
    }

    print('🚀 Initialisation des thèmes par défaut...');

    final themes = [
      QuizTheme(
        id: '',
        name: 'Géographie',
        description: 'Pays, capitales, continents et merveilles du monde',
        iconPath: 'assets/icons/geography.png',
        questionCount: 0,
        createdAt: DateTime.now(),
      ),
      QuizTheme(
        id: '',
        name: 'Sciences',
        description: 'Physique, chimie, biologie et astronomie',
        iconPath: 'assets/icons/science.png',
        questionCount: 0,
        createdAt: DateTime.now(),
      ),
      QuizTheme(
        id: '',
        name: 'Histoire',
        description: 'Événements historiques, personnages et civilisations',
        iconPath: 'assets/icons/history.png',
        questionCount: 0,
        createdAt: DateTime.now(),
      ),
      QuizTheme(
        id: '',
        name: 'Culture Générale',
        description: 'Art, littérature, musique et cinéma',
        iconPath: 'assets/icons/culture.png',
        questionCount: 0,
        createdAt: DateTime.now(),
      ),
      QuizTheme(
        id: '',
        name: 'Sport',
        description: 'Football, tennis, Jeux Olympiques et records',
        iconPath: 'assets/icons/sport.png',
        questionCount: 0,
        createdAt: DateTime.now(),
      ),
    ];

    final batch = _firestore.batch();

    for (final theme in themes) {
      final ref = _firestore.collection(_collection).doc();
      batch.set(ref, theme.toFirestore());
    }

    await batch.commit();

    print(' ${themes.length} thèmes créés');

    // Initialiser les questions (230 questions au total)
    print(' Initialisation des questions...');
    final initializer = QuizDataInitializer();
    await initializer.initializeAllQuestions();

    // Mettre à jour les compteurs de questions
    print(' Mise à jour des compteurs...');
    final themesSnapshot = await _firestore.collection(_collection).get();
    for (var doc in themesSnapshot.docs) {
      await updateQuestionCount(doc.id);
    }

    print(' Initialisation complète terminée !');
  }

  // Obtenir un thème par son ID
  Future<QuizTheme?> getThemeById(String themeId) async {
    try {
      final doc = await _firestore.collection(_collection).doc(themeId).get();
      
      if (!doc.exists) return null;
      
      return QuizTheme.fromFirestore(doc.data()!, doc.id);
    } catch (e) {
      print(' Erreur getThemeById: $e');
      return null;
    }
  }

  // Mettre à jour un thème
  Future<bool> updateTheme(String themeId, Map<String, dynamic> data) async {
    try {
      await _firestore.collection(_collection).doc(themeId).update({
        ...data,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      
      print(' Thème $themeId mis à jour');
      return true;
    } catch (e) {
      print(' Erreur updateTheme: $e');
      return false;
    }
  }

  // Obtenir les statistiques globales
  Future<Map<String, dynamic>> getGlobalStats() async {
    try {
      final themesSnapshot = await _firestore.collection(_collection).get();
      final questionsSnapshot = await _firestore.collection('questions').get();

      return {
        'totalThemes': themesSnapshot.docs.length,
        'totalQuestions': questionsSnapshot.docs.length,
        'averageQuestionsPerTheme': 
            themesSnapshot.docs.isEmpty 
                ? 0 
                : (questionsSnapshot.docs.length / themesSnapshot.docs.length).round(),
      };
    } catch (e) {
      print(' Erreur getGlobalStats: $e');
      return {
        'totalThemes': 0,
        'totalQuestions': 0,
        'averageQuestionsPerTheme': 0,
      };
    }
  }
}