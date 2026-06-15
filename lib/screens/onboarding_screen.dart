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
  /// Editing existing location settings - skips the terms page.
  final bool allowSkip;
  /// Show only the terms page when the policy was updated.
  final bool termsOnly;

  const OnboardingScreen({
    super.key,
    this.allowSkip = false,
    this.termsOnly = false,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late int _step;
  late final PageController _pageController;

  String? _selectedCurrent;
  String? _selectedHome;
  bool _detecting = false;
  bool _locationError = false;
  TextEditingController? _currentFieldController;
  TextEditingController? _homeFieldController;

  bool _termsAccepted = false;
  bool _privacyAccepted = false;

  // Step layout:
  //   0 - Terms & Privacy  (skipped when allowSkip)
  //   1 - Current location (skipped when termsOnly)
  //   2 - Home country     (skipped when termsOnly)

  int get _firstStep => widget.allowSkip ? 1 : 0;

  bool get _canAdvance {
    if (_step == 0) return _termsAccepted && _privacyAccepted;
    if (_step == 1) return _selectedCurrent != null && !_detecting;
    return _selectedHome != null;
  }

  @override
  void initState() {
    super.initState();
    _step = _firstStep;
    _pageController = PageController(initialPage: _firstStep);

    if (widget.allowSkip) {
      _termsAccepted = true;
      _privacyAccepted = true;
      _loadExisting();
    }
    // For termsOnly and first-install, location detection starts when the
    // user advances from the terms page to the location page.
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

  void _retryDetection() {
    setState(() {
      _detecting = true;
      _locationError = false;
    });
    _detectCurrentCountry();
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
    if (widget.termsOnly || _step == 2) {
      _confirm();
      return;
    }
    final next = _step + 1;
    setState(() => _step = next);
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
    // Start location detection the moment the user lands on the location page.
    if (next == 1 && !_detecting && _selectedCurrent == null && !_locationError) {
      setState(() => _detecting = true);
      _detectCurrentCountry();
    }
  }

  void _goBack() {
    final prev = _step - 1;
    setState(() => _step = prev);
    _pageController.animateToPage(
      prev,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _confirm() async {
    if (!_canAdvance) return;
    await UserPreferences.setTermsAccepted();
    if (!widget.termsOnly) {
      await UserPreferences.setCurrentCountry(_selectedCurrent!);
      await UserPreferences.setHomeCountry(_selectedHome!);
    }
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
    final showBackButton =
        _step > _firstStep && !widget.termsOnly;

    return PopScope(
      canPop: widget.allowSkip && _step == _firstStep,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && showBackButton) _goBack();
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
                      child: showBackButton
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
                    if (!widget.termsOnly) _buildProgressDots(colorScheme),
                  ],
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _buildStepTerms(colorScheme),
                    _buildStepLocation(colorScheme),
                    _buildStepHome(colorScheme),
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
                        child: Text(
                          (widget.termsOnly || _step == 2)
                              ? 'Продовжити'
                              : 'Далі',
                        ),
                      ),
                    ),
                    if (widget.allowSkip && _step == _firstStep) ...[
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
    // allowSkip skips step 0, so show 2 dots; otherwise 3.
    final dots = widget.allowSkip
        ? [1, 2]
        : [0, 1, 2];
    return Row(
      children: [
        for (int i = 0; i < dots.length; i++) ...[
          if (i > 0) const SizedBox(width: 6),
          _buildDot(active: _step == dots[i], colorScheme: colorScheme),
        ],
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

  Widget _buildStepTerms(ColorScheme colorScheme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.termsOnly ? 'Оновлення умов' : 'Перед початком',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.termsOnly
                ? 'Наші документи були оновлені. Будь ласка, ознайомся та прийми їх.'
                : 'Будь ласка, ознайомся з документами та прийми їх.',
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 32),
          _buildConsentRow(
            accepted: _termsAccepted,
            onChanged: (v) => setState(() => _termsAccepted = v ?? false),
            label: 'Я приймаю ',
            linkText: 'Умови використання',
            colorScheme: colorScheme,
          ),
          const SizedBox(height: 8),
          _buildConsentRow(
            accepted: _privacyAccepted,
            onChanged: (v) => setState(() => _privacyAccepted = v ?? false),
            label: 'Я приймаю ',
            linkText: 'Політику конфіденційності',
            colorScheme: colorScheme,
          ),
        ],
      ),
    );
  }

  Widget _buildConsentRow({
    required bool accepted,
    required void Function(bool?) onChanged,
    required String label,
    required String linkText,
    required ColorScheme colorScheme,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          value: accepted,
          onChanged: onChanged,
          visualDensity: VisualDensity.compact,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 15, color: colorScheme.onSurface),
              ),
              GestureDetector(
                onTap: () {
                  // TODO: open link
                },
                child: Text(
                  linkText,
                  style: TextStyle(
                    fontSize: 15,
                    color: colorScheme.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: colorScheme.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStepLocation(ColorScheme colorScheme) {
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
            'Підкажи свою поточну локацію - ми спробуємо визначити її автоматично.',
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
            initialValue: _selectedCurrent,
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
                  'Could not detect - enter manually',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _retryDetection,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh,
                          size: 12, color: colorScheme.primary),
                      const SizedBox(width: 2),
                      Text(
                        'Retry',
                        style: TextStyle(
                          fontSize: 12,
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildStepHome(ColorScheme colorScheme) {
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
            initialValue: _selectedHome,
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
    String? initialValue,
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
        if (initialValue != null && controller.text.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (controller.text.isEmpty) controller.text = initialValue;
          });
        }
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
