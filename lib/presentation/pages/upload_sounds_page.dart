import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../../data/services/Storage_Service.dart';
import '../../data/services/analytics_service.dart';

class UploadSoundsPage extends StatefulWidget {
  const UploadSoundsPage({super.key});

  @override
  State<UploadSoundsPage> createState() => _UploadSoundsPageState();
}

class _UploadSoundsPageState extends State<UploadSoundsPage> {
  final StorageService _storageService = StorageService();
  final AnalyticsService _analyticsService = AnalyticsService();
  
  bool _isUploadingVictory = false;
  bool _isUploadingDefeat = false;
  String? _victoryUrl;
  String? _defeatUrl;

  @override
  void initState() {
    super.initState();
    _analyticsService.logScreenView(
    screenName: 'UploadSoundsPage', 
    screenClass: 'UploadSounds',    
  );
    _loadSounds();
  }

  Future<void> _loadSounds() async {
    final victoryUrl = await _storageService.getVictorySoundUrl();
    final defeatUrl = await _storageService.getDefeatSoundUrl();
    
    setState(() {
      _victoryUrl = victoryUrl;
      _defeatUrl = defeatUrl;
    });
  }

  Future<void> _pickAndUploadSound(bool isVictory) async {
    try {
      // Sélectionner un fichier audio
      final result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );

      if (result == null || result.files.isEmpty) {
        print('⚠️ Aucun fichier sélectionné');
        return;
      }

      setState(() {
        if (isVictory) {
          _isUploadingVictory = true;
        } else {
          _isUploadingDefeat = true;
        }
      });

      print(' Upload du son ${isVictory ? "victoire" : "défaite"}...');

      final file = File(result.files.single.path!);
      final soundName = isVictory ? 'victory.wav' : 'defeat.wav';
      
      final downloadUrl = await _storageService.uploadSound(soundName, file);

      if (downloadUrl != null) {
        await _analyticsService.logSoundUploaded(
      soundType: isVictory ? 'victory' : 'defeat',
    );
        setState(() {
          if (isVictory) {
            _victoryUrl = downloadUrl;
          } else {
            _defeatUrl = downloadUrl;
          }
        });

        print(' Son uploadé avec succès');

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Son ${isVictory ? "de victoire" : "de défaite"} uploadé avec succès !'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      } else {
        throw Exception('Échec de l\'upload');
      }
    } catch (e) {
      print(' Erreur upload son: $e');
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
      setState(() {
        if (isVictory) {
          _isUploadingVictory = false;
        } else {
          _isUploadingDefeat = false;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion des Sons'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Message d'information
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6ECEC),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF7B1B1B).withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.music_note,
                    color: Color(0xFF7B1B1B),
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Uploadez les sons de victoire et de défaite pour le quiz',
                      style: TextStyle(
                        color: Colors.grey[800],
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Section Son de Victoire
            _buildSoundCard(
              title: 'Son de Victoire 🏆',
              description: 'Joué quand le score est ≥ 50%',
              url: _victoryUrl,
              isUploading: _isUploadingVictory,
              onUpload: () => _pickAndUploadSound(true),
              color: Colors.amber,
            ),
            
            const SizedBox(height: 20),

            // Section Son de Défaite
            _buildSoundCard(
              title: 'Son de Défaite 😢',
              description: 'Joué quand le score est < 50%',
              url: _defeatUrl,
              isUploading: _isUploadingDefeat,
              onUpload: () => _pickAndUploadSound(false),
              color: Colors.grey,
            ),

            const SizedBox(height: 32),

            // Note d'information
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Formats supportés : MP3, WAV, M4A, OGG',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue[900],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSoundCard({
    required String title,
    required String description,
    required String? url,
    required bool isUploading,
    required VoidCallback onUpload,
    required Color color,
  }) {
    final hasSound = url != null;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasSound ? color.withOpacity(0.3) : Colors.grey[300]!,
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  hasSound ? Icons.check_circle : Icons.music_note,
                  color: color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C3E50),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          if (hasSound) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.green[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green[200]!),
              ),
              child: Row(
                children: [
                  Icon(Icons.cloud_done, color: Colors.green[700], size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Son actif et disponible',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.green[900],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          
          const SizedBox(height: 16),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isUploading ? null : onUpload,
              icon: isUploading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Icon(hasSound ? Icons.refresh : Icons.upload_file),
              label: Text(
                isUploading
                    ? 'Upload en cours...'
                    : hasSound
                        ? 'Remplacer le son'
                        : 'Uploader un son',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: hasSound ? color : const Color(0xFF7B1B1B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                disabledBackgroundColor: Colors.grey[400],
              ),
            ),
          ),
        ],
      ),
    );
  }
}