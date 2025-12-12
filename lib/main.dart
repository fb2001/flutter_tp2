import 'package:flutter/material.dart';
import 'buisness//providers/quizz_provider.dart';
import 'presentation/pages/quizz_page.dart';
import 'presentation/themes/app_theme.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuizzProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quizz',
      theme: AppTheme.lightTheme,
      home: const QuizzPage(title: 'Flutter Quizz'),
    );
  }
}
