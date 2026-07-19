import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Display-only view of the scan counter. The backend is the source of
/// truth: it checks and increments `users/{uid}` on every /analyze call,
/// so this class never writes the counter.
class UsageService {
  static final _firestore = FirebaseFirestore.instance;
  static const _dailyLimit = 3;

  // UTC, to match the server's rollover in usage.ts.
  static String get _today {
    final now = DateTime.now().toUtc();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  static DocumentReference<Map<String, dynamic>>? get _userDoc {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return _firestore.collection('users').doc(uid);
  }

  static Future<int> _todayCount() async {
    final doc = _userDoc;
    if (doc == null) return 0;
    final snap = await doc.get();
    if (!snap.exists) return 0;
    final data = snap.data()!;
    if ((data['last_scan_date'] as String?) != _today) return 0;
    return (data['scans_today'] as int?) ?? 0;
  }

  static Future<int> remainingScans() async {
    try {
      final claims =
          (await FirebaseAuth.instance.currentUser?.getIdTokenResult())?.claims;
      // Unlimited testers: always show the full default allowance.
      if (claims?['tester'] == true) return _dailyLimit;
      // scan_limit claim raises the daily limit (e.g. 100 for testers).
      final limit = (claims?['scan_limit'] as num?)?.toInt() ?? _dailyLimit;
      final count = await _todayCount();
      return (limit - count).clamp(0, limit);
    } catch (_) {
      return _dailyLimit;
    }
  }

  /// Debug-only helper. Fails silently once Firestore rules make the user
  /// doc read-only — reset via Firebase console or the Admin SDK instead.
  static Future<void> resetScans() async {
    try {
      await _userDoc?.delete();
    } catch (_) {}
  }
}
