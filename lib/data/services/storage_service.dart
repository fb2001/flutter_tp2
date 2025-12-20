import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload avatar utilisateur
  Future<String?> uploadAvatar(String userId, File imageFile) async {
    try {
      print('📤 Upload avatar pour user: $userId');
      
      final ref = _storage.ref().child('avatars/$userId.jpg');
      
      // Définir les métadonnées pour optimiser le stockage
      final metadata = SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {'userId': userId},
      );
      
      final uploadTask = ref.putFile(imageFile, metadata);
      
      // Attendre la fin de l'upload
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      
      print(' Avatar uploadé: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      print(' Erreur upload avatar: $e');
      return null;
    }
  }

  Future<String?> uploadQuestionImage(String questionId, File imageFile) async {
    try {
      print(' Upload image question: $questionId');
      
      // Stocker dans le dossier questions/
      final ref = _storage.ref().child('questions/$questionId.jpg');
      
      final metadata = SettableMetadata(
        contentType: 'image/jpeg',
        customMetadata: {'questionId': questionId},
      );
      
      final uploadTask = ref.putFile(imageFile, metadata);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      
      print(' Image question uploadée: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      print(' Erreur upload image question: $e');
      return null;
    }
  }

  ///  Supprimer image de question
  Future<bool> deleteQuestionImage(String imageUrl) async {
    try {
      // Extraire le chemin depuis l'URL Firebase
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
      print(' Image question supprimée');
      return true;
    } catch (e) {
      print(' Erreur suppression image: $e');
      return false;
    }
  }


  /// Upload son (victoire/défaite)
  Future<String?> uploadSound(String soundName, File audioFile) async {
    try {
      print(' Upload son: $soundName');
      
      final ref = _storage.ref().child('sounds/$soundName');
      
      // Métadonnées pour fichiers audio
      final metadata = SettableMetadata(
        contentType: 'audio/mpeg',
        customMetadata: {'type': 'game_sound'},
      );
      
      final uploadTask = ref.putFile(audioFile, metadata);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      
      print(' Son uploadé: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      print(' Erreur upload son: $e');
      return null;
    }
  }

  /// Récupérer URL son victoire
  Future<String?> getVictorySoundUrl() async {
    try {
      final ref = _storage.ref().child('sounds/victory.wav');
      final url = await ref.getDownloadURL();
      print(' URL son victoire récupérée');
      return url;
    } catch (e) {
      print(' Son de victoire non trouvé: $e');
      return null;
    }
  }

  /// Récupérer URL son défaite
  Future<String?> getDefeatSoundUrl() async {
    try {
      final ref = _storage.ref().child('sounds/defeat.wav');
      final url = await ref.getDownloadURL();
      print(' URL son défaite récupérée');
      return url;
    } catch (e) {
      print(' Son de défaite non trouvé: $e');
      return null;
    }
  }

  /// Supprimer avatar
  Future<bool> deleteAvatar(String userId) async {
    try {
      final ref = _storage.ref().child('avatars/$userId.jpg');
      await ref.delete();
      print(' Avatar supprimé');
      return true;
    } catch (e) {
      print(' Erreur suppression avatar: $e');
      return false;
    }
  }

  /// Récupérer l'URL de l'avatar d'un utilisateur
  Future<String?> getAvatarUrl(String userId) async {
    try {
      final ref = _storage.ref().child('avatars/$userId.jpg');
      final url = await ref.getDownloadURL();
      return url;
    } catch (e) {
      print(' Avatar non trouvé pour user $userId');
      return null;
    }
  }

  /// Vérifier si un fichier existe
  Future<bool> fileExists(String path) async {
    try {
      final ref = _storage.ref().child(path);
      await ref.getDownloadURL();
      return true;
    } catch (e) {
      return false;
    }
  }
}