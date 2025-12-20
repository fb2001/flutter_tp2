import 'package:flutter/material.dart';
import '../../data/models/theme.dart';
import '../../data/services/theme_service.dart';
import '../themes/app_theme.dart';
import '../../data/services/analytics_service.dart';

class AddThemePage extends StatefulWidget {
  const AddThemePage({super.key});

  @override
  State<AddThemePage> createState() => _AddThemePageState();
}

class _AddThemePageState extends State<AddThemePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _iconPathController = TextEditingController();
  final AnalyticsService _analyticsService = AnalyticsService(); 

  
  final ThemeService _themeService = ThemeService();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _iconPathController.dispose();
    super.dispose();
  }

  @override
void initState() {
  super.initState();
  _analyticsService.logScreenView(
    screenName: 'AddThemePage', 
    screenClass: 'AddTheme',    
  );
}

  Future<void> _addTheme() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      print(' Ajout de la thématique...');
      
      final theme = QuizTheme(
        id: '', // Sera généré par Firestore
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        iconPath: _iconPathController.text.trim().isNotEmpty 
            ? _iconPathController.text.trim() 
            : null,
        questionCount: 0,
        createdAt: DateTime.now(),
      );

      final themeId = await _themeService.addTheme(theme);

      if (themeId != null) {
        await _analyticsService.logThemeCreated(themeName: theme.name);
        print(' Thématique ajoutée avec ID: $themeId');

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Thématique créée avec succès !'),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 2),
            ),
          );

          // Retour à l'écran précédent
          Navigator.of(context).pop();
        }
      } else {
        throw Exception('Échec de la création');
      }
    } catch (e) {
      print('❌ Erreur ajout thématique: $e');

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
        title: const Text('Créer une Thématique'),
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
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.bordeaux.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        color: AppTheme.bordeaux,
                        size: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Créez une nouvelle thématique pour organiser vos questions',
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

                // Champ Nom
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    labelText: 'Nom de la thématique *',
                    hintText: 'Ex: Géographie, Histoire, Sciences',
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
                        color: AppTheme.bordeaux,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Le nom est obligatoire';
                    }
                    if (value.trim().length < 3) {
                      return 'Le nom doit faire au moins 3 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Champ Description
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: 'Description *',
                    hintText: 'Décrivez le contenu de cette thématique',
                    prefixIcon: const Icon(Icons.description),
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
                        color: AppTheme.bordeaux,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'La description est obligatoire';
                    }
                    if (value.trim().length < 10) {
                      return 'La description doit faire au moins 10 caractères';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Champ Icône (optionnel)
                TextFormField(
                  controller: _iconPathController,
                  decoration: InputDecoration(
                    labelText: 'Chemin de l\'icône (optionnel)',
                    hintText: 'Ex: assets/icons/geography.png',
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
                        color: AppTheme.bordeaux,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.grey[50],
                    helperText: 'L\'icône doit être dans le dossier assets',
                  ),
                ),
                const SizedBox(height: 32),

                // Bouton de création
                SizedBox(
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: _isLoading ? null : _addTheme,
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
                      _isLoading ? 'Création en cours...' : 'Créer la Thématique',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.bordeaux,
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
                          'Vous pourrez ajouter des questions à cette thématique après sa création',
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