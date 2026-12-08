# SpellBD (বানান একাডেমি)

An offline-first Bangla-to-English spelling trainer Flutter application designed to guide Bengali speakers from foundational vocabulary to advanced English spelling proficiency.

---

## 🌟 Key Features

1. **Local-First & 100% Offline**:
   - Completely functional without internet or Firebase.
   - Built on Drift (SQLite) with strict schema versioning and transactional integrity.
2. **Pedagogical Core & Spaced Repetition**:
   - 718 curated words categorized across 10 progressive levels in `assets/words/level_01.json` through `level_10.json`.
   - 3 free attempts per word with progressive hints (letter count, first letter, example context).
   - Dedicated **Review Mode** utilizing a 1-day, 3-day, 7-day spaced repetition schedule.
   - 70% level mastery threshold to unlock subsequent levels.
3. **Gamified Credit Economy**:
   - +2 Credits earned the first time a **HARD** word is mastered.
   - 7-day active streak completion awards +10 credits.
   - Maximum wallet cap of 100 credits (`AppConfig.maxBalance`).
   - Paid retry: After 3 failed attempts, learners can spend 1 credit for 1 extra attempt.
   - Full credit ledger history with mathematically verified balance invariants.
4. **Daily Habits & Streaks**:
   - An active day requires at least 10 distinct word attempts.
   - Anti-clock tampering guard ignores clock rollbacks.
   - Daily practice notifications (default 8:00 PM) with Android 13+ permission support.
5. **Verifiable Certificates & Badges**:
   - Cryptographic-style Certificate IDs (`SPL-500-XXXXXX` and `SPL-1000-XXXXXX`).
   - Learner name locked once the first certificate is achieved.
   - High-resolution PNG export via `RepaintBoundary` and native share sheet via `share_plus`.
   - 100 & 250 word milestone badges.
6. **Dual Audio Support**:
   - Plays bundled MP3 pronunciations (`assets/audio/{wordId}.mp3`) with `just_audio`.
   - Automatic offline text-to-speech fallback with `flutter_tts` if audio is not present.
7. **Comprehensive Settings & Polish**:
   - Dark mode and light mode support.
   - Sound effects and haptic vibration toggles.
   - Bengali (default) and English localization via Flutter ARB files (`lib/l10n/`).
   - 3-slide introductory onboarding with name setup.

---

## 🛠️ Developer Tools (Debug Only)

In debug builds (`kDebugMode`), a secret developer panel is accessible via the **Bug Icon** in the top AppBar on the Home screen:
- **Add Credits**: Quick buttons to inject +10 or +50 credits.
- **Fast-Forward Milestones**: Instantly sets mastered words to 495 or 995 to test 500/1000 certificate issuance.
- **Simulate Streaks**: Generates 6 prior active days with 10 attempts each to test 7-day streak rewards and dialogs.
- **Factory Reset**: Clears and reseeds database to fresh state.

---

## 💾 Android Auto-Backup & Limitations

Android Auto-Backup is enabled in `android/app/src/main/AndroidManifest.xml` via `android:allowBackup="true"` and `android:fullBackupContent="true"`.

### How It Works:
- Automatically uploads app data (including Drift SQLite database and user preferences) to the user's private Google Drive storage.
- Restores automatically when installing the app on a new device with the same Google Account.

### Limitations:
- **Android Version**: Requires Android 6.0 (API level 23) or higher.
- **Backup Triggers**: Android OS controls backup execution; it typically occurs only once every 24 hours when the device is idle, charging, and connected to Wi-Fi.
- **Storage Limit**: Google enforces a 25 MB per-app backup quota (SpellBD's database footprint is well under 2 MB).
- **Google Play Services**: Requires Google Play Services to be present on the device.

---

## 🚀 Running the App

### Prerequisites
- Flutter SDK 3.13+ installed.
- Android device or emulator with USB debugging enabled.

### Run on Connected Device
```bash
flutter run
```

### Run Tests & Verification
```bash
flutter test
flutter analyze
```

---

## 🔮 Phase 8 (Future Roadmap)
- Firebase Authentication (Google / Phone Sign-In).
- Cloud Firestore progress sync across multiple devices.
- Public web QR verification portal for certificates.
