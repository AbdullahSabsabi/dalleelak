import 'package:daleelak/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../translations.dart';
import 'language_dialog_widget.dart';
import 'theme_dialog_widget.dart';

class CoreActionsWidget extends StatelessWidget {
  const CoreActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      iconColor: Theme.of(context).colorScheme.onPrimary,
      itemBuilder: (context) {
        return <PopupMenuEntry>[
          PopupMenuItem(
            child: Text('Theme'.i18n),
            onTap: () {
              Future.delayed(const Duration(), () {
                showDialog(
                  context: context,
                  builder: (context) => const ThemeDialogWidget(),
                );
              });
            },
          ),
          PopupMenuItem(
            child: Text('Language'.i18n),
            onTap: () {
              Future.delayed(const Duration(), () {
                showDialog(
                  context: context,
                  builder: (context) => const LanguageDialogWidget(),
                );
              });
            },
          ),
          PopupMenuItem(
            child: Text('Log Out'.i18n),
            onTap: () {
              context.read<AuthCubit>().signOut();
              context.go('/signin');
            },
          ),
        ];
      },
    );
  }
}
