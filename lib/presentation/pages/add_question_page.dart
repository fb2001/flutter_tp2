import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../data/models/theme.dart';
import '../../data/services/theme_service.dart';
import '../../data/models/question.dart';
import '../../data/services/quiz_service.dart';
class AddQuestionPage extends StatefulWidget {
  final String? themeId; // ID de la thématique (REQUIS)
  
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
  bool _themeIsLocked = false; // Indique si la thématique est verrouillée

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ThemeService _themeService = ThemeService();

  @override
  void initState() {
    super.initState();
    
    // Si un themeId est passé, on le verrouille (pas modifiable)
    if (widget.themeId != null && widget.themeId!.isNotEmpty) {
      _selectedThemeId = widget.themeId;
      _themeIsLocked = true;
      print('✅ Thématique verrouillée: ${widget.themeId}');
    } else {
      print('⚠️ Aucune thématique pré-sélectionnée');
    }
    
    _loadThemes();
  }

  Future<void> _loadThemes() async {
    try {
      final themes = await _themeService.getThemes();
      
      if (mounted) {
        setState(() => _themes = themes);
        
        // Vérifier que la thématique verrouillée existe bien
        if (_themeIsLocked && _selectedThemeId != null) {
          final themeExists = themes.any((t) => t.id == _selectedThemeId);
          if (!themeExists) {
            print('❌ ERREUR: Thématique $_selectedThemeId introuvable!');
            _showError('Thématique introuvable');
            Navigator.of(context).pop();
          } else {
            final themeName = themes.firstWhere((t) => t.id == _selectedThemeId).name;
            print('✅ Thématique trouvée: $themeName (${_selectedThemeId})');
          }
        }
      }
    } catch (e) {
      print('❌ Erreur chargement thématiques: $e');
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _imagePathController.dispose();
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
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    print(' AJOUT DE QUESTION');
    print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
    
    final question = Question(
      id: '', // Sera généré par Firestore
      text: _textController.text.trim(),
      answer: _answer,
      imagePath: _imagePathController.text.trim().isNotEmpty 
          ? _imagePathController.text.trim() 
          : null,
      order: int.tryParse(_orderController.text) ?? 999,
      themeId: _selectedThemeId!,
      createdAt: DateTime.now(),
    );

    // ✨ Utiliser la nouvelle méthode qui auto-sync
    final questionId = await QuizService().addQuestion(question);
    
    if (questionId != null) {
      print(' Question créée et compteur mis à jour automatiquement');
      print('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Question ajoutée avec succès !'),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );

        Navigator.of(context).pop(true);
      }
    }
  } catch (e) {
    print(' ERREUR lors de l\'ajout: $e');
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
        title: const Text('Ajouter une Question'),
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

                      // Sélection de la thématique (désactivée si verrouillée)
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
                            ? null // Désactivé si verrouillé
                            : (value) {
                                setState(() => _selectedThemeId = value);
                                print('🔄 Thématique sélectionnée: $value');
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
}