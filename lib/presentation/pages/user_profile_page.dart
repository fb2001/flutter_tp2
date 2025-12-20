import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/user_service.dart';
import '../../data/services/analytics_service.dart';

class UserProfilePage extends StatefulWidget {
  const UserProfilePage({super.key});

  @override
  State<UserProfilePage> createState() => _UserProfilePageState();
}

class _UserProfilePageState extends State<UserProfilePage> {
  final StorageService _storageService = StorageService();
  final UserService _userService = UserService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AnalyticsService _analyticsService = AnalyticsService();
  
  bool _isUploading = false;
  String? _avatarUrl;
  Map<String, dynamic>? _userData;

  @override
  void initState() {
    super.initState();
    _analyticsService.logScreenView(
    screenName: 'UserProfilePage',
    screenClass: 'UserProfile',    
  );
    _loadUserData();
  }

  // Chargement avec cache
  Future<void> _loadUserData() async {
    try {
      // Charger depuis le cache (instantané)
      final userData = await _userService.getUserData();
      
      if (userData != null && mounted) {
        setState(() {
          _userData = userData;
          _avatarUrl = userData['photoURL'];
        });
        print(' Données chargées depuis le cache');
      }
      
      // Rafraîchir en arrière-plan si nécessaire
      _refreshInBackground();
      
    } catch (e) {
      print(' Erreur chargement profil: $e');
    }
  }

  /// Rafraîchissement silencieux en arrière-plan
  Future<void> _refreshInBackground() async {
    try {
      final userData = await _userService.getUserData(forceRefresh: true);
      
      if (userData != null && mounted) {
        setState(() {
          _userData = userData;
          _avatarUrl = userData['photoURL'];
        });
      }
    } catch (e) {
      print(' Erreur rafraîchissement: $e');
      // Pas grave, on garde les données du cache
    }
  }

  Future<void> _pickAndUploadAvatar() async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (pickedFile == null) {
        print('Aucune image sélectionnée');
        return;
      }

      setState(() => _isUploading = true);
      print(' Upload de l\'avatar...');

      final file = File(pickedFile.path);
      final downloadUrl = await _storageService.uploadAvatar(user.uid, file);

      if (downloadUrl != null) {
        // Utiliser UserService pour mettre à jour
        final success = await _userService.updateAvatar(downloadUrl);

        if (success) {
          setState(() => _avatarUrl = downloadUrl);
          print(' Avatar mis à jour avec succès');
          await _analyticsService.logAvatarUploaded();
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(' Avatar mis à jour avec succès !'),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        } else {
          throw Exception('Échec de la mise à jour');
        }
      } else {
        throw Exception('Échec de l\'upload');
      }
    } catch (e) {
      print(' Erreur upload avatar: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de l\'upload: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Profil'),
        elevation: 0,
        actions: [
          //  Bouton rafraîchir
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Rafraîchir',
            onPressed: () async {
              _userService.clearCache();
              await _loadUserData();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(' Profil rafraîchi'),
                    duration: Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
          ),
        ],
      ),
      body: _userData == null
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async {
                _userService.clearCache();
                await _loadUserData();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    // Header avec dégradé bordeaux
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF7B1B1B), Color(0xFF4E0E0E)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Avatar avec bouton de modification
                          Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 4),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      blurRadius: 10,
                                      offset: const Offset(0, 5),
                                    ),
                                  ],
                                ),
                                child: CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Colors.white,
                                  backgroundImage: _avatarUrl != null
                                      ? NetworkImage(_avatarUrl!)
                                      : null,
                                  child: _avatarUrl == null
                                      ? const Icon(
                                          Icons.person,
                                          size: 60,
                                          color: Colors.grey,
                                        )
                                      : null,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Material(
                                  color: Colors.white,
                                  shape: const CircleBorder(),
                                  elevation: 4,
                                  child: InkWell(
                                    onTap: _isUploading ? null : _pickAndUploadAvatar,
                                    customBorder: const CircleBorder(),
                                    child: Container(
                                      padding: const EdgeInsets.all(8),
                                      child: _isUploading
                                          ? const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: Color(0xFF7B1B1B),
                                              ),
                                            )
                                          : const Icon(
                                              Icons.camera_alt,
                                              size: 20,
                                              color: Color(0xFF7B1B1B),
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Nom complet
                          Text(
                            _userData?['displayName'] ?? user?.displayName ?? 'Utilisateur',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          // Email
                          Text(
                            user?.email ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Section Informations personnelles
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Informations personnelles',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          _buildInfoCard(
                            icon: Icons.person,
                            label: 'Prénom',
                            value: _userData?['firstName'] ?? '-',
                          ),
                          _buildInfoCard(
                            icon: Icons.person_outline,
                            label: 'Nom',
                            value: _userData?['lastName'] ?? '-',
                          ),
                          _buildInfoCard(
                            icon: Icons.phone,
                            label: 'Téléphone',
                            value: _userData?['phone'] ?? '-',
                          ),
                          _buildInfoCard(
                            icon: Icons.cake,
                            label: 'Âge',
                            value: '${_userData?['age'] ?? 0} ans',
                          ),
                          _buildInfoCard(
                            icon: Icons.calendar_today,
                            label: 'Membre depuis',
                            value: _formatDate(_userData?['createdAt']),
                          ),
                          
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6ECEC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: const Color(0xFF7B1B1B), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2C3E50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp == null) return '-';
    try {
      final date = (timestamp as Timestamp).toDate();
      return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
    } catch (e) {
      return '-';
    }
  }
}