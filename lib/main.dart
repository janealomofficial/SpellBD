import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TODO: Firebase Init - await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // TODO: Firebase Auth - listen to auth state changes
  // TODO: Firebase Crashlytics / Analytics initialization

  runApp(
    const ProviderScope(
      child: SpellBDApp(),
    ),
  );
}

class SpellBDApp extends ConsumerWidget {
  const SpellBDApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Eagerly trigger database initialization / asset seeding
    ref.watch(appInitProvider);

    final router = ref.watch(routerProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final isDarkMode = profileAsync.valueOrNull?.isDarkMode ?? false;
    final localeCode = profileAsync.valueOrNull?.locale ?? 'bn';

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      darkTheme: AppTheme.darkTheme(),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: Locale(localeCode),
      supportedLocales: const [
        Locale('bn', ''),
        Locale('en', ''),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
