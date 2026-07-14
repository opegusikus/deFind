import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../l10n/l10n.dart';
import '../main.dart';
import '../models/history_entry.dart';
import '../services/auth_service.dart';
import '../services/history_service.dart';
import '../services/usage_service.dart';
import '../services/user_preferences.dart';
import '../utils/country_names.dart';
import '../widgets/paywall_sheet.dart';
import 'camera_screen.dart';
import 'onboarding_screen.dart';
import 'result_screen.dart';
import 'sign_in_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  String? _currentCountry;
  String? _homeCountry;
  int _remainingScans = 3;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    _loadData();
  }

  Future<void> _loadData() async {
    final current = await UserPreferences.getCurrentCountry();
    final home = await UserPreferences.getHomeCountry();
    final remaining = await UsageService.remainingScans();
    if (mounted) {
      setState(() {
        _currentCountry = current;
        _homeCountry = home;
        _remainingScans = remaining;
      });
    }
  }

  Future<void> _loadCountries() => _loadData();

  void _showHistory(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _HistorySheet(
        onTap: (entry) {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ResultScreen(
                imageFile: File(entry.imagePath),
                historyEntry: entry,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final localizedMap = buildLocalizedCountryMap(l10n);
    final currentDisplay = _currentCountry != null
        ? (localizedMap[_currentCountry] ?? _currentCountry)
        : null;
    final homeDisplay = _homeCountry != null
        ? (localizedMap[_homeCountry] ?? _homeCountry)
        : null;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: colorScheme.surface,
      drawer: const _SettingsDrawer(),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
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
                    l10n.homeTagline(homeDisplay ?? l10n.homeHomeLabel),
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
                      onPressed: () async {
                        if (_remainingScans <= 0) {
                          await PaywallSheet.show(context);
                          return;
                        }
                        await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CameraScreen()),
                        );
                        _loadData();
                      },
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: Text(l10n.homeCameraButton),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text(
                      _remainingScans > 0
                          ? l10n.homeScansRemaining(_remainingScans)
                          : l10n.homeNoScansRemaining,
                      style: TextStyle(
                        fontSize: 12,
                        color: _remainingScans > 0
                            ? colorScheme.onSurfaceVariant
                            : colorScheme.error,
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
                              label: l10n.homeCurrentLabel,
                              country: currentDisplay,
                              colorScheme: colorScheme,
                            ),
                            const SizedBox(height: 2),
                            _CountryRow(
                              icon: Icons.home_outlined,
                              label: l10n.homeHomeLabel,
                              country: homeDisplay,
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
                        child: Text(l10n.homeChangeButton),
                      ),
                    ],
                  ),
                  if (kDebugMode) ...[
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          await UsageService.resetScans();
                          await _loadData();
                        },
                        icon: const Icon(Icons.refresh, size: 18),
                        label: Text(l10n.homeResetScansButton),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          foregroundColor: colorScheme.error,
                          side: BorderSide(color: colorScheme.error.withValues(alpha: 0.5)),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _showHistory(context),
                      icon: const Icon(Icons.history),
                      label: Text(l10n.homeHistoryButton),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            Positioned(
              top: 8,
              left: 0,
              child: IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => _scaffoldKey.currentState!.openDrawer(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsDrawer extends StatelessWidget {
  const _SettingsDrawer();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    final user = FirebaseAuth.instance.currentUser;
    final initial = (user?.displayName?.isNotEmpty == true
            ? user!.displayName!
            : user?.email ?? '?')
        .substring(0, 1)
        .toUpperCase();

    return Drawer(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
              child: Row(
                children: [
                  Text(
                    l10n.settingsTitle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                l10n.settingsAccount,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
                backgroundImage: user?.photoURL != null
                    ? NetworkImage(user!.photoURL!)
                    : null,
                child: user?.photoURL == null ? Text(initial) : null,
              ),
              title: Text(
                user?.displayName ?? user?.email ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: user?.displayName != null
                  ? Text(
                      user!.email ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )
                  : null,
            ),
            const SizedBox(height: 16),
            const Divider(height: 1),
            _LanguageSelector(l10n: l10n),
            const Spacer(),
            const Divider(height: 1),
            ListTile(
              leading: Icon(Icons.delete_outline, color: colorScheme.error),
              title: Text(
                l10n.settingsDeleteAccount,
                style: TextStyle(color: colorScheme.error),
              ),
              onTap: () {
                Navigator.pop(context);
                showDialog<void>(
                  context: context,
                  builder: (_) => const _DeleteAccountDialog(),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.logout, color: colorScheme.error),
              title: Text(
                l10n.settingsLogout,
                style: TextStyle(color: colorScheme.error),
              ),
              onTap: () async {
                Navigator.pop(context);
                await FirebaseAuth.instance.signOut();
                if (context.mounted) {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const SignInScreen()),
                    (_) => false,
                  );
                }
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _passwordController = TextEditingController();
  bool _loading = false;
  bool _obscure = true;
  String? _error;
  late final bool _isGoogleUser;

  @override
  void initState() {
    super.initState();
    final providers = FirebaseAuth.instance.currentUser?.providerData
            .map((p) => p.providerId)
            .toList() ??
        [];
    _isGoogleUser = providers.contains('google.com');
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await AuthService.deleteAccount(
        password: _isGoogleUser ? null : _passwordController.text,
      );
      await HistoryService.clearAll();
      await UserPreferences.clear();
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const SignInScreen()),
        (_) => false,
      );
    } on FirebaseAuthException catch (e) {
      setState(() {
        _loading = false;
        _error = _mapError(e);
      });
    } catch (e) {
      if (e.toString().contains('cancelled')) {
        setState(() => _loading = false);
        return;
      }
      setState(() {
        _loading = false;
        _error = context.l10n.authErrorUnknown;
      });
    }
  }

  String _mapError(FirebaseAuthException e) {
    final l10n = context.l10n;
    return switch (e.code) {
      'wrong-password' || 'invalid-credential' => l10n.authErrorWrongPassword,
      'network-request-failed' => l10n.authErrorNetworkFailed,
      'too-many-requests' => l10n.authErrorTooManyRequests,
      _ => l10n.authErrorUnknown,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(l10n.deleteAccountTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.deleteAccountBody),
          if (!_isGoogleUser) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: l10n.deleteAccountPasswordLabel,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: TextStyle(color: colorScheme.error, fontSize: 13)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _loading ? null : () => Navigator.pop(context),
          child: Text(l10n.onboardingCancel),
        ),
        FilledButton(
          onPressed: _loading ? null : _confirm,
          style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
          child: _loading
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : Text(l10n.deleteAccountConfirm),
        ),
      ],
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  final AppLocalizations l10n;
  const _LanguageSelector({required this.l10n});

  static const _codes = ['en', 'uk', 'ja', 'pt'];

  String _label(AppLocalizations l10n, String code) => switch (code) {
        'en' => l10n.langEnglish,
        'uk' => l10n.langUkrainian,
        'ja' => l10n.langJapanese,
        'pt' => l10n.langPortuguese,
        _ => code,
      };

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale?>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        final currentCode = locale?.languageCode ?? Localizations.localeOf(context).languageCode;
        return ListTile(
          leading: const Icon(Icons.language),
          title: Text(l10n.settingsLanguage),
          trailing: DropdownButton<String>(
            value: currentCode,
            underline: const SizedBox.shrink(),
            items: _codes
                .map((code) => DropdownMenuItem(
                      value: code,
                      child: Text(_label(l10n, code)),
                    ))
                .toList(),
            onChanged: (value) async {
              if (value == null) return;
              appLocale.value = Locale(value);
              await UserPreferences.setLocale(value);
            },
          ),
        );
      },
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
          country ?? '-',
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

class _HistorySheet extends StatelessWidget {
  final void Function(HistoryEntry entry) onTap;

  const _HistorySheet({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final entries = HistoryService.getAll();
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = context.l10n;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Text(l10n.homeHistoryButton, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Expanded(
              child: entries.isEmpty
                  ? Center(
                      child: Text(
                        l10n.historyEmpty,
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    )
                  : ListView.separated(
                      controller: scrollController,
                      itemCount: entries.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (_, i) {
                        final entry = entries[i];
                        return ListTile(
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: Image.file(
                              File(entry.imagePath),
                              width: 48,
                              height: 48,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.broken_image_outlined,
                                size: 48,
                              ),
                            ),
                          ),
                          title: Text(
                            entry.originalName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            entry.translatedName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () => onTap(entry),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
