import 'package:flutter/material.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class PasswordScreen extends StatelessWidget {
  const PasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.changePassword)),
      body: const Center(child: Text("password screen")),
    );
  }
}
