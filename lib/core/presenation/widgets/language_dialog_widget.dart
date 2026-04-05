import 'package:daleelak/translations.dart';
import 'package:flutter/material.dart';
import 'package:i18n_extension/i18n_extension.dart';

class LanguageDialogWidget extends StatelessWidget {
  const LanguageDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = I18n.of(context).locale;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text("Select Language".i18n),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            selectedTileColor: Colors.grey,
            selected: currentLocale.languageCode == "en",
            leading: const Icon(Icons.language),
            title: Text('English'.i18n),
            onTap: () {
              I18n.of(context).locale = const Locale('en', 'US');
              Navigator.of(context).pop();
            },
          ),
          ListTile(
            selectedTileColor: Colors.grey,
            selected: currentLocale.languageCode == "ar",
            leading: const Icon(Icons.language),
            title: Text('Arabic'.i18n),
            onTap: () {
              I18n.of(context).locale = const Locale('ar', 'SA');
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
