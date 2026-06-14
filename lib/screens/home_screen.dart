import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/user_preferences.dart';
import 'camera_screen.dart';
import 'onboarding_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _currentCountry;
  String? _homeCountry;

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  Future<void> _loadCountries() async {
    final current = await UserPreferences.getCurrentCountry();
    final home = await UserPreferences.getHomeCountry();
    if (mounted) {
      setState(() {
        _currentCountry = current;
        _homeCountry = home;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 2),
              Text(
                'de',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary,
                  height: 1,
                ),
              ),
              Text(
                'Find',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.w800,
                  color: colorScheme.onSurface,
                  height: 1,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Сфотографуй будь-який товар — отримай назву українською та місцевий аналог.',
                style: TextStyle(
                  fontSize: 18,
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CameraScreen()),
                  ),
                  icon: const Icon(Icons.camera_alt_outlined),
                  label: const Text('Відкрити камеру'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CountryRow(
                          icon: Icons.location_on_outlined,
                          label: 'Зараз',
                          country: _currentCountry,
                          colorScheme: colorScheme,
                        ),
                        const SizedBox(height: 2),
                        _CountryRow(
                          icon: Icons.home_outlined,
                          label: 'Дім',
                          country: _homeCountry,
                          colorScheme: colorScheme,
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OnboardingScreen(allowSkip: true),
                        ),
                      );
                      _loadCountries();
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Змінити'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                value: kMockMode,
                onChanged: (v) => setState(() => kMockMode = v ?? kMockMode),
                title: const Text('Mock mode'),
                subtitle: const Text('Skip API call, use fake result'),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? country;
  final ColorScheme colorScheme;

  const _CountryRow({
    required this.icon,
    required this.label,
    required this.country,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: colorScheme.onSurfaceVariant),
        const SizedBox(width: 5),
        Text(
          '$label: ',
          style: TextStyle(fontSize: 13, color: colorScheme.onSurfaceVariant),
        ),
        Text(
          country ?? '—',
          style: TextStyle(
            fontSize: 13,
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
