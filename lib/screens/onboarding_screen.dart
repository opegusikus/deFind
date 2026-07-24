import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';
import '../l10n/l10n.dart';
import '../services/user_preferences.dart';
import '../utils/country_names.dart';
import 'home_screen.dart';
import 'sign_in_screen.dart';

class OnboardingScreen extends StatefulWidget {
  /// Editing existing location settings - skips the terms page.
  final bool allowSkip;
  /// Show only the terms page when the policy was updated.
  final bool termsOnly;
  /// Terms were already accepted before sign-in - skip straight to location.
  final bool skipTerms;

  const OnboardingScreen({
    super.key,
    this.allowSkip = false,
    this.termsOnly = false,
    this.skipTerms = false,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late int _step;
  late final PageController _pageController;

  // ISO 3166-1 alpha-2 codes, e.g. "JP", "UA". Null until selected.
  String? _selectedCurrent;
  String? _selectedHome;
  bool _detecting = false;
  bool _locationError = false;
  TextEditingController? _currentFieldController;
  TextEditingController? _homeFieldController;

  bool _termsAccepted = false;
  bool _privacyAccepted = false;

  // Rebuilt whenever the locale changes.
  Map<String, String> _localizedMap = const {};

  // Step layout:
  //   0 - Terms & Privacy  (skipped when allowSkip)
  //   1 - Current location (skipped when termsOnly)
  //   2 - Home country     (skipped when termsOnly)

  bool get _skipsTermsStep => widget.allowSkip || widget.skipTerms;

  int get _firstStep => _skipsTermsStep ? 1 : 0;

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
    } else if (widget.skipTerms) {
      _termsAccepted = true;
      _privacyAccepted = true;
      // Landing directly on the location step (terms accepted pre-sign-in) -
      // normally auto-detection kicks off in _advance() when transitioning
      // into step 1, but that transition never happens here.
      _detecting = true;
      _detectCurrentCountry();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _localizedMap = buildLocalizedCountryMap(context.l10n);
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
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        debugPrint('[location] permission denied: $permission');
      } else {
        final position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.low,
            timeLimit: Duration(seconds: 30),
          ),
        );
        debugPrint('[location] lat=${position.latitude} lng=${position.longitude}');
        final placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        final iso = placemarks.firstOrNull?.isoCountryCode;
        debugPrint('[location] iso=$iso');
        if (iso != null && _localizedMap.containsKey(iso)) {
          debugPrint('[location] country=${_localizedMap[iso]}');
          if (mounted) {
            setState(() => _detecting = false);
            _setCountry(iso, isCurrent: true);
            return;
          }
        }
      }
    } catch (e) {
      debugPrint('[location] error: $e');
    }
    if (mounted) {
      setState(() {
        _detecting = false;
        _locationError = true;
      });
    }
  }

  void _setCountry(String iso, {required bool isCurrent}) {
    setState(() {
      if (isCurrent) {
        _selectedCurrent = iso;
      } else {
        _selectedHome = iso;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final display = _localizedMap[iso] ?? iso;
      if (isCurrent) {
        _currentFieldController?.text = display;
      } else {
        _homeFieldController?.text = display;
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
      return;
    }
    // termsOnly is shown both pre-sign-in (fresh install) and post-sign-in
    // (policy version bump) - only the former should route to sign-in next.
    if (widget.termsOnly && FirebaseAuth.instance.currentUser == null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SignInScreen()),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final showBackButton = _step > _firstStep && !widget.termsOnly;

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
                    _buildStepTerms(colorScheme, l10n),
                    _buildStepLocation(colorScheme, l10n),
                    _buildStepHome(colorScheme, l10n),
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
                              ? l10n.onboardingContinue
                              : l10n.onboardingNext,
                        ),
                      ),
                    ),
                    if (widget.allowSkip && _step == _firstStep) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(l10n.onboardingCancel),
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
    final dots = _skipsTermsStep ? [1, 2] : [0, 1, 2];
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

  Widget _buildStepTerms(ColorScheme colorScheme, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.termsOnly ? l10n.onboardingTermsUpdatedTitle : l10n.onboardingBeforeStartTitle,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.termsOnly ? l10n.onboardingTermsUpdatedBody : l10n.onboardingTermsBody,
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
            label: l10n.onboardingIAccept,
            linkText: l10n.onboardingTermsLink,
            urlEnvKey: 'TERMS_URL',
            colorScheme: colorScheme,
          ),
          const SizedBox(height: 8),
          _buildConsentRow(
            accepted: _privacyAccepted,
            onChanged: (v) => setState(() => _privacyAccepted = v ?? false),
            label: l10n.onboardingIAccept,
            linkText: l10n.onboardingPrivacyLink,
            urlEnvKey: 'PRIVACY_URL',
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
    required String urlEnvKey,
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
                onTap: () => _openUrl(urlEnvKey),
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

  Future<void> _openUrl(String envKey) async {
    final raw = dotenv.maybeGet(envKey);
    if (raw == null || raw.isEmpty || raw == 'https://') return;
    final uri = Uri.tryParse(raw);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Widget _buildStepLocation(ColorScheme colorScheme, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.onboardingWhereAreYou,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingLocationSubtitle,
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildAutocomplete(
            label: l10n.onboardingCurrentCountry,
            icon: Icons.location_on_outlined,
            enabled: !_detecting,
            initialValue: _selectedCurrent,
            onControllerReady: (c) => _currentFieldController = c,
            onSelected: (iso) => _setCountry(iso, isCurrent: true),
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
                  l10n.onboardingDetectingLocation,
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
                  l10n.onboardingLocationError,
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
                        l10n.onboardingRetry,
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

  Widget _buildStepHome(ColorScheme colorScheme, AppLocalizations l10n) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.onboardingWhatsYourHome,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l10n.onboardingHomeSubtitle,
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          _buildAutocomplete(
            label: l10n.onboardingHomeCountry,
            icon: Icons.home_outlined,
            initialValue: _selectedHome,
            onControllerReady: (c) => _homeFieldController = c,
            onSelected: (iso) => _setCountry(iso, isCurrent: false),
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
      displayStringForOption: (iso) => _localizedMap[iso] ?? iso,
      optionsBuilder: (value) {
        final query = value.text.toLowerCase();
        if (query.isEmpty) return _localizedMap.keys;
        return _localizedMap.keys.where(
          (iso) => (_localizedMap[iso] ?? iso).toLowerCase().contains(query),
        );
      },
      onSelected: onSelected,
      fieldViewBuilder: (ctx, controller, focusNode, onSubmit) {
        onControllerReady(controller);
        if (initialValue != null && controller.text.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (controller.text.isEmpty) {
              controller.text = _localizedMap[initialValue] ?? initialValue;
            }
          });
        }
        return TextField(
          controller: controller,
          focusNode: focusNode,
          enabled: enabled,
          decoration: InputDecoration(
            labelText: label,
            hintText: context.l10n.onboardingStartTyping,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            prefixIcon: Icon(icon),
          ),
          onChanged: (v) {
            if (!_localizedMap.containsValue(v)) onTextChanged(v);
          },
        );
      },
      optionsViewBuilder: (ctx, onSelected, options) {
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
                  final iso = options.elementAt(index);
                  return ListTile(
                    title: Text(_localizedMap[iso] ?? iso),
                    onTap: () => onSelected(iso),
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
