import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'l10n/l10n.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/history_service.dart';
import 'services/user_preferences.dart';

final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();
final ValueNotifier<Locale?> appLocale = ValueNotifier(null);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Firebase.initializeApp();
  await HistoryService.init();

  final savedLocale = await UserPreferences.getLocale();
  if (savedLocale != null) {
    appLocale.value = Locale(savedLocale);
  }

  final Widget home;
  final termsAccepted = await UserPreferences.isTermsAccepted();
  if (!termsAccepted) {
    // Terms/Privacy must be accepted before sign-in - no network calls
    // (including auth) should happen before the user has consented.
    home = const OnboardingScreen(termsOnly: true);
  } else if (FirebaseAuth.instance.currentUser == null) {
    home = const SignInScreen();
  } else {
    final onboardingDone = await UserPreferences.isOnboardingComplete();
    if (!onboardingDone) {
      home = const OnboardingScreen(skipTerms: true);
    } else {
      home = const HomeScreen();
    }
  }

  runApp(DeFindApp(home: home));
}

class DeFindApp extends StatefulWidget {
  final Widget home;
  const DeFindApp({super.key, required this.home});

  @override
  State<DeFindApp> createState() => _DeFindAppState();
}

class _DeFindAppState extends State<DeFindApp> {
  @override
  void initState() {
    super.initState();
    appLocale.addListener(_onLocaleChanged);
  }

  @override
  void dispose() {
    appLocale.removeListener(_onLocaleChanged);
    super.dispose();
  }

  void _onLocaleChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'deFind',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: appLocale.value,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      navigatorObservers: [routeObserver],
      home: widget.home,
    );
  }
}
