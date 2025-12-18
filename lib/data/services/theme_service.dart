import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tp2_flutter/data/models/theme.dart';

class ThemeService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collectionName = 'themes';

  /// Récupérer toutes les thématiques
  Future<List<QuizTheme>> getThemes() async {
    try {
      print(' Chargement des thématiques...');
      
      final snapshot = await _firestore
          .collection(_collectionName)
          .orderBy('name')
          .get();

      print(' ${snapshot.docs.length} thématiques chargées');

      return snapshot.docs
          .map((doc) => QuizTheme.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      print(' Erreur chargement thématiques: $e');
      return [];
    }
  }

  /// Ajouter une nouvelle thématique
  Future<String?> addTheme(QuizTheme theme) async {
    try {
      print(' Ajout de la thématique: ${theme.name}');
      
      final docRef = await _firestore
          .collection(_collectionName)
          .add(theme.toFirestore());

      print(' Thématique ajoutée avec ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      print(' Erreur ajout thématique: $e');
      return null;
    }
  }

  /// Mettre à jour le nombre de questions d'une thématique
  Future<void> updateQuestionCount(String themeId) async {
    try {
      // Compter les questions de cette thématique
      final questionsSnapshot = await _firestore
          .collection('questions')
          .where('themeId', isEqualTo: themeId)
          .get();

      // Mettre à jour le compteur
      await _firestore
          .collection(_collectionName)
          .doc(themeId)
          .update({'questionCount': questionsSnapshot.docs.length});

      print(' Compteur mis à jour: ${questionsSnapshot.docs.length} questions');
    } catch (e) {
      print(' Erreur mise à jour compteur: $e');
    }
  }

  /// Supprimer une thématique (avec ses questions)
  Future<bool> deleteTheme(String themeId) async {
    try {
      print('🗑️ Suppression de la thématique: $themeId');
      
      // Supprimer d'abord toutes les questions de cette thématique
      final questionsSnapshot = await _firestore
          .collection('questions')
          .where('themeId', isEqualTo: themeId)
          .get();

      for (var doc in questionsSnapshot.docs) {
        await doc.reference.delete();
      }

      // Puis supprimer la thématique
      await _firestore.collection(_collectionName).doc(themeId).delete();

      print(' Thématique et questions supprimées');
      return true;
    } catch (e) {
      print(' Erreur suppression thématique: $e');
      return false;
    }
  }

  /// Initialiser les thématiques par défaut
  Future<void> initializeDefaultThemes() async {
    try {
      print(' Vérification des thématiques existantes...');
      
      final existingThemes = await _firestore.collection(_collectionName).get();
      
      if (existingThemes.docs.isEmpty) {
        print(' Initialisation des thématiques par défaut...');
        
        final themes = [
          {
            'name': 'Géographie',
            'description': 'Questions sur les pays, capitales et géographie mondiale',
            'iconPath': 'assets/icons/geography.png',
            'questionCount': 0,
            'createdAt': FieldValue.serverTimestamp(),
          },
          {
            'name': 'Histoire',
            'description': 'Questions sur les événements historiques',
            'iconPath': 'assets/icons/history.png',
            'questionCount': 0,
            'createdAt': FieldValue.serverTimestamp(),
          },
          {
            'name': 'Sciences',
            'description': 'Questions sur la biologie, physique et chimie',
            'iconPath': 'assets/icons/science.png',
            'questionCount': 0,
            'createdAt': FieldValue.serverTimestamp(),
          },
          {
            'name': 'Culture Générale',
            'description': 'Questions variées sur divers sujets',
            'iconPath': 'assets/icons/culture.png',
            'questionCount': 0,
            'createdAt': FieldValue.serverTimestamp(),
          },
        ];

        for (var theme in themes) {
          await _firestore.collection(_collectionName).add(theme);
          print('   Thématique ajoutée: ${theme['name']}');
        }
        
        print(' ${themes.length} thématiques initialisées');
      } else {
        print(' ${existingThemes.docs.length} thématiques déjà présentes');
      }
    } catch (e) {
      print(' Erreur initialisation thématiques: $e');
    }
  }
}