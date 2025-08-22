import 'package:flutter/material.dart';
import 'package:mini_mall_frontend/l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.about)),
      body: const Center(child: Text("Develop")),
    );
  }
}
