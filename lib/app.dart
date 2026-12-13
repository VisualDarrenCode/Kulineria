import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage_service.dart';
import 'providers/theme_provider.dart';
import 'screens/main_shell.dart';

class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key, this.storageService});

  final LocalStorageService? storageService;

  @override
  Widget build(BuildContext context) {
    final storage = storageService ?? LocalStorageService();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => ThemeProvider(storage)..init(),
        ),
        // Orang 2 menambah AuthProvider di sini
        // Orang 3 menambah CulinaryProvider di sini
        // Orang 4 menambah FavoritesProvider di sini
        // Orang 5 menambah NotesProvider di sini
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.themeMode,
            home: const MainShell(),
          );
        },
      ),
    );
  }
}