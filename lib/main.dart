import 'package:flutter/material.dart';

import 'core/constants/strings.dart';
import 'core/utils/app_toast.dart';

void main() => runApp(const _Demo());

class _Demo extends StatelessWidget {
  const _Demo();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      home: Scaffold(
        body: Center(
          child: Builder(
            builder: (context) => FilledButton(
              onPressed: () => showAppToast(context, AppStrings.appName),
              child: const Text(AppStrings.signInButton),
            ),
          ),
        ),
      ),
    );
  }
}