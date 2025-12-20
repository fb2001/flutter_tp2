import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';
import 'theme_service.dart';

class QuizService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'questions';
  final ThemeService _themeService = ThemeService();

  //  Récupérer questions par thème avec difficulté optionnelle
  // CORRIGÉ : Filtre en mémoire pour éviter l'erreur d'index Firestore
  Future<List<Question>> getQuestionsByTheme(
    String themeId, {
    QuestionDifficulty? difficulty,
    int? maxQuestions,
  }) async {
    try {
      print(' Recherche questions pour thème: $themeId${difficulty != null ? " (difficulté: ${difficulty.name})" : ""}');
      
      //  Requête simple : seulement themeId (pas besoin d'index)
      Query query = _firestore
          .collection(_collection)
          .where('themeId', isEqualTo: themeId);

      final snapshot = await query.get();

      //  Filtrer et trier EN MÉMOIRE (pas besoin d'index Firestore)
      var questions = snapshot.docs
          .map((doc) => Question.fromFirestore(doc.data() as Map<String, dynamic>, doc.id))
          .toList();

      // Filtrer par difficulté si spécifiée
      if (difficulty != null) {
        questions = questions.where((q) => q.difficulty == difficulty).toList();
      }

      // Trier par ordre
      questions.sort((a, b) => a.order.compareTo(b.order));

      // Si pas assez de questions avec la difficulté demandée, élargir la recherche
      if (questions.isEmpty && difficulty != null) {
        print('⚠️ Aucune question trouvée pour la difficulté ${difficulty.name}, recherche élargie...');
        return getQuestionsByTheme(themeId, maxQuestions: maxQuestions);
      }

      // Mélanger et limiter si nécessaire
      if (maxQuestions != null && questions.length > maxQuestions) {
        questions.shuffle();
        questions = questions.take(maxQuestions).toList();
      }

      print(' ${questions.length} questions trouvées pour $themeId');
      return questions;
    } catch (e) {
      print(' Erreur getQuestionsByTheme: $e');
      return [];
    }
  }

  //  Compter les questions disponibles pour un thème/difficulté
  // CORRIGÉ : Compte en mémoire pour éviter l'index
  Future<int> countQuestions(String themeId, {QuestionDifficulty? difficulty}) async {
    try {
      // Requête simple sans index
      final snapshot = await _firestore
          .collection(_collection)
          .where('themeId', isEqualTo: themeId)
          .get();

      if (difficulty == null) {
        return snapshot.docs.length;
      }

      // Filtrer par difficulté en mémoire
      final count = snapshot.docs.where((doc) {
        final data = doc.data();
        return data['difficulty'] == difficulty.name;
      }).length;

      return count;
    } catch (e) {
      print(' Erreur countQuestions: $e');
      return 0;
    }
  }

  // Obtenir les statistiques de questions par difficulté
  Future<Map<QuestionDifficulty, int>> getQuestionStats(String themeId) async {
    try {
      final Map<QuestionDifficulty, int> stats = {};
      
      for (var difficulty in QuestionDifficulty.values) {
        final count = await countQuestions(themeId, difficulty: difficulty);
        stats[difficulty] = count;
      }
      
      return stats;
    } catch (e) {
      print(' Erreur getQuestionStats: $e');
      return {};
    }
  }

  // Récupérer toutes les questions
  Future<List<Question>> getQuestions() async {
    try {
      print('📋 Récupération de toutes les questions');
      
      final snapshot = await _firestore
          .collection(_collection)
          .get();

      var questions = snapshot.docs
          .map((doc) => Question.fromFirestore(doc.data(), doc.id))
          .toList();

      // Trier en mémoire
      questions.sort((a, b) => a.order.compareTo(b.order));

      print(' ${questions.length} questions trouvées');
      return questions;
    } catch (e) {
      print(' Erreur getQuestions: $e');
      return [];
    }
  }

  // Ajouter une question ET mettre à jour automatiquement le compteur
  Future<String?> addQuestion(Question question) async {
    try {
      print(' Ajout question: ${question.text}');
      
      final docRef = await _firestore
          .collection(_collection)
          .add(question.toFirestore());

      print(' Question ajoutée avec ID: ${docRef.id}');
      
      await _themeService.updateQuestionCount(question.themeId);
      
      return docRef.id;
    } catch (e) {
      print(' Erreur ajout question: $e');
      return null;
    }
  }

  // Supprimer une question ET mettre à jour automatiquement le compteur
  Future<bool> deleteQuestion(String questionId, String themeId) async {
    try {
      print('🗑️ Suppression question: $questionId');
      
      await _firestore.collection(_collection).doc(questionId).delete();
      
      print(' Question supprimée');
      
      await _themeService.updateQuestionCount(themeId);
      
      return true;
    } catch (e) {
      print(' Erreur suppression question: $e');
      return false;
    }
  }

  // Mettre à jour la difficulté d'une question existante
  Future<bool> updateQuestionDifficulty(String questionId, QuestionDifficulty difficulty) async {
    try {
      await _firestore.collection(_collection).doc(questionId).update({
        'difficulty': difficulty.name,
      });
      
      print(' Difficulté mise à jour: ${difficulty.name}');
      return true;
    } catch (e) {
      print(' Erreur updateQuestionDifficulty: $e');
      return false;
    }
  }

  // Initialiser les questions par défaut avec difficulté
  Future<void> initializeDefaultQuestions() async {
    print(' Vérification questions existantes...');

    final existing = await _firestore.collection(_collection).limit(1).get();
    if (existing.docs.isNotEmpty) {
      print(' Questions déjà initialisées');
      return;
    }

    print(' Initialisation des questions par défaut...');

    final themesSnapshot = await _firestore
        .collection('themes')
        .orderBy('name')
        .get();

    if (themesSnapshot.docs.isEmpty) {
      print(' Aucun thème trouvé ! Créez d\'abord les thèmes.');
      return;
    }

    Map<String, String> themeIds = {};
    for (var doc in themesSnapshot.docs) {
      final name = doc.data()['name'] as String;
      themeIds[name] = doc.id;
    }

    final batch = _firestore.batch();

    // Géographie avec difficulté variée
    if (themeIds.containsKey('Géographie')) {
      _addBatchQuestions(batch, themeId: themeIds['Géographie']!, questions: [
        _q('Le Canada possède plus de lacs que tout autre pays', true, 1, QuestionDifficulty.easy),
        _q('Le Japon se situe en Europe', false, 2, QuestionDifficulty.easy),
        _q('Le Mont Everest est situé entre le Népal et le Tibet', true, 3, QuestionDifficulty.medium),
        _q('L\'Australie est plus grande que le Brésil', false, 4, QuestionDifficulty.medium),
        _q('Le lac Baïkal est le plus profond du monde', true, 5, QuestionDifficulty.hard),
      ]);
    }

    // Sciences avec difficulté variée
    if (themeIds.containsKey('Sciences')) {
      _addBatchQuestions(batch, themeId: themeIds['Sciences']!, questions: [
        _q('L\'eau bout à 100°C au niveau de la mer', true, 1, QuestionDifficulty.easy),
        _q('Les humains ont trois poumons', false, 2, QuestionDifficulty.easy),
        _q('La Terre tourne autour du Soleil', true, 3, QuestionDifficulty.easy),
        _q('La vitesse de la lumière est d\'environ 300 000 km/s', true, 4, QuestionDifficulty.medium),
        _q('Le diamant est composé de carbone pur', true, 5, QuestionDifficulty.hard),
      ]);
    }

    // Histoire avec difficulté variée
    if (themeIds.containsKey('Histoire')) {
      _addBatchQuestions(batch, themeId: themeIds['Histoire']!, questions: [
        _q('Napoléon était empereur de France', true, 1, QuestionDifficulty.easy),
        _q('La Seconde Guerre mondiale a commencé en 1914', false, 2, QuestionDifficulty.easy),
        _q('Les pyramides ont été construites en Égypte', true, 3, QuestionDifficulty.easy),
        _q('La guerre de Cent Ans a duré exactement 100 ans', false, 4, QuestionDifficulty.medium),
        _q('Le traité de Westphalie a été signé en 1648', true, 5, QuestionDifficulty.hard),
      ]);
    }

    await batch.commit();

    print(' Questions par défaut créées avec difficulté');
    
    for (var themeId in themeIds.values) {
      await _themeService.updateQuestionCount(themeId);
    }
    
    print(' Compteurs synchronisés');
  }

  void _addBatchQuestions(
    WriteBatch batch, {
    required String themeId,
    required List<Map<String, dynamic>> questions,
  }) {
    for (final q in questions) {
      final ref = _firestore.collection(_collection).doc();
      batch.set(ref, {
        ...q,
        'themeId': themeId,
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }

  Map<String, dynamic> _q(String text, bool answer, int order, QuestionDifficulty difficulty) {
    return {
      'text': text,
      'answer': answer,
      'order': order,
      'difficulty': difficulty.name,
    };
  }
}