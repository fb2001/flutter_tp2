import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tp2_flutter/presentation/pages/login_page.dart';
import 'package:tp2_flutter/presentation/pages/quizz_page.dart';
import 'package:tp2_flutter/presentation/themes/app_theme.dart';
import 'package:tp2_flutter/l10n/app_localizations.dart';
import 'package:tp2_flutter/presentation/pages/theme_selection_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  print('🚀 Initialisation de Firebase...');
  await Firebase.initializeApp();
  print('✅ Firebase initialisé');
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz',
      theme: AppTheme.lightTheme,
      home: const AuthWrapper(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          print('⏳ Vérification de l\'authentification...');
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          print('✅ Utilisateur connecté: ${snapshot.data?.email}');
          //return const QuizzPage(title: 'Quiz');
          return ThemeSelectionPage();
        }

        print('❌ Aucun utilisateur connecté');
        return const LoginPage();
      },
    );
  }
}