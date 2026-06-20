import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../main.dart';
import '../models/history_entry.dart';
import '../services/api_service.dart';
import '../services/history_service.dart';
import '../services/usage_service.dart';
import '../services/user_preferences.dart';
import '../widgets/paywall_sheet.dart';
import 'camera_screen.dart';
import 'onboarding_screen.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {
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
                'Сфотографуй будь-який товар - отримай назву українською та місцевий аналог.',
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
              const SizedBox(height: 6),
              Center(
                child: Text(
                  _remainingScans > 0
                      ? '$_remainingScans free scan${_remainingScans == 1 ? '' : 's'} remaining today'
                      : 'No free scans remaining today',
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
              if (kDebugMode) ...[
                const SizedBox(height: 8),
                CheckboxListTile(
                  value: kMockMode,
                  onChanged: (v) => setState(() => kMockMode = v ?? kMockMode),
                  title: const Text('Mock mode'),
                  subtitle: const Text('Skip API call, use fake result'),
                  controlAffinity: ListTileControlAffinity.leading,
                  contentPadding: EdgeInsets.zero,
                ),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await UsageService.resetScans();
                      await _loadData();
                    },
                    icon: const Icon(Icons.refresh, size: 18),
                    label: const Text('Reset scan limit'),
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
                  label: const Text('History'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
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
            Text('History', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Expanded(
              child: entries.isEmpty
                  ? Center(
                      child: Text(
                        'No scans yet',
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
