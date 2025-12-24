import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:w_mony/screens/home.dart';
import 'package:w_mony/settings/app_colors.dart';
import 'package:w_mony/settings/theme_chinger.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  final _themeChinder = ThemeChinder();

  void changTheme(bool value) {
    setState(() {
      _themeMode = value ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _themeChinder,
      builder: (context, child) {
        var kLightColor = ColorScheme.fromSeed(
          brightness: Brightness.light,
          seedColor: appColors[_themeChinder.seedColorKey]!,
        );
        var kDarkColor = ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: appColors[_themeChinder.seedColorKey]!,
        );

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'W-Money',
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ar')],
          locale: const Locale('ar'),
          theme: ThemeData().copyWith(
            colorScheme: kLightColor,
            appBarTheme: const AppBarTheme().copyWith(
              backgroundColor: kLightColor.onPrimaryContainer,
              foregroundColor: kLightColor.primaryContainer,
            ),
            scaffoldBackgroundColor: kLightColor.surfaceContainerHighest,
            cardTheme: const CardThemeData().copyWith(
              color: kLightColor.secondaryContainer,
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: kLightColor.primaryContainer,
                foregroundColor: kLightColor.onPrimaryContainer,
                textStyle: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          darkTheme: ThemeData.dark().copyWith(
            colorScheme: kDarkColor,
            cardTheme: const CardThemeData().copyWith(
              color: kDarkColor.secondaryContainer.withAlpha(180),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: kDarkColor.primaryContainer,
                foregroundColor: kDarkColor.onPrimaryContainer,
                textStyle: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            iconTheme: const IconThemeData().copyWith(
              color: kDarkColor.primary,
              shadows: [
                Shadow(color: kDarkColor.secondary, blurRadius: 7),
                Shadow(color: kDarkColor.onSecondary, blurRadius: 14),
              ],
            ),
          ),
          themeMode: _themeMode,
          home: HomeScreen(
            onChangTheme: changTheme,
            themeChinder: _themeChinder,
          ),
        );
      },
    );
  }
}
