// Sets scan-allowance custom claims on a Firebase Auth user.
//
// Usage:
//   node set_tester_claim.js <UID>          → unlimited scans (tester: true)
//   node set_tester_claim.js <UID> 100      → 100 scans per day (scan_limit: 100)
//   node set_tester_claim.js <UID> clear    → remove claims (back to default limit)
//
// The claim reaches the app when the ID token refreshes — within an hour,
// or immediately after the tester signs out and back in.
//
// Setup:
//   1. npm install firebase-admin
//   2. Download service account key from Firebase Console:
//      Project Settings → Service accounts → Generate new private key
//   3. Save it as serviceAccountKey.json next to this file

const admin = require('firebase-admin');
const serviceAccount = require('./serviceAccountKey.json');

const uid = process.argv[2];
const arg = process.argv[3];

if (!uid) {
  console.error('Usage: node set_tester_claim.js <UID> [daily_limit|clear]');
  process.exit(1);
}

let claims;
let label;
if (arg === undefined) {
  claims = { tester: true };
  label = 'unlimited scans (tester: true)';
} else if (arg === 'clear') {
  claims = null;
  label = 'claims cleared (default limit)';
} else {
  const limit = Number(arg);
  if (!Number.isInteger(limit) || limit <= 0) {
    console.error(`Invalid limit "${arg}" — expected a positive integer or "clear"`);
    process.exit(1);
  }
  claims = { scan_limit: limit };
  label = `${limit} scans per day (scan_limit: ${limit})`;
}

admin.initializeApp({ credential: admin.credential.cert(serviceAccount) });

admin.auth().setCustomUserClaims(uid, claims)
  .then(() => {
    console.log(`✓ ${uid}: ${label}`);
    process.exit(0);
  })
  .catch((err) => {
    console.error('Failed:', err.message);
    process.exit(1);
  });
