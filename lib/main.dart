import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/sign_in_screen.dart';
import 'services/history_service.dart';
import 'services/user_preferences.dart';

final RouteObserver<ModalRoute<void>> routeObserver = RouteObserver<ModalRoute<void>>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await Firebase.initializeApp();
  await HistoryService.init();

  final Widget home;
  if (FirebaseAuth.instance.currentUser == null) {
    home = const SignInScreen();
  } else {
    final onboardingDone = await UserPreferences.isOnboardingComplete();
    final termsAccepted = await UserPreferences.isTermsAccepted();
    if (!onboardingDone) {
      home = const OnboardingScreen();
    } else if (!termsAccepted) {
      home = const OnboardingScreen(termsOnly: true);
    } else {
      home = const HomeScreen();
    }
  }

  runApp(DeFindApp(home: home));
}

class DeFindApp extends StatelessWidget {
  final Widget home;
  const DeFindApp({super.key, required this.home});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'deFind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      navigatorObservers: [routeObserver],
      home: home,
    );
  }
}
