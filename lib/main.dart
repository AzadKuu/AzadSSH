import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:azad_ssh/foundation/app.dart';
import 'package:azad_ssh/foundation/app_theme.dart';
import 'package:azad_ssh/foundation/appdata.dart';
import 'package:azad_ssh/pages/main_page.dart';

void main() async {
  await App.init();
  runApp(const AzadSshApp());
}

class AzadSshApp extends StatelessWidget {
  const AzadSshApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AzadSSH',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: Appdata.instance.themeMode,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('zh', 'CN'),
        Locale('en', 'US'),
      ],
      home: const MainPage(),
    );
  }
}