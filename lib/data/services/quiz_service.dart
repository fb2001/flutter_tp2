import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';

class QuizService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'questions';

Future<List<Question>> getQuestionsByTheme(String themeId) async {
  try {
    final snapshot = await _firestore
        .collection(_collectionName)
        .where('themeId', isEqualTo: themeId)
        .orderBy('order', descending: false)
        .get();

    return snapshot.docs
        .map((doc) => Question.fromFirestore(doc.data(), doc.id))
        .toList();
  } catch (e) {
    print(' Erreur chargement questions: $e');
    return [];
  }
}
  Future<List<Question>> getQuestions() async {
    try {
      print(' Chargement des questions depuis Firestore...');
      
      final snapshot = await _firestore
          .collection(_collectionName)
          .orderBy('order', descending: false)
          .get();

      print(' ${snapshot.docs.length} questions chargées');

      return snapshot.docs
          .map((doc) => Question.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print(' Erreur lors du chargement des questions: $e');
      return [];
    }
  }

  Future<void> initializeDefaultQuestions() async {
    try {
      print(' Vérification des questions existantes...');
      
      final existingQuestions = await _firestore.collection(_collectionName).get();
      
      if (existingQuestions.docs.isEmpty) {
        print('📝 Initialisation des questions par défaut...');
        
        final questions = [
          {
            'text': 'La France est le plus grand pays du monde',
            'answer': false,
            'imagePath': 'assets/images/france.png',
            'order': 1,
          },
          {
            'text': 'Le Canada est connu pour ses lacs et ses forêts',
            'answer': true,
            'imagePath': 'assets/images/canada.png',
            'order': 2,
          },
          {
            'text': 'Le Japon est situé en Europe',
            'answer': false,
            'imagePath': 'assets/images/japan.png',
            'order': 3,
          },
          {
            'text': 'La Chine a plus de 1 milliard d\'habitants',
            'answer': true,
            'imagePath': 'assets/images/china.png',
            'order': 4,
          },
          {
            'text': 'L\'Égypte se trouve en Amérique du Sud',
            'answer': false,
            'imagePath': 'assets/images/egypt.png',
            'order': 5,
          },
        ];

        for (var question in questions) {
          await _firestore.collection(_collectionName).add(question);
          print('  ✓ Question ajoutée: ${question['text']}');
        }
        
        print(' ${questions.length} questions initialisées avec succès!');
      } else {
        print(' ${existingQuestions.docs.length} questions déjà présentes dans Firestore');
      }
    } catch (e) {
      print(' Erreur lors de l\'initialisation: $e');
    }
  }
}
