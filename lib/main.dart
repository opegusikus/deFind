import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/camera_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(const DeFindApp());
}

class DeFindApp extends StatelessWidget {
  const DeFindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'deFind',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CameraScreen(),
    );
  }
}
