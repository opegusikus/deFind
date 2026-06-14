import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../services/user_preferences.dart';
import 'home_screen.dart';

const List<String> kCountries = [
  'Afghanistan', 'Albania', 'Algeria', 'Argentina', 'Armenia', 'Australia',
  'Austria', 'Azerbaijan', 'Belarus', 'Belgium', 'Bolivia', 'Bosnia and Herzegovina',
  'Brazil', 'Bulgaria', 'Canada', 'Chile', 'China', 'Colombia', 'Croatia',
  'Czech Republic', 'Denmark', 'Ecuador', 'Egypt', 'Estonia', 'Ethiopia',
  'Finland', 'France', 'Georgia', 'Germany', 'Ghana', 'Greece', 'Hungary',
  'India', 'Indonesia', 'Iran', 'Iraq', 'Ireland', 'Israel', 'Italy',
  'Japan', 'Jordan', 'Kazakhstan', 'Kenya', 'Latvia', 'Lithuania', 'Luxembourg',
  'Malaysia', 'Mexico', 'Moldova', 'Morocco', 'Netherlands', 'New Zealand',
  'Nigeria', 'Norway', 'Pakistan', 'Peru', 'Philippines', 'Poland', 'Portugal',
  'Romania', 'Russia', 'Saudi Arabia', 'Serbia', 'Singapore', 'Slovakia',
  'Slovenia', 'South Africa', 'South Korea', 'Spain', 'Sweden', 'Switzerland',
  'Taiwan', 'Thailand', 'Turkey', 'Ukraine', 'United Arab Emirates',
  'United Kingdom', 'United States', 'Uzbekistan', 'Venezuela', 'Vietnam',
];

class OnboardingScreen extends StatefulWidget {
  final bool allowSkip;
  const OnboardingScreen({super.key, this.allowSkip = false});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _step = 0;
  late final PageController _pageController;

  String? _selectedCurrent;
  String? _selectedHome;
  bool _detecting = false;
  bool _locationError = false;
  TextEditingController? _currentFieldController;
  TextEditingController? _homeFieldController;

  bool get _canAdvance => _step == 0
      ? _selectedCurrent != null && !_detecting
      : _selectedHome != null;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    if (widget.allowSkip) {
      _loadExisting();
    } else {
      setState(() => _detecting = true);
      _detectCurrentCountry();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    final current = await UserPreferences.getCurrentCountry();
    final home = await UserPreferences.getHomeCountry();
    if (!mounted) return;
    if (current != null) _setCountry(current, isCurrent: true);
    if (home != null) _setCountry(home, isCurrent: false);
  }

  Future<void> _detectCurrentCountry() async {
    try {
      final response = await http
          .get(Uri.parse('https://ipapi.co/json/'))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final name = data['country_name'] as String?;
        if (name != null) {
          final matched = kCountries.firstWhere(
            (c) => c.toLowerCase() == name.toLowerCase(),
            orElse: () => '',
          );
          if (matched.isNotEmpty && mounted) {
            setState(() => _detecting = false);
            _setCountry(matched, isCurrent: true);
            return;
          }
        }
      }
    } catch (_) {}
    if (mounted) {
      setState(() {
        _detecting = false;
        _locationError = true;
      });
    }
  }

  void _setCountry(String country, {required bool isCurrent}) {
    setState(() {
      if (isCurrent) {
        _selectedCurrent = country;
      } else {
        _selectedHome = country;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isCurrent) {
        _currentFieldController?.text = country;
      } else {
        _homeFieldController?.text = country;
      }
    });
  }

  void _advance() {
    if (_step == 0) {
      setState(() => _step = 1);
      _pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      _confirm();
    }
  }

  void _goBack() {
    setState(() => _step = 0);
    _pageController.animateToPage(
      0,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _confirm() async {
    if (!_canAdvance) return;
    await UserPreferences.setCurrentCountry(_selectedCurrent!);
    await UserPreferences.setHomeCountry(_selectedHome!);
    if (!mounted) return;
    if (widget.allowSkip) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return PopScope(
      canPop: _step == 0 && widget.allowSkip,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) _goBack();
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 16, 32, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 40,
                      child: _step == 1
                          ? IconButton(
                              onPressed: _goBack,
                              icon: const Icon(Icons.arrow_back),
                              padding: EdgeInsets.zero,
                              alignment: Alignment.centerLeft,
                            )
                          : null,
                    ),
                    const SizedBox(height: 8),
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
                    const SizedBox(height: 20),
                    _buildProgressDots(colorScheme),
                  ],
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildStep0(colorScheme),
                    _buildStep1(colorScheme),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 8, 32, 24),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _canAdvance ? _advance : null,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          textStyle: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        child: Text(_step == 0 ? 'Далі' : 'Продовжити'),
                      ),
                    ),
                    if (widget.allowSkip && _step == 0) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Скасувати'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDots(ColorScheme colorScheme) {
    return Row(
      children: [
        _buildDot(active: _step == 0, colorScheme: colorScheme),
        const SizedBox(width: 6),
        _buildDot(active: _step == 1, colorScheme: colorScheme),
      ],
    );
  }

  Widget _buildDot({required bool active, required ColorScheme colorScheme}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: active ? 20 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? colorScheme.primary : colorScheme.outlineVariant,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildStep0(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Де ти зараз?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Підкажи свою поточну локацію — ми спробуємо визначити її автоматично.',
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildAutocomplete(
            label: 'Поточна країна',
            icon: Icons.location_on_outlined,
            enabled: !_detecting,
            onControllerReady: (c) => _currentFieldController = c,
            onSelected: (v) => setState(() => _selectedCurrent = v),
            onTextChanged: (_) => setState(() => _selectedCurrent = null),
          ),
          const SizedBox(height: 12),
          if (_detecting)
            Row(
              children: [
                SizedBox(
                  width: 12,
                  height: 12,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Detecting location…',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            )
          else if (_locationError)
            Row(
              children: [
                Icon(Icons.location_off,
                    size: 12, color: colorScheme.onSurfaceVariant),
                const SizedBox(width: 6),
                Text(
                  'Could not detect — enter manually',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildStep1(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Твоя рідна країна?',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Ми знайдемо аналоги товарів, доступні саме там.',
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildAutocomplete(
            label: 'Дім',
            icon: Icons.home_outlined,
            onControllerReady: (c) => _homeFieldController = c,
            onSelected: (v) => setState(() => _selectedHome = v),
            onTextChanged: (_) => setState(() => _selectedHome = null),
          ),
        ],
      ),
    );
  }

  Widget _buildAutocomplete({
    required String label,
    required IconData icon,
    required void Function(TextEditingController) onControllerReady,
    required void Function(String) onSelected,
    required void Function(String) onTextChanged,
    bool enabled = true,
  }) {
    return Autocomplete<String>(
      optionsBuilder: (value) {
        if (value.text.isEmpty) return kCountries;
        return kCountries.where(
          (c) => c.toLowerCase().contains(value.text.toLowerCase()),
        );
      },
      onSelected: onSelected,
      fieldViewBuilder: (context, controller, focusNode, onSubmit) {
        onControllerReady(controller);
        return TextField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          decoration: InputDecoration(
            labelText: label,
            hintText: 'Start typing…',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: Icon(icon),
          ),
          onChanged: (v) {
            if (!kCountries.contains(v)) onTextChanged(v);
          },
        );
      },
      optionsViewBuilder: (context, onSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (_, index) {
                  final option = options.elementAt(index);
                  return ListTile(
                    title: Text(option),
                    onTap: () => onSelected(option),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
