import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/theme.dart';
import '../../data/services/theme_service.dart';

class AddQuestionPage extends StatefulWidget {
  final String? themeId; // Optionnel : thème présélectionné
  
  const AddQuestionPage({super.key, this.themeId});

  @override
  State<AddQuestionPage> createState() => _AddQuestionPageState();
}

class _AddQuestionPageState extends State<AddQuestionPage> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  final _imagePathController = TextEditingController();
  final _orderController = TextEditingController();
  
  bool _answer = true;
  bool _isLoading = false;
  String? _selectedThemeId;
  List<QuizTheme> _themes = [];

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ThemeService _themeService = ThemeService();

  @override
  void initState() {
    super.initState();
    _selectedThemeId = widget.themeId;
    _loadThemes();
  }

  Future<void> _loadThemes() async {
    final themes = await _themeService.getThemes();
    setState(() => _themes = themes);
  }

  @override
  void dispose() {
    _textController.dispose();
    _imagePathController.dispose();
    _orderController.dispose();
    super.dispose();
  }

  Future<void> _addQuestion() async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_selectedThemeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez sélectionner une thématique'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      print('📝 Ajout de la question...');
      
      final questionData = {
        'text': _textController.text.trim(),
        'answer': _answer,
        'imagePath': _imagePathController.text.trim().isNotEmpty 
            ? _imagePathController.text.trim() 
            : null,
        'order': int.tryParse(_orderController.text) ?? 999,
        'themeId': _selectedThemeId,
        'createdAt': FieldValue.serverTimestamp(),
      };

      await _firestore.collection('questions').add(questionData);
      
      // Mettre à jour le compteur de questions de la thématique
      await _themeService.updateQuestionCount(_selectedThemeId!);

      print('✅ Question ajoutée avec succès');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Question ajoutée avec succès !'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );

        // Retour à l'écran précédent
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      print('❌ Erreur ajout question: $e');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Erreur lors de l\'ajout: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajouter une Question'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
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
                    color: const Color(0xFFF6ECEC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF7B1B1B).withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: Color(0xFF7B1B1B),
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Créez une nouvelle question pour enrichir le quiz',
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
                    prefixIcon: const Icon(Icons.category),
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
                  items: _themes.map((theme) {
                    return DropdownMenuItem<String>(
                      value: theme.id,
                      child: Text(theme.name),
                    );
                  }).toList(),
                  onChanged: (value) {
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

                // Champ Image (optionnel)
                TextFormField(
                  controller: _imagePathController,
                  decoration: InputDecoration(
                    labelText: 'Chemin de l\'image (optionnel)',
                    hintText: 'Ex: assets/images/france.png',
                    prefixIcon: const Icon(Icons.image),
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
                    helperText: 'L\'image doit être dans le dossier assets',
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
                    helperText: 'Plus le nombre est petit, plus tôt la question apparaît',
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
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.lightbulb_outline, color: Colors.blue[700], size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'La question sera ajoutée à la thématique sélectionnée',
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
        ),
      ),
    );
  }
}