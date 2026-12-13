import 'package:flutter/material.dart';

import 'core/constants/strings.dart';
import 'core/theme/app_theme.dart';

class KulineriaApp extends StatelessWidget {
  const KulineriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const _ThemeDemo(),
    );
  }
}

class _ThemeDemo extends StatelessWidget {
  const _ThemeDemo();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.signInTitle, style: textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(AppStrings.signInSubtitle, style: textTheme.bodyMedium),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {},
                child: const Text(AppStrings.signInButton),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {},
                child: const Text(AppStrings.cancel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}