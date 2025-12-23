import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/theme.dart';
import '../../data/models/question.dart';
import '../../data/services/theme_service.dart';
import '../../data/services/quiz_service.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/analytics_service.dart';
import 'package:tp2_flutter/l10n/app_localizations.dart';



class AddQuestionPage extends StatefulWidget {
  final String? themeId;

  const AddQuestionPage({super.key, this.themeId});

  @override
  State<AddQuestionPage> createState() => _AddQuestionPageState();
}

class _AddQuestionPageState extends State<AddQuestionPage> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  final _orderController = TextEditingController();
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  bool _answer = true;
  bool _isLoading = false;
  String? _selectedThemeId;
  List<QuizTheme> _themes = [];
  bool _themeIsLocked = false;
  QuestionDifficulty _selectedDifficulty = QuestionDifficulty.medium; // ✨ NOUVEAU

  //  Gestion de l'image
  File? _selectedImage;
  final ImagePicker _imagePicker = ImagePicker();

  final ThemeService _themeService = ThemeService();
  final StorageService _storageService = StorageService();
  final AnalyticsService _analyticsService = AnalyticsService();

  @override
  void initState() {
    super.initState();
    _analyticsService.logScreenView(
      screenName: 'AddQuestionPage',
      screenClass: 'AddQuestion',
    );
    if (widget.themeId != null && widget.themeId!.isNotEmpty) {
      _selectedThemeId = widget.themeId;
      _themeIsLocked = true;
      print('Thématique verrouillée: ${widget.themeId}');
    }

    _loadThemes();
  }

  Future<void> _loadThemes() async {
    try {
      final themes = await _themeService.getThemes();

      if (mounted) {
        setState(() => _themes = themes);

        if (_themeIsLocked && _selectedThemeId != null) {
          final themeExists = themes.any((t) => t.id == _selectedThemeId);
          if (!themeExists) {
            print('❌ ERREUR: Thématique $_selectedThemeId introuvable!');
            _showError('Thématique introuvable');
            Navigator.of(context).pop();
          }
        }
      }
    } catch (e) {
      print('❌ Erreur chargement thématiques: $e');
    }
  }

  /// Sélectionner une image depuis la galerie
  Future<void> _pickImage() async {
    try {
      final pickedFile = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          _selectedImage = File(pickedFile.path);
        });
        print('📷 Image sélectionnée: ${pickedFile.path}');
      }
    } catch (e) {
      print('❌ Erreur sélection image: $e');
      _showError('Erreur lors de la sélection de l\'image');
    }
  }

  /// Retirer l'image sélectionnée
  void _removeImage() {
    setState(() {
      _selectedImage = null;
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _orderController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _addQuestion() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedThemeId == null || _selectedThemeId!.isEmpty) {
      _showError('Erreur: Aucune thématique sélectionnée');
      return;
    }

    setState(() => _isLoading = true);

    try {
      print('📝 AJOUT DE QUESTION');

      String? imageUrl;

      // Upload de l'image si sélectionnée
      if (_selectedImage != null) {
        print('📤 Upload de l\'image en cours...');

        // Générer un ID temporaire pour la question
        final tempQuestionId = DateTime.now().millisecondsSinceEpoch.toString();

        imageUrl = await _storageService.uploadQuestionImage(
          tempQuestionId,
          _selectedImage!,
        );

        if (imageUrl == null) {
          throw Exception('Échec de l\'upload de l\'image');
        }

        print('✅ Image uploadée: $imageUrl');
      }

      final question = Question(
        id: '',
        text: _textController.text.trim(),
        answer: _answer,
        imagePath: imageUrl,
        order: int.tryParse(_orderController.text) ?? 999,
        themeId: _selectedThemeId!,
        difficulty: _selectedDifficulty, // ✨ NOUVEAU : Difficulté ajoutée
        createdAt: DateTime.now(),
      );

      final questionId = await QuizService().addQuestion(question);

      if (questionId != null) {
        print('✅ Question créée et compteur mis à jour automatiquement');
        await _analyticsService.logQuestionAdded(
          themeId: _selectedThemeId!,
          themeName: _themes.firstWhere((t) => t.id == _selectedThemeId).name,
          hasImage: imageUrl != null,
        );
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(
              content: Text(l10n.questionAddedSuccess),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );

          Navigator.of(context).pop(true);
        }
      }
    } catch (e) {
      print('❌ ERREUR lors de l\'ajout: $e');
      _showError('Erreur: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.addQuestion),
        elevation: 0,
      ),
      body: _themes.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Message d'information
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: _themeIsLocked
                        ? Colors.blue[50]
                        : const Color(0xFFF6ECEC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _themeIsLocked
                          ? Colors.blue.withOpacity(0.3)
                          : const Color(0xFF7B1B1B).withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _themeIsLocked ? Icons.lock : Icons.info_outline,
                        color: _themeIsLocked
                            ? Colors.blue[700]
                            : const Color(0xFF7B1B1B),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _themeIsLocked
                              ? 'Question liée à "${_themes.firstWhere((t) => t.id == _selectedThemeId, orElse: () => _themes.first).name}"'
                              : 'Créez une nouvelle question pour enrichir le quiz',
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
                const SizedBox(height: 24),

                // Sélection de la thématique
                DropdownButtonFormField<String>(
                  value: _selectedThemeId,
                  decoration: InputDecoration(
                    labelText: 'Thématique *',
                    prefixIcon: Icon(
                      _themeIsLocked ? Icons.lock : Icons.category,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _themeIsLocked
                            ? Colors.blue.withOpacity(0.5)
                            : Colors.grey[300]!,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: _themeIsLocked
                            ? Colors.blue
                            : const Color(0xFF7B1B1B),
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: _themeIsLocked
                        ? Colors.blue[50]
                        : Colors.grey[50],
                    helperText: _themeIsLocked
                        ? 'Thématique verrouillée'
                        : null,
                  ),
                  items: _themes.map((theme) {
                    return DropdownMenuItem<String>(
                      value: theme.id,
                      child: Text(theme.name),
                    );
                  }).toList(),
                  onChanged: _themeIsLocked
                      ? null
                      : (value) {
                    setState(() => _selectedThemeId = value);
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Veuillez sélectionner une thématique';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Champ Question
                TextFormField(
                  controller: _textController,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: 'Question *',
                    hintText: 'Ex: La France est en Europe',
                    prefixIcon: const Icon(Icons.question_answer),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF7B1B1B),
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'La question est obligatoire';
                    }
                    if (value.trim().length < 10) {
                      return 'La question doit faire au moins 10 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // ✨ NOUVEAU : Section Difficulté
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.speed, color: Colors.grey[700]),
                          const SizedBox(width: 12),
                          const Text(
                            'Niveau de difficulté *',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildDifficultyOption(
                              QuestionDifficulty.easy,
                              Icons.sentiment_satisfied,
                              Colors.green,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildDifficultyOption(
                              QuestionDifficulty.medium,
                              Icons.sentiment_neutral,
                              Colors.orange,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _buildDifficultyOption(
                              QuestionDifficulty.hard,
                              Icons.sentiment_very_dissatisfied,
                              Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Section Réponse
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.grey[700]),
                          const SizedBox(width: 12),
                          const Text(
                            'Réponse correcte *',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: _answer
                                    ? Colors.green.withOpacity(0.1)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: _answer ? Colors.green : Colors.grey[300]!,
                                  width: _answer ? 2 : 1,
                                ),
                              ),
                              child: RadioListTile<bool>(
                                title: const Text(
                                  'VRAI',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                value: true,
                                groupValue: _answer,
                                onChanged: (value) {
                                  setState(() => _answer = value!);
                                },
                                activeColor: Colors.green,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: !_answer
                                    ? Colors.red.withOpacity(0.1)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: !_answer ? Colors.red : Colors.grey[300]!,
                                  width: !_answer ? 2 : 1,
                                ),
                              ),
                              child: RadioListTile<bool>(
                                title: const Text(
                                  'FAUX',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                value: false,
                                groupValue: _answer,
                                onChanged: (value) {
                                  setState(() => _answer = value!);
                                },
                                activeColor: Colors.red,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Section Image
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.image, color: Colors.grey[700]),
                          const SizedBox(width: 12),
                          const Text(
                            'Image (optionnel)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2C3E50),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      if (_selectedImage == null)
                        OutlinedButton.icon(
                          onPressed: _pickImage,
                          icon: const Icon(Icons.add_photo_alternate),
                          label: Text(l10n.selectImage),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                      else
                        Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.file(
                                _selectedImage!,
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _pickImage,
                                    icon: const Icon(Icons.swap_horiz),
                                    label:  Text(l10n.change),
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: _removeImage,
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    label:  Text(l10n.remove),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.red,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Champ Ordre
                TextFormField(
                  controller: _orderController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Ordre d\'affichage',
                    hintText: 'Ex: 1, 2, 3...',
                    prefixIcon: const Icon(Icons.format_list_numbered),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey[300]!),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Color(0xFF7B1B1B),
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                    helperText: 'Laissez vide pour ajouter à la fin',
                  ),
                  validator: (value) {
                    if (value != null && value.isNotEmpty) {
                      final order = int.tryParse(value);
                      if (order == null || order < 1) {
                        return 'L\'ordre doit être un nombre positif';
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),

                // Bouton d'ajout
                SizedBox(
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _addQuestion,
                    icon: _isLoading
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                        : const Icon(Icons.add_circle_outline, size: 24),
                    label: Text(
                      _isLoading ? 'Ajout en cours...' : 'Ajouter la Question',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7B1B1B),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 2,
                      disabledBackgroundColor: Colors.grey[400],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Note d'information
                if (_selectedThemeId != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green[200]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green[700], size: 20),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Cette question sera automatiquement liée à "${_themes.firstWhere((t) => t.id == _selectedThemeId, orElse: () => _themes.first).name}"',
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
            ),
          ),
        ),
      ),
    );
  }

  // ✨ NOUVEAU : Widget pour afficher une option de difficulté
  Widget _buildDifficultyOption(
      QuestionDifficulty difficulty,
      IconData icon,
      Color color,
      ) {
    final isSelected = _selectedDifficulty == difficulty;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedDifficulty = difficulty;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? color : Colors.grey[600],
              size: 28,
            ),
            const SizedBox(height: 4),
            Text(
              difficulty.displayName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? color : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
