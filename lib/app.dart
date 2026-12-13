import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage_service.dart';
import 'providers/theme_provider.dart';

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
        // add AuthProvider
        // add CulinaryProvider
        // add FavoritesProvider
        // add NotesProvider
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, theme, _) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.themeMode,
                        home: FilledButton(
              onPressed: context.read<ThemeProvider>().toggleTheme,
              child: const Text('Ganti tema'),
            ),
          );
        },
      ),
    );
  }
}