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

  /// Scans the user has left to spend right now: purchased credits plus the
  /// free daily allowance not yet used today. Mirrors the server's order in
  /// usage.ts (credits are consumed before free scans). Display-only.
  static Future<int> remainingScans() async {
    try {
      final doc = _userDoc;
      if (doc == null) return _dailyLimit;
      final snap = await doc.get();
      if (!snap.exists) return _dailyLimit;
      final data = snap.data()!;
      // Allowances live on the user doc (written only by the server), so
      // granting one takes effect on the next refresh — no re-login needed.
      if (data['unlimited'] == true) return _dailyLimit;
      final credits = (data['scan_credits'] as num?)?.toInt() ?? 0;
      final usedToday = (data['last_scan_date'] as String?) == _today
          ? (data['scans_today'] as int?) ?? 0
          : 0;
      final freeLeft = (_dailyLimit - usedToday).clamp(0, _dailyLimit);
      return credits + freeLeft;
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
