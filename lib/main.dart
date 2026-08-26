// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/services/auth_provider.dart';
import 'presentation/pages/splash/splash_page.dart';

void main() {
  runApp(const RetailBankingApp());
}

class RetailBankingApp extends StatelessWidget {
  const RetailBankingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'Retail Banking',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: const Color(0xFFD4AF37),
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          useMaterial3: true,
        ),
        home: const SplashPage(),
      ),
    );
  }
}
