import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:langapp/screens/RLSW/writing.dart';
import 'package:lottie/lottie.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:after_layout/after_layout.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/login_page.dart';
import 'Splash/inital.dart';
import 'l10n/app_translations.dart';

const String _kDarkModeKey = 'dark_mode';

// ─── New App Color Palette ────────────────────────────────────────────────

// Primary  — Blue (#3B82F6)
const Color _primary         = Color(0xFF3B82F6);
const Color _primaryLight    = Color(0xFFEFF6FF);
const Color _primaryMid      = Color(0xFFDBEAFE);
const Color _onPrimary       = Color(0xFFFFFFFF);
const Color _onPrimaryLight  = Color(0xFF172554);

// Secondary — Green (#22C55E)
const Color _secondary         = Color(0xFF22C55E);
const Color _secondaryLight    = Color(0xFFF0FDF4);
const Color _onSecondary       = Color(0xFFFFFFFF);
const Color _onSecondaryLight  = Color(0xFF14532D);

// Tertiary  — Amber (#F59E0B)
const Color _tertiary         = Color(0xFFF59E0B);
const Color _tertiaryLight    = Color(0xFFFFFBEB);
const Color _onTertiary       = Color(0xFFFFFFFF);

// Neutral   — Gray
const Color _gray50  = Color(0xFFF8FAFC);
const Color _gray100 = Color(0xFFF1F5F9);
const Color _gray200 = Color(0xFFE2E8F0);
const Color _gray600 = Color(0xFF475569);
const Color _gray700 = Color(0xFF334155);
const Color _gray900 = Color(0xFF0F172A);

// System
const Color _error   = Color(0xFFEF4444);
const Color _warning = Color(0xFFF59E0B);
const Color _info    = Color(0xFF3B82F6);

// ─── Light Theme ──────────────────────────────────────────────────────────
ColorScheme _buildLightScheme(ColorScheme? dynamicScheme) {
  if (dynamicScheme != null) {
    return dynamicScheme.copyWith(
      primary: _primary,
      onPrimary: _onPrimary,
      primaryContainer: _primaryMid,
      onPrimaryContainer: _onPrimaryLight,
      secondary: _secondary,
      onSecondary: _onSecondary,
      secondaryContainer: _secondaryLight,
      onSecondaryContainer: _onSecondaryLight,
      tertiary: _tertiary,
      onTertiary: _onTertiary,
      tertiaryContainer: _tertiaryLight,
      error: _error,
    );
  }
  return const ColorScheme.light(
    primary:            _primary,
    onPrimary:          _onPrimary,
    primaryContainer:   _primaryMid,
    onPrimaryContainer: _onPrimaryLight,
    secondary:          _secondary,
    onSecondary:        _onSecondary,
    secondaryContainer: _secondaryLight,
    onSecondaryContainer: _onSecondaryLight,
    tertiary:           _tertiary,
    onTertiary:         _onTertiary,
    tertiaryContainer:  _tertiaryLight,
    error:              _error,
    surface:            _gray50,
    onSurface:          _gray900,
    surfaceContainerHighest: _gray200,
  );
}

// ─── Dark Theme ───────────────────────────────────────────────────────────
ColorScheme _buildDarkScheme(ColorScheme? dynamicScheme) {
  if (dynamicScheme != null) {
    return dynamicScheme.copyWith(
      primary: _primary,
      onPrimary: _onPrimary,
      primaryContainer: Color(0xFF1E3A8A),
      onPrimaryContainer: Color(0xFFDBEAFE),
      secondary: _secondary,
      onSecondary: _onSecondary,
      secondaryContainer: Color(0xFF166534),
      onSecondaryContainer: Color(0xFFDCFCE7),
      tertiary: Color(0xFFFCD34D),
      onTertiary: Color(0xFF0F172A),
      tertiaryContainer: Color(0xFF78350F),
      error: Color(0xFFFCA5A5),
    );
  }
  return const ColorScheme.dark(
    primary:            _primary,
    onPrimary:          _onPrimary,
    primaryContainer:   Color(0xFF1E3A8A),
    onPrimaryContainer: Color(0xFFDBEAFE),
    secondary:          _secondary,
    onSecondary:        _onSecondary,
    secondaryContainer: Color(0xFF166534),
    onSecondaryContainer: Color(0xFFDCFCE7),
    tertiary:           Color(0xFFFCD34D),
    onTertiary:         Color(0xFF0F172A),
    tertiaryContainer:  Color(0xFF78350F),
    error:              Color(0xFFFCA5A5),
    surface:            Color(0xFF1E293B),
    onSurface:          Color(0xFFF1F5F9),
    surfaceContainerHighest: Color(0xFF334155),
  );
}

// ─── AppColors Extension ─────────────────────────────────────────────────
// Extends BuildContext to expose warning and info colors anywhere in the tree.
extension AppColors on BuildContext {
  Color get warning => _isDark ? const Color(0xFFFBBF24) : _warning;
  Color get info    => _isDark ? const Color(0xFF38BDF8) : _info;

  bool get _isDark => Theme.of(this).brightness == Brightness.dark;
}

void main() async {
  await Hive.initFlutter();
  await Hive.openBox("LocalDB");
  await Hive.openBox("avatarPrefs");

  await AppTranslations.init();

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Box _settingsBox;
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _settingsBox = Hive.box("LocalDB");
    _isDarkMode = _settingsBox.get(_kDarkModeKey, defaultValue: false);
  }

  void _toggleDarkMode(bool value) {
    setState(() {
      _isDarkMode = value;
      _settingsBox.put(_kDarkModeKey, value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        final lightScheme = _buildLightScheme(lightDynamic);
        final darkScheme = _buildDarkScheme(darkDynamic);

        final manager = _DarkModeManager(
          isDarkMode: _isDarkMode,
          toggleDarkMode: _toggleDarkMode,
          child: Splash(dync: lightScheme),
        );
        AppTheme._manager = manager;

        return MaterialApp(
          title: 'English Learning App',
          locale: AppTranslations.currentLocale,
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en'),
            Locale('vi'),
          ],
          theme: ThemeData(
              fontFamily: 'Ubuntu',
              scaffoldBackgroundColor: _gray50,
              colorScheme: lightScheme,
              useMaterial3: true),
          darkTheme: ThemeData(
              fontFamily: 'Ubuntu',
              scaffoldBackgroundColor: const Color(0xFF1E293B),
              colorScheme: darkScheme,
              brightness: Brightness.dark,
              useMaterial3: true),
          themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
          debugShowCheckedModeBanner: false,
          home: LocaleProvider(
            child: manager,
          ),
        );
      },
    );
  }
}

/// Exposes dark mode state to the entire widget tree without a full rebuild.
class _DarkModeManager extends InheritedWidget {
  final bool isDarkMode;
  final ValueChanged<bool> toggleDarkMode;

  _DarkModeManager({
    required this.isDarkMode,
    required this.toggleDarkMode,
    required super.child,
  });

  static _DarkModeManager? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_DarkModeManager>();
  }

  @override
  bool updateShouldNotify(_DarkModeManager oldWidget) {
    return isDarkMode != oldWidget.isDarkMode;
  }
}

/// Static accessors backed by the global manager reference.
class AppTheme {
  static _DarkModeManager? _manager;

  static bool isDarkMode(BuildContext context) =>
      _manager?.isDarkMode ??
      (_DarkModeManager.of(context)?.isDarkMode ?? false);

  static void toggleDarkMode(BuildContext context, bool value) {
    if (_manager != null) {
      _manager!.toggleDarkMode(value);
    } else {
      _DarkModeManager.of(context)?.toggleDarkMode(value);
    }
  }
}

class LocaleProvider extends StatefulWidget {
  final Widget child;
  const LocaleProvider({super.key, required this.child});

  @override
  State<LocaleProvider> createState() => _LocaleProviderState();
}

class _LocaleProviderState extends State<LocaleProvider> {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

class Splash extends StatefulWidget {
  late ColorScheme dync;
  Splash({required this.dync});

  @override
  SplashState createState() => new SplashState();
}

class SplashState extends State<Splash> with AfterLayoutMixin<Splash> {
  Future checkFirstSeen() async {
    Navigator.of(context).pushReplacement(new MaterialPageRoute(
        builder: (context) => InitPage(
              dync: widget.dync,
            )));
  }

  @override
  void afterFirstLayout(BuildContext context) => checkFirstSeen();

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      backgroundColor: widget.dync.tertiaryContainer,
      body: new Center(child: new Text("📚 📖 ✏️")),
    );
  }
}
