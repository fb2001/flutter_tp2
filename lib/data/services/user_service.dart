import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  //  Cache des données utilisateur
  Map<String, dynamic>? _cachedUserData;
  String? _cachedAvatarUrl;
  DateTime? _lastFetch;
  
  // Durée de validité du cache (5 minutes)
  static const Duration _cacheDuration = Duration(minutes: 5);

  /// Récupérer les données utilisateur (avec cache)
  Future<Map<String, dynamic>?> getUserData({bool forceRefresh = false}) async {
    final user = _auth.currentUser;
    if (user == null) return null;

    // Vérifier si le cache est encore valide
    if (!forceRefresh && 
        _cachedUserData != null && 
        _lastFetch != null &&
        DateTime.now().difference(_lastFetch!) < _cacheDuration) {
      print(' Données chargées depuis le cache');
      return _cachedUserData;
    }

    // Charger depuis Firestore
    try {
      print(' Chargement des données utilisateur depuis Firestore...');
      final doc = await _firestore.collection('users').doc(user.uid).get();
      
      if (doc.exists) {
        _cachedUserData = doc.data();
        _cachedAvatarUrl = _cachedUserData?['photoURL'];
        _lastFetch = DateTime.now();
        print(' Données utilisateur chargées et mises en cache');
        return _cachedUserData;
      }
      return null;
    } catch (e) {
      print(' Erreur chargement profil: $e');
      return _cachedUserData; // Retourner le cache en cas d'erreur
    }
  }

  /// Récupérer l'URL de l'avatar (avec cache)
  Future<String?> getAvatarUrl({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedAvatarUrl != null) {
      return _cachedAvatarUrl;
    }

    final userData = await getUserData(forceRefresh: forceRefresh);
    _cachedAvatarUrl = userData?['photoURL'];
    return _cachedAvatarUrl;
  }

  /// Mettre à jour l'avatar (et invalider le cache)
  Future<bool> updateAvatar(String downloadUrl) async {
    final user = _auth.currentUser;
    if (user == null) return false;

    try {
      // Mettre à jour Firestore
      await _firestore.collection('users').doc(user.uid).update({
        'photoURL': downloadUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // Mettre à jour Firebase Auth
      await user.updatePhotoURL(downloadUrl);

      // Mettre à jour le cache
      if (_cachedUserData != null) {
        _cachedUserData!['photoURL'] = downloadUrl;
      }
      _cachedAvatarUrl = downloadUrl;

      print(' Avatar mis à jour');
      return true;
    } catch (e) {
      print(' Erreur mise à jour avatar: $e');
      return false;
    }
  }

  /// Invalider le cache (force le rechargement)
  void clearCache() {
    _cachedUserData = null;
    _cachedAvatarUrl = null;
    _lastFetch = null;
    print('Cache vidé');
  }

  /// Précharger les données utilisateur (appel au démarrage de l'app)
  Future<void> preloadUserData() async {
    await getUserData(forceRefresh: true);
  }
}