import 'package:daleelak/core/presenation/providers/theme_provider.dart';
import 'package:daleelak/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeDialogWidget extends StatelessWidget {
  const ThemeDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FullThemeCubit, ThemeMode>(
      builder: (context, selectedMode) {
        return AlertDialog(
          title: Text('Select Theme'.i18n),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<ThemeMode>(
                title: Text('Light'.i18n),
                value: ThemeMode.light,
                groupValue: selectedMode,
                onChanged: (value) async {
                  if (value != null) {
                    await context.read<FullThemeCubit>().setThemeMode(value);
                    Navigator.of(context).pop();
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: Text('Dark'.i18n),
                value: ThemeMode.dark,
                groupValue: selectedMode,
                onChanged: (value) async {
                  if (value != null) {
                    await context.read<FullThemeCubit>().setThemeMode(value);
                    Navigator.of(context).pop();
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: Text('System'.i18n),
                value: ThemeMode.system,
                groupValue: selectedMode,
                onChanged: (value) async {
                  if (value != null) {
                    await context.read<FullThemeCubit>().setThemeMode(value);
                    Navigator.of(context).pop();
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'.i18n),
            ),
          ],
        );
      },
    );
  }
}
