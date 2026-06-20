import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UsageService {
  static final _firestore = FirebaseFirestore.instance;
  static const _dailyLimit = 3;

  static String get _today {
    final now = DateTime.now();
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

  static Future<bool> canScan() async {
    try {
      return await _todayCount() < _dailyLimit;
    } catch (_) {
      return true;
    }
  }

  static Future<int> remainingScans() async {
    try {
      final count = await _todayCount();
      return (_dailyLimit - count).clamp(0, _dailyLimit);
    } catch (_) {
      return _dailyLimit;
    }
  }

  static Future<void> resetScans() async {
    await _userDoc?.delete();
  }

  static Future<void> recordScan() async {
    final doc = _userDoc;
    if (doc == null) return;
    final snap = await doc.get();
    final today = _today;
    final sameDay = snap.exists &&
        (snap.data()!['last_scan_date'] as String?) == today;
    if (sameDay) {
      await doc.update({
        'scans_today': FieldValue.increment(1),
      });
    } else {
      await doc.set({
        'scans_today': 1,
        'last_scan_date': today,
      }, SetOptions(merge: true));
    }
  }
}
