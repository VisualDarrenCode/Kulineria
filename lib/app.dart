import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/local_storage_service.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'screens/main_shell.dart';
import 'screens/auth/sign_in_screen.dart';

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
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => AuthProvider(storage)..init(),
        ),
        // Orang 3 menambah CulinaryProvider di sini
        // Orang 4 menambah FavoritesProvider di sini
        // Orang 5 menambah NotesProvider di sini
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, theme, auth, _) {
          return MaterialApp(
            /* ... theme, darkTheme, themeMode tetap ... */
            home: !auth.isInitialized
                ? const Scaffold(body: Center(child: CircularProgressIndicator()))
                : (auth.isLoggedIn ? const MainShell() : const SignInScreen()),
          );
        },
      ),
    );
  }
}