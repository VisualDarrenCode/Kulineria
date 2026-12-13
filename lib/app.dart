import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/favorites/favorites_screen.dart';
import 'providers/favorites_provider.dart';
import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';
import 'data/culinary_repository.dart';
import 'data/local_storage_service.dart';
import 'providers/theme_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/culinary_provider.dart';
import 'screens/main_shell.dart';
import 'screens/auth/sign_in_screen.dart';

class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key, this.storageService, this.repository});

  final LocalStorageService? storageService;
  final CulinaryRepository? repository;

  @override
  Widget build(BuildContext context) {
    final storage = storageService ?? LocalStorageService();
    final repo = repository ?? CulinaryRepository();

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
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => CulinaryProvider(repo)..loadCatalog(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => FavoritesProvider(storage)..init(),
        ),
        // Orang 5 menambah NotesProvider di sini
      ],
      child: Consumer2<ThemeProvider, AuthProvider>(
        builder: (context, theme, auth, _) {
          return MaterialApp(
            /* ... theme, darkTheme, themeMode tetap ... */
            home: !auth.isInitialized
                ? const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  )
                : (auth.isLoggedIn ? const MainShell() : const SignInScreen()),
          );
        },
      ),
    );
  }
}
