import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';
import 'theme_service.dart';

class QuizService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'questions';
  final ThemeService _themeService = ThemeService();

  /// Récupérer questions par thème
  Future<List<Question>> getQuestionsByTheme(String themeId) async {
    try {
      print('🔍 Recherche questions pour thème: $themeId');
      
      final snapshot = await _firestore
          .collection('questions')
          .where('themeId', isEqualTo: themeId)
          .orderBy('order')
          .get();

      final questions = snapshot.docs
          .map((doc) => Question.fromFirestore(doc.data(), doc.id))
          .toList();

      print(' ${questions.length} questions trouvées pour $themeId');
      return questions;
    } catch (e) {
      print(' Erreur getQuestionsByTheme: $e');
      return [];
    }
  }

  /// Récupérer toutes les questions
  Future<List<Question>> getQuestions() async {
    try {
      print(' Récupération de toutes les questions');
      
      final snapshot = await _firestore
          .collection('questions')
          .orderBy('order')
          .get();

      final questions = snapshot.docs
          .map((doc) => Question.fromFirestore(doc.data(), doc.id))
          .toList();

      print(' ${questions.length} questions trouvées');
      return questions;
    } catch (e) {
      print(' Erreur getQuestions: $e');
      return [];
    }
  }

  ///  Ajouter une question ET mettre à jour automatiquement le compteur
  Future<String?> addQuestion(Question question) async {
    try {
      print('📝 Ajout question: ${question.text}');
      
      final docRef = await _firestore
          .collection(_collection)
          .add(question.toFirestore());

      print(' Question ajoutée avec ID: ${docRef.id}');
      
      //  AUTO-SYNC : Mettre à jour le compteur du thème
      await _themeService.updateQuestionCount(question.themeId);
      
      return docRef.id;
    } catch (e) {
      print(' Erreur ajout question: $e');
      return null;
    }
  }

  ///  Supprimer une question ET mettre à jour automatiquement le compteur
  Future<bool> deleteQuestion(String questionId, String themeId) async {
    try {
      print('🗑️ Suppression question: $questionId');
      
      await _firestore.collection(_collection).doc(questionId).delete();
      
      print(' Question supprimée');
      
      //  AUTO-SYNC : Mettre à jour le compteur du thème
      await _themeService.updateQuestionCount(themeId);
      
      return true;
    } catch (e) {
      print(' Erreur suppression question: $e');
      return false;
    }
  }

  /// Initialiser les questions par défaut (si besoin)
  Future<void> initializeDefaultQuestions() async {
    print(' Vérification questions existantes...');

    final existing = await _firestore.collection(_collection).limit(1).get();
    if (existing.docs.isNotEmpty) {
      print(' Questions déjà initialisées');
      return;
    }

    print(' Initialisation des questions par défaut...');

    // Récupérer les IDs réels des thèmes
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

    // Géographie
    if (themeIds.containsKey('Géographie')) {
      _addBatchQuestions(batch, themeId: themeIds['Géographie']!, questions: [
        _q('La France est le plus grand pays du monde', false, 1),
        _q('Le Canada possède plus de lacs que tout autre pays', true, 2),
        _q('Le Japon se situe en Europe', false, 3),
      ]);
    }

    // Sciences
    if (themeIds.containsKey('Sciences')) {
      _addBatchQuestions(batch, themeId: themeIds['Sciences']!, questions: [
        _q('L\'eau bout à 100°C au niveau de la mer', true, 1),
        _q('Les humains ont trois poumons', false, 2),
        _q('La Terre tourne autour du Soleil', true, 3),
      ]);
    }

    // Histoire
    if (themeIds.containsKey('Histoire')) {
      _addBatchQuestions(batch, themeId: themeIds['Histoire']!, questions: [
        _q('Napoléon était empereur de France', true, 1),
        _q('La Seconde Guerre mondiale a commencé en 1914', false, 2),
        _q('Les pyramides ont été construites en Égypte', true, 3),
      ]);
    }

    // Culture Générale
    if (themeIds.containsKey('Culture Générale')) {
      _addBatchQuestions(batch, themeId: themeIds['Culture Générale']!, questions: [
        _q('Shakespeare était un écrivain', true, 1),
        _q('Le piano a 6 touches', false, 2),
        _q('Le cinéma est né au XIXe siècle', true, 3),
      ]);
    }

    await batch.commit();

    print(' Questions par défaut créées');
    
    //  AUTO-SYNC : Mettre à jour tous les compteurs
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

  Map<String, dynamic> _q(String text, bool answer, int order) {
    return {
      'text': text,
      'answer': answer,
      'order': order,
    };
  }
}