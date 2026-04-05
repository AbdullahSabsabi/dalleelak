import 'package:daleelak/core/presenation/providers/theme_provider.dart';
import 'package:daleelak/features/auth/data/supabase_auth_repo.dart';
import 'package:daleelak/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:daleelak/features/favourite/data/datasources/favorite_remote_data_source.dart';
import 'package:daleelak/features/favourite/presentation/cubit/favorite_cubit.dart';
import 'package:daleelak/features/places/data/datasources/place_data_sources.dart';
import 'package:daleelak/features/places/presentation/cubit/place_cubit.dart';
import 'package:daleelak/router.dart';
import 'package:daleelak/theme.dart';
import 'package:daleelak/translations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:i18n_extension/i18n_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SharedPreferences.getInstance();
  await Localization.loadArabicFromJson();
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  final supabase = Supabase.instance.client;
  final authRepository = AuthRepository(supabase);

  var context;
  runApp(
    I18n(
      autoSaveLocale: true,
      child: MultiRepositoryProvider(
        providers: [
          RepositoryProvider.value(value: authRepository),

          RepositoryProvider(
            create: (context) => PlaceRepositoryImpl(Supabase.instance.client),
          ),

          RepositoryProvider(
            create: (context) =>
                FavoriteRemoteDataSource(Supabase.instance.client),
          ),

          RepositoryProvider(
            create: (context) => FavoriteRepositoryImpl(
              context.read<FavoriteRemoteDataSource>(),
            ),
          ),
        ],
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => FullThemeCubit()),
            BlocProvider(create: (_) => ToggleThemeCubit()),

            BlocProvider(
              create: (context) => AuthCubit(context.read<AuthRepository>()),
            ),

            BlocProvider(
              create: (context) =>
                  PlaceCubit(context.read<PlaceRepositoryImpl>()),
            ),

            BlocProvider(
              create: (context) =>
                  FavoriteCubit(context.read<FavoriteRepositoryImpl>())
                    ..loadFavorites(),
            ),
          ],
          child: const Dalleelak(),
        ),
      ),
    ),
  );
}

class Dalleelak extends StatelessWidget {
  const Dalleelak({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FullThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter,
          title: 'DALLEELAK',
          theme: AppTheme.light.copyWith(),
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale("en", "US"), Locale("ar", "SA")],
          locale: I18n.of(context).locale,
        );
      },
    );
  }
}
