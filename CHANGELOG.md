# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [11d9e9d] - 2026-12-31 14:57:35 IST

- **Progression**: `cf0e1ea` --> `1ef69c5` --> `11d9e9d`
- **Old Commit Hash**: `cf0e1ea`
- **New Commit Hash**: `11d9e9d`
- **Timestamp (IST)**: `2026-12-31 14:57:35 IST`
- **Commit Message**: `testing and deployment`

### Progression Summary
Added DEPLOYMENT_GUIDE.md with a full pre-release testing checklist covering all KindnessKarma features.
Documented performance optimizations and step-by-step release instructions for Google Play Store and Apple App Store.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 30 request for testing and deployment and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for DEPLOYMENT_GUIDE.md and the keylogger log.

---

## [cf0e1ea] - 2026-12-31 14:54:05 IST

- **Progression**: `98fbc85` --> `ddbe679` --> `cf0e1ea`
- **Old Commit Hash**: `98fbc85`
- **New Commit Hash**: `cf0e1ea`
- **Timestamp (IST)**: `2026-12-31 14:54:05 IST`
- **Commit Message**: `admin dashboard`

### Progression Summary
Created AdminDashboardScreen in Source-Code/lib/screens/admin_dashboard_screen.dart with five tabs for managing users, challenges, badges, reports, and community statistics.
Added an Admin Dashboard navigation card in ProfileScreen linking directly to the new panel.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 29 request for the admin dashboard and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for AdminDashboardScreen, ProfileScreen, and the keylogger log.

---

## [98fbc85] - 2026-12-31 14:51:10 IST

- **Progression**: `b3d3943` --> `7f5480f` --> `98fbc85`
- **Old Commit Hash**: `b3d3943`
- **New Commit Hash**: `98fbc85`
- **Timestamp (IST)**: `2026-12-31 14:51:10 IST`
- **Commit Message**: `backend integration`

### Progression Summary
Created BackendService and CloudBackendAdapter in Source-Code/lib/services/backend_service.dart supporting local, Firebase, and Supabase configurations.
Defined authentication, activity/pin storage sync, and real-time stream update interfaces with safe offline fallback.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 28 request for backend integration and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for backend_service.dart and the keylogger log.

---

## [b3d3943] - 2026-12-31 14:48:35 IST

- **Progression**: `58646b9` --> `c984c0e` --> `b3d3943`
- **Old Commit Hash**: `58646b9`
- **New Commit Hash**: `b3d3943`
- **Timestamp (IST)**: `2026-12-31 14:48:35 IST`
- **Commit Message**: `push notifications`

### Progression Summary
Created NotificationsScreen in Source-Code/lib/screens/notifications_screen.dart with toggles for daily challenge reminders (with time picker), motivational messages, and achievement notifications.
Added preview buttons to test each notification type in-app and linked the screen from ProfileScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 27 request for push notifications and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for NotificationsScreen, ProfileScreen, and the keylogger log.

---

## [58646b9] - 2026-12-31 14:45:55 IST

- **Progression**: `7856052` --> `c17552e` --> `58646b9`
- **Old Commit Hash**: `7856052`
- **New Commit Hash**: `58646b9`
- **Timestamp (IST)**: `2026-12-31 14:45:55 IST`
- **Commit Message**: `friends system`

### Progression Summary
Created FriendsScreen in Source-Code/lib/screens/friends_screen.dart with friend search, Follow/Following toggles, and achievement celebrations.
Added a Friends navigation card in ProfileScreen linking directly to the new screen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 26 request for the friends system and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for FriendsScreen, ProfileScreen, and the keylogger log.

---

## [7856052] - 2026-12-31 14:42:45 IST

- **Progression**: `a2250d3` --> `058b31e` --> `7856052`
- **Old Commit Hash**: `a2250d3`
- **New Commit Hash**: `7856052`
- **Timestamp (IST)**: `2026-12-31 14:42:45 IST`
- **Commit Message**: `community feed`

### Progression Summary
Created CommunityFeedScreen in Source-Code/lib/screens/community_feed_screen.dart allowing users to share kindness posts with optional photos, like posts, and add comments.
Added a Community Feed navigation card in ProfileScreen linking directly to the new screen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 25 request for the community feed and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for CommunityFeedScreen, ProfileScreen, and the keylogger log.

---

## [a2250d3] - 2026-12-31 14:40:40 IST

- **Progression**: `81b7bb7` --> `fcf9af2` --> `a2250d3`
- **Old Commit Hash**: `81b7bb7`
- **New Commit Hash**: `a2250d3`
- **Timestamp (IST)**: `2026-12-31 14:40:40 IST`
- **Commit Message**: `nearby activities`

### Progression Summary
Created NearbyActivitiesScreen in Source-Code/lib/screens/nearby_activities_screen.dart to help users discover nearby volunteering, donation, and community service opportunities.
Added category filter chips, distance and schedule details, and a one-tap Join button, linked from ProfileScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 24 request for nearby activities and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for NearbyActivitiesScreen, ProfileScreen, and the keylogger log.

---

## [81b7bb7] - 2026-12-31 14:38:00 IST

- **Progression**: `433035f` --> `db71053` --> `81b7bb7`
- **Old Commit Hash**: `433035f`
- **New Commit Hash**: `81b7bb7`
- **Timestamp (IST)**: `2026-12-31 14:38:00 IST`
- **Commit Message**: `community statistics`

### Progression Summary
Created CommunityStatsScreen in Source-Code/lib/screens/community_stats_screen.dart displaying total users, kindness activities, participating countries, active today, and popular challenges.
Added a Community Statistics navigation card in ProfileScreen linking to the new screen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 23 request for community statistics and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for CommunityStatsScreen, ProfileScreen, and the keylogger log.

---

## [433035f] - 2026-12-31 14:35:05 IST

- **Progression**: `c4122f9` --> `7d9335a` --> `433035f`
- **Old Commit Hash**: `c4122f9`
- **New Commit Hash**: `433035f`
- **Timestamp (IST)**: `2026-12-31 14:35:05 IST`
- **Commit Message**: `location tracking`

### Progression Summary
Updated the optional location field in _openLogActSheet in Source-Code/lib/app.dart to support approximate locations with a location icon and neighborhood hint.
Added a one-tap button to populate a privacy-friendly approximate area label ("Neighborhood (approx.)").

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 22 request for location tracking and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for app.dart and the keylogger log.

---

## [c4122f9] - 2026-12-31 14:32:15 IST

- **Progression**: `09e20a9` --> `e5cc78d` --> `c4122f9`
- **Old Commit Hash**: `09e20a9`
- **New Commit Hash**: `c4122f9`
- **Timestamp (IST)**: `2026-12-31 14:32:15 IST`
- **Commit Message**: `world kindness map`

### Progression Summary
Added a World / Local toggle and _WorldMapPainter in Source-Code/lib/screens/community_map_screen.dart with stylized continents and grid lines.
Populated interactive kindness pins across India, USA, UK, Japan, Brazil, Australia, and Kenya with category filtering and tap-to-view details.
Updated widget_test.dart to assert the "World Kindness Map" title.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 21 request for the world kindness map and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for CommunityMapScreen, widget_test.dart, and the keylogger log.

---

## [09e20a9] - 2026-12-31 14:29:15 IST

- **Progression**: `2b84d52` --> `3583741` --> `09e20a9`
- **Old Commit Hash**: `2b84d52`
- **New Commit Hash**: `09e20a9`
- **Timestamp (IST)**: `2026-12-31 14:29:15 IST`
- **Commit Message**: `leaderboard`

### Progression Summary
Created LeaderboardScreen in Source-Code/lib/screens/leaderboard_screen.dart with Global, Country, and Friends tabs ranking users by karma points and completed acts.
Added a Leaderboard navigation card in ProfileScreen displaying live user karma and act count.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 20 request for the leaderboard and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for LeaderboardScreen, ProfileScreen, and the keylogger log.

---

## [2b84d52] - 2026-12-31 14:26:25 IST

- **Progression**: `faec6f4` --> `33d43f5` --> `2b84d52`
- **Old Commit Hash**: `faec6f4`
- **New Commit Hash**: `2b84d52`
- **Timestamp (IST)**: `2026-12-31 14:26:25 IST`
- **Commit Message**: `unlock challenges`

### Progression Summary
Added unlockableChallenges in Source-Code/lib/services/karma_storage_service.dart with special challenges gated by karma milestones (50, 100, and 250 Karma).
Added a Special Unlockable Challenges section in HomeScreen showing lock state, remaining karma needed, and tap-to-view/complete once unlocked.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 19 request for unlock challenges and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for KarmaStorageService, HomeScreen, and the keylogger log.

---

## [faec6f4] - 2026-12-31 14:23:25 IST

- **Progression**: `027868d` --> `8e805f1` --> `faec6f4`
- **Old Commit Hash**: `027868d`
- **New Commit Hash**: `faec6f4`
- **Timestamp (IST)**: `2026-12-31 14:23:25 IST`
- **Commit Message**: `karma levels`

### Progression Summary
Updated Karma Levels in HomeScreen and ProfileScreen to Beginner, Explorer, Champion, Hero, and Legend.
Added a Karma level banner in ProfileScreen displaying the user's current tier and all five progression levels.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 18 request for karma levels and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for HomeScreen, ProfileScreen, and the keylogger log.

---

## [027868d] - 2026-12-31 14:19:00 IST

- **Progression**: `328f090` --> `b108d5a` --> `027868d`
- **Old Commit Hash**: `328f090`
- **New Commit Hash**: `027868d`
- **Timestamp (IST)**: `2026-12-31 14:19:00 IST`
- **Commit Message**: `achievement badges`

### Progression Summary
Added Kindness Starter, Helping Hero, and Nature Protector achievement badges in Source-Code/lib/screens/profile_screen.dart.
Passed the acts list from Source-Code/lib/app.dart into ProfileScreen so category-specific badges unlock dynamically based on completed kindness acts.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log covers this session in Visual Studio Code.
It records the Prompt 17 request for achievement badges and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for ProfileScreen, app.dart, and the keylogger log.

---

## [328f090] - 2026-12-31 14:14:15 IST

- **Progression**: `9835dee` --> `79c70f9` --> `328f090`
- **Old Commit Hash**: `9835dee`
- **New Commit Hash**: `328f090`
- **Timestamp (IST)**: `2026-12-31 14:14:15 IST`
- **Commit Message**: `karma points`

### Progression Summary
Added a SnackBar in Source-Code/lib/app.dart showing earned karma points and updated total whenever a challenge is completed.
Displayed total earned karma points in the 7-Day Karma Trend header of ActivityScreen.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__14-13-08.log and 2026-12-31__13-00-06.log cover this session in Visual Studio Code.
They record the Prompt 16 request for karma points and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 4 staged files for app.dart, ActivityScreen, and the keylogger logs.

---

## [9835dee] - 2026-12-31 13:32:10 IST

- **Progression**: `9354587` --> `9e6ba84` --> `9835dee`
- **Old Commit Hash**: `9354587`
- **New Commit Hash**: `9835dee`
- **Timestamp (IST)**: `2026-12-31 13:32:10 IST`
- **Commit Message**: `kindness calendar`

### Progression Summary
Created KindnessCalendar in Source-Code/lib/widgets/kindness_calendar.dart with month navigation, highlighted activity days, and tap-to-view day details.
Integrated KindnessCalendar into ActivityScreen above the 7-day karma trend chart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 15 request for the kindness calendar and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for the calendar widget, ActivityScreen, and the keylogger log.

---

## [9354587] - 2026-12-31 13:27:25 IST

- **Progression**: `bdc742e` --> `a82d031` --> `9354587`
- **Old Commit Hash**: `bdc742e`
- **New Commit Hash**: `9354587`
- **Timestamp (IST)**: `2026-12-31 13:27:25 IST`
- **Commit Message**: `daily streaks`

### Progression Summary
Added tiered streak milestone badges (3-Day Streak, 7-Day Flame, and 14-Day Beacon) with bonus karma rewards in ProfileScreen.
Preserved live consecutive-day streak tracking via KarmaStorageService.computeStreak and the HomeScreen streak chip.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 14 request for daily streaks and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for ProfileScreen and the keylogger log.

---

## [bdc742e] - 2026-12-31 13:23:50 IST

- **Progression**: `a12e5dd` --> `60ef313` --> `bdc742e`
- **Old Commit Hash**: `a12e5dd`
- **New Commit Hash**: `bdc742e`
- **Timestamp (IST)**: `2026-12-31 13:23:50 IST`
- **Commit Message**: `activity history`

### Progression Summary
Updated ActivityScreen in Source-Code/lib/screens/activity_screen.dart to format activity dates as calendar dates (e.g., Dec 31, 2026).
Added explicit category labels alongside the date, optional location, photo indicator, and earned karma points on each history card.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 13 request for activity history and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for ActivityScreen and the keylogger log.

---

## [a12e5dd] - 2026-12-31 13:20:40 IST

- **Progression**: `e2cc8c4` --> `646507f` --> `a12e5dd`
- **Old Commit Hash**: `e2cc8c4`
- **New Commit Hash**: `a12e5dd`
- **Timestamp (IST)**: `2026-12-31 13:20:40 IST`
- **Commit Message**: `photo upload`

### Progression Summary
Added optional photoLabel field and JSON serialization to KindnessAct in kindness_models.dart.
Added an Attach Photo / remove control in _openLogActSheet in app.dart for optional proof photos.
Updated ActivityScreen to display a photo-attached indicator on logged kindness activities.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 12 request for photo upload and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 4 staged files for the model, activity sheet, ActivityScreen, and keylogger log.

---

## [e2cc8c4] - 2026-12-31 13:18:25 IST

- **Progression**: `9eb83d7` --> `d0a2f4a` --> `e2cc8c4`
- **Old Commit Hash**: `9eb83d7`
- **New Commit Hash**: `e2cc8c4`
- **Timestamp (IST)**: `2026-12-31 13:18:25 IST`
- **Commit Message**: `activity logging`

### Progression Summary
Enhanced _openLogActSheet in Source-Code/lib/app.dart with a date picker (showDatePicker) so users can choose the completion date for logged kindness activities.
Preserved title, description, category chips, location, and karma points slider when saving acts.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 11 request for activity logging and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 2 staged files for app.dart and the keylogger log.

---

## [9eb83d7] - 2026-12-31 13:15:50 IST

- **Progression**: `9c95fba` --> `94847c7` --> `9eb83d7`
- **Old Commit Hash**: `9c95fba`
- **New Commit Hash**: `9eb83d7`
- **Timestamp (IST)**: `2026-12-31 13:15:50 IST`
- **Commit Message**: `difficulty levels`

### Progression Summary
Added Hard difficulty challenges with higher karma rewards (60-65 Karma) alongside Easy (20-25 Karma) and Medium (30-35 Karma) challenges in KarmaStorageService.
Color-coded the difficulty chip in ChallengeDetailScreen (teal for Easy, amber for Medium, red for Hard).

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 10 request for difficulty levels and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for KarmaStorageService, ChallengeDetailScreen, and the keylogger log.

---

## [9c95fba] - 2026-12-31 13:13:00 IST

- **Progression**: `0e61996` --> `8499d97` --> `9c95fba`
- **Old Commit Hash**: `0e61996`
- **New Commit Hash**: `9c95fba`
- **Timestamp (IST)**: `2026-12-31 13:13:00 IST`
- **Commit Message**: `random challenge generator`

### Progression Summary
Added KarmaStorageService.generateRandomChallenge in Source-Code/lib/services/karma_storage_service.dart to generate challenges based on preferred category and activity history.
Added a "Surprise Me" button and Random Challenge Generator bottom sheet in HomeScreen with category chips, re-roll, and one-tap completion.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 9 request for the random challenge generator and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 3 staged files for the generator logic, HomeScreen modal, and keylogger log.

---

## [0e61996] - 2026-12-31 13:10:25 IST

- **Progression**: `f0cfb8b` --> `16d42b1` --> `0e61996`
- **Old Commit Hash**: `f0cfb8b`
- **New Commit Hash**: `0e61996`
- **Timestamp (IST)**: `2026-12-31 13:10:25 IST`
- **Commit Message**: `challenge details`

### Progression Summary
Extended DailyChallenge in kindness_models.dart with difficulty, estimatedTime, and instructions fields.
Populated step-by-step instructions, difficulty levels, and estimated times in KarmaStorageService.
Created ChallengeDetailScreen and wired HomeScreen challenge cards to open it on tap.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 8 request for challenge details and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 5 staged files for the detail screen, model updates, storage data, and HomeScreen navigation.

---

## [f0cfb8b] - 2026-12-31 13:07:05 IST

- **Progression**: `01ae7ad` --> `aa78c0f` --> `f0cfb8b`
- **Old Commit Hash**: `01ae7ad`
- **New Commit Hash**: `f0cfb8b`
- **Timestamp (IST)**: `2026-12-31 13:07:05 IST`
- **Commit Message**: `challenge categories`

### Progression Summary
Updated KindnessCategory in Source-Code/lib/models/kindness_models.dart to organize challenges into Helping People, Environment, Animal Care, Family, and Community Service.
Updated KarmaStorageService in Source-Code/lib/services/karma_storage_service.dart with daily challenges and seed data across all five categories.
Updated default category selections in app.dart and community_map_screen.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 7 request for challenge categories and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 5 staged files for the category enum, storage service, and UI defaults.

---

## [01ae7ad] - 2026-12-31 13:03:55 IST

- **Progression**: `ecca9a0` --> `f97edc9` --> `01ae7ad`
- **Old Commit Hash**: `ecca9a0`
- **New Commit Hash**: `01ae7ad`
- **Timestamp (IST)**: `2026-12-31 13:03:55 IST`
- **Commit Message**: `daily challenges`

### Progression Summary
Updated KarmaStorageService.dailyChallengesForToday in Source-Code/lib/services/karma_storage_service.dart to provide one rotating daily kindness challenge per day.
Added activities such as helping a neighbour and thanking a teacher or mentor, selected by day of year.
Updated HomeScreen and widget_test.dart to display and verify "Today's Challenge".

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log covers this session in Visual Studio Code.
It records the Prompt 6 request for daily challenges and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 4 staged files for the daily challenge rotation, HomeScreen header, and test update.

---

## [ecca9a0] - 2026-12-31 13:00:45 IST

- **Progression**: `bc59f47` --> `8d06160` --> `ecca9a0`
- **Old Commit Hash**: `bc59f47`
- **New Commit Hash**: `ecca9a0`
- **Timestamp (IST)**: `2026-12-31 13:00:45 IST`
- **Commit Message**: `home dashboard`

### Progression Summary
Enhanced HomeScreen in Source-Code/lib/screens/home_screen.dart with a daily motivational quote card and a Completed Activities section.
Passed recentActs from Source-Code/lib/app.dart into HomeScreen so recent kindness acts appear directly on the dashboard.
Preserved karma points, level progress, streak chip, and interactive daily challenges.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__13-00-06.log and 2026-12-31__12-20-30.log cover this session in Visual Studio Code.
They record the Prompt 5 request for the home dashboard and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 4 staged files for HomeScreen, app.dart, and the keylogger logs.

---

## [bc59f47] - 2026-12-31 12:58:10 IST

- **Progression**: `35b38b0` --> `0774fca` --> `bc59f47`
- **Old Commit Hash**: `35b38b0`
- **New Commit Hash**: `bc59f47`
- **Timestamp (IST)**: `2026-12-31 12:58:10 IST`
- **Commit Message**: `login and registration`

### Progression Summary
Added AuthScreen in Source-Code/lib/screens/auth_screen.dart supporting Email/Password sign-in and sign-up, Google sign-in, and Phone OTP verification.
Added loadAuthUser and saveAuthUser to KarmaStorageService for persisting the authenticated session.
Wired AuthScreen into app.dart after onboarding, added Sign Out to ProfileScreen, and updated widget_test.dart.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-20-30.log covers this session in Visual Studio Code.
It records the Prompt 4 request for login and registration and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 6 staged files for the authentication flow, persistence, profile sign-out, and tests.

---

## [35b38b0] - 2026-12-31 12:54:15 IST

- **Progression**: `c96dc47` --> `26bbc6e` --> `35b38b0`
- **Old Commit Hash**: `c96dc47`
- **New Commit Hash**: `35b38b0`
- **Timestamp (IST)**: `2026-12-31 12:54:15 IST`
- **Commit Message**: `onboarding`

### Progression Summary
Added OnboardingScreen in Source-Code/lib/screens/onboarding_screen.dart with three pages covering daily challenges, logging good deeds, and earning karma points.
Added loadOnboardingSeen and saveOnboardingSeen to KarmaStorageService so onboarding displays on first launch.
Wired OnboardingScreen into app.dart after SplashScreen and updated widget_test.dart to step through the onboarding flow.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-20-30.log covers this session in Visual Studio Code.
It records the Prompt 3 request for the three-screen onboarding flow and invoking `/commit-progression-changelog-builder`.
The logged activity aligns with the 5 staged files for the onboarding screen, storage persistence, app wiring, and tests.

---

## [c96dc47] - 2026-12-31 12:48:00 IST

- **Progression**: `b42987b` --> `f707f75` --> `c96dc47`
- **Old Commit Hash**: `b42987b`
- **New Commit Hash**: `c96dc47`
- **Timestamp (IST)**: `2026-12-31 12:48:00 IST`
- **Commit Message**: `splash screen`

### Progression Summary
Added SplashScreen in Source-Code/lib/screens/splash_screen.dart with a layered heart-and-globe emblem.
Displayed the KindnessKarma title and "Spread Kindness, Earn Karma" tagline with fade and scale animations.
Wired SplashScreen as the initial route in Source-Code/lib/app.dart and updated widget_test.dart to verify it.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-20-30.log covers this session in Visual Studio Code.
It records the user's Prompt 2 request for the splash screen and invoking `/commit-progression-changelog-builder`.
The logged activity matches the 4 staged files for the splash screen implementation and test update.

---

## [b42987b] - 2026-12-31 12:34:30 IST

- **Progression**: `2e25f7e` --> `b42987b`
- **Old Commit Hash**: `2e25f7e`
- **New Commit Hash**: `b42987b`
- **Timestamp (IST)**: `2026-12-31 12:34:30 IST`
- **Commit Message**: `app development`

### Progression Summary
Built the cross-platform KindnessKarma Flutter app with Material 3 light and dark themes.
Added data models and offline-first SharedPreferences storage for kindness acts, daily challenges, and community map pins.
Implemented Home, Activity, Community Map, and Profile screens with bottom navigation.
Updated widget tests in Source-Code/test/widget_test.dart to verify all four navigation destinations.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-31__12-20-30.log covers this session in Visual Studio Code.
It records registering the commit builder, entering Prompt 1 for the KindnessKarma app, staging files with `git add .`, and invoking `/commit`.
The activity aligns directly with the 12 staged files implementing the KindnessKarma app.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
