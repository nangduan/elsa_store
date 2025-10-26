import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'routes.dart';
import 'theme/app_theme.dart';


void main() {
  runApp(const ElsaFashionApp());
}

class ElsaFashionApp extends StatefulWidget {
  const ElsaFashionApp({super.key});

  @override
  State<ElsaFashionApp> createState() => _ElsaFashionAppState();
}

class _ElsaFashionAppState extends State<ElsaFashionApp> {
  bool isDarkMode = false;
  Locale _locale = const Locale('vi');

  void toggleTheme(bool value) => setState(() => isDarkMode = value);

  void changeLanguage(Locale locale) => setState(() => _locale = locale);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ELSA Fashion',
      debugShowCheckedModeBanner: false,
      theme: isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme,
      locale: _locale,
      supportedLocales: const [Locale('vi'), Locale('en')],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: '/',
      routes: AppRoutes.routes,
      builder: (context, child) {
        return InheritedAppSettings(
          isDarkMode: isDarkMode,
          onToggleTheme: toggleTheme,
          locale: _locale,
          onChangeLanguage: changeLanguage,
          child: child!,
        );
      },
    );
  }
}

class InheritedAppSettings extends InheritedWidget {
  final bool isDarkMode;
  final Function(bool) onToggleTheme;
  final Locale locale;
  final Function(Locale) onChangeLanguage;

  const InheritedAppSettings({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.locale,
    required this.onChangeLanguage,
    required super.child,
  });

  static InheritedAppSettings of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<InheritedAppSettings>()!;

  @override
  bool updateShouldNotify(InheritedAppSettings oldWidget) =>
      oldWidget.isDarkMode != isDarkMode || oldWidget.locale != locale;
}
