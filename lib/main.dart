import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'services/history_service.dart';
import 'services/user_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await HistoryService.init();

  final onboardingDone = await UserPreferences.isOnboardingComplete();
  final termsAccepted = await UserPreferences.isTermsAccepted();

  final Widget home;
  if (!onboardingDone) {
    home = const OnboardingScreen();
  } else if (!termsAccepted) {
    home = const OnboardingScreen(termsOnly: true);
  } else {
    home = const HomeScreen();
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
      home: home,
    );
  }
}
