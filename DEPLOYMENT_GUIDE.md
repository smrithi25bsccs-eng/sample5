# KindnessKarma — Testing & Store Deployment Guide

## 1. Pre-Release Testing Checklist
- Run `flutter pub get` inside `Source-Code/`
- Run `flutter analyze` and confirm **0 errors**
- Run `flutter test` and confirm all widget tests pass (`test/widget_test.dart`)
- Manually verify all core flows on Android and iOS:
  - Splash Screen (`Spread Kindness, Earn Karma`)
  - 3-Screen Onboarding (skip & next/get started)
  - Login & Registration (Email, Google, Phone OTP)
  - Home Dashboard (karma points, streaks, quotes, today's challenge, unlockable challenges)
  - Challenge Categories, Challenge Details, Random Challenge Generator, Difficulty Levels
  - Activity Logging (description, date picker, category, optional photo & approximate location)
  - Activity History & Monthly Kindness Calendar
  - Karma Levels (Beginner → Legend), Achievement Badges, Leaderboard (Global/Country/Friends)
  - World Kindness Map & Local Community Map
  - Community Statistics, Nearby Activities, Community Feed (posts, likes, comments)
  - Friends System (search, follow, celebrate), Push Notifications (toggles & time picker)
  - Admin Dashboard (Users, Challenges, Badges, Reports, Stats)

## 2. Performance & Optimization
- Use `const` constructors on static widgets and icons.
- Persist app state locally with `SharedPreferences` via `KarmaStorageService` for instant offline-first startup.
- Configure production backend keys via `--dart-define` in `BackendConfig` (`SUPABASE_URL`, `SUPABASE_ANON_KEY`, or `FIREBASE_PROJECT_ID`).

## 3. Google Play Store Release
1. Update version in `Source-Code/pubspec.yaml` (`version: 1.0.0+1`).
2. Configure release signing in `Source-Code/android/key.properties` (never commit secrets).
3. Build release bundle:
   ```bash
   flutter build appbundle --release
   ```
4. Upload `build/app/outputs/bundle/release/app-release.aab` to the **Google Play Console** (Internal/Closed testing → Production).
5. Complete store listing, screenshots, privacy policy, and data safety form, then submit for review.

## 4. Apple App Store Release
1. Open `Source-Code/ios/Runner.xcworkspace` in Xcode on macOS.
2. Set the Bundle Identifier, Team signing certificate, and app version/build number.
3. Build release archive:
   ```bash
   flutter build ipa --release
   ```
4. Upload the `.ipa` via **Transporter** or **Xcode Organizer** to **App Store Connect**.
5. Complete App Privacy details, screenshots, description, and submit for App Store review.
