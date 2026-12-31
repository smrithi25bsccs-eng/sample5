import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/kindness_models.dart';

class KarmaStorageService {
  static const _actsKey = 'kindness_acts_v1';
  static const _pinsKey = 'community_pins_v1';
  static const _completedChallengesKey = 'completed_challenges_v1';
  static const _themeKey = 'theme_mode_v1';
  static const _onboardingKey = 'onboarding_seen_v1';
  static const _authUserKey = 'auth_user_v1';

  static String _todayKey() {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  Future<List<KindnessAct>> loadActs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_actsKey);
    if (raw == null) {
      final seeded = _seedActs();
      await saveActs(seeded);
      return seeded;
    }
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => KindnessAct.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveActs(List<KindnessAct> acts) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_actsKey, jsonEncode(acts.map((a) => a.toJson()).toList()));
  }

  Future<List<CommunityPin>> loadPins() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_pinsKey);
    if (raw == null) {
      final seeded = _seedPins();
      await savePins(seeded);
      return seeded;
    }
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => CommunityPin.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> savePins(List<CommunityPin> pins) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pinsKey, jsonEncode(pins.map((p) => p.toJson()).toList()));
  }

  Future<Set<String>> loadCompletedChallengeIds() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_completedChallengesKey);
    if (raw == null) return {};
    final map = jsonDecode(raw) as Map<String, dynamic>;
    final list = map[_todayKey()] as List<dynamic>?;
    return list?.map((e) => e.toString()).toSet() ?? {};
  }

  Future<void> saveCompletedChallengeIds(Set<String> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _completedChallengesKey,
      jsonEncode({_todayKey(): ids.toList()}),
    );
  }

  Future<ThemeMode> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final val = prefs.getString(_themeKey);
    return switch (val) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, mode.name);
  }

  Future<bool> loadOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> saveOnboardingSeen(bool seen) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, seen);
  }

  Future<Map<String, String>?> loadAuthUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_authUserKey);
    if (raw == null) return null;
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, v.toString()));
  }

  Future<void> saveAuthUser(Map<String, String>? user) async {
    final prefs = await SharedPreferences.getInstance();
    if (user == null) {
      await prefs.remove(_authUserKey);
    } else {
      await prefs.setString(_authUserKey, jsonEncode(user));
    }
  }

  static List<DailyChallenge> dailyChallengesForToday(Set<String> completedIds) {
    final pool = [
      const DailyChallenge(
        id: 'dc_1',
        title: 'Help a neighbour',
        description: 'Offer to carry groceries, water plants, or lend a hand to a neighbour today.',
        category: KindnessCategory.helpingPeople,
        karmaPoints: 25,
        difficulty: 'Easy',
        estimatedTime: '10-15 min',
        instructions: [
          'Greet a neighbour when you see them outside or knock politely.',
          'Offer a specific helping hand such as carrying bags or collecting mail.',
          'Complete the task with a warm smile and no expectation of anything in return.',
        ],
      ),
      const DailyChallenge(
        id: 'dc_2',
        title: 'Pick up 5 pieces of litter',
        description: 'Help keep your local park or sidewalk clean.',
        category: KindnessCategory.environment,
        karmaPoints: 25,
        difficulty: 'Easy',
        estimatedTime: '10 min',
        instructions: [
          'Grab a small bag or glove before heading out for a walk.',
          'Collect at least 5 pieces of litter from a sidewalk, trail, or park.',
          'Dispose of recyclables and trash in the proper bins.',
        ],
      ),
      const DailyChallenge(
        id: 'dc_3',
        title: 'Care for a pet or stray',
        description: 'Leave fresh water out for birds/strays or spend extra time walking a pet.',
        category: KindnessCategory.animalCare,
        karmaPoints: 20,
        difficulty: 'Easy',
        estimatedTime: '15 min',
        instructions: [
          'Fill a clean shallow bowl with fresh water in a shaded spot.',
          'Or give your pet an extra 15-minute walk or play session.',
          'Check that the area is safe and tidy afterward.',
        ],
      ),
      const DailyChallenge(
        id: 'dc_4',
        title: 'Call a family member',
        description: 'Check in on a parent, sibling, or grandparent and share a kind word.',
        category: KindnessCategory.family,
        karmaPoints: 20,
        difficulty: 'Easy',
        estimatedTime: '10 min',
        instructions: [
          'Pick a family member you haven\'t spoken to recently.',
          'Call or send a thoughtful voice note asking how their week is going.',
          'Share one specific thing you appreciate about them.',
        ],
      ),
      const DailyChallenge(
        id: 'dc_5',
        title: 'Support a community spot',
        description: 'Restock a little library, volunteer, or donate to a local food pantry.',
        category: KindnessCategory.communityService,
        karmaPoints: 35,
        difficulty: 'Medium',
        estimatedTime: '20-30 min',
        instructions: [
          'Gather 2-3 gently used books or non-perishable food items.',
          'Drop them off at a neighborhood Little Library or community pantry.',
          'Snap a mental note of the spot to pin it on the Community Map.',
        ],
      ),
      const DailyChallenge(
        id: 'dc_6',
        title: 'Organize a neighborhood cleanup',
        description: 'Rally 2-3 friends or family members for a 45-minute park or street cleanup.',
        category: KindnessCategory.environment,
        karmaPoints: 60,
        difficulty: 'Hard',
        estimatedTime: '45-60 min',
        instructions: [
          'Pick a local park, trail, or block that needs attention.',
          'Bring gloves and separate bags for trash and recyclables.',
          'Spend 45 minutes cleaning up together and properly dispose of everything.',
        ],
      ),
    ];

    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    final todaysChallenge = pool[dayOfYear % pool.length];
    return [todaysChallenge.copyWith(isCompleted: completedIds.contains(todaysChallenge.id))];
  }

  static List<({DailyChallenge challenge, int requiredKarma})> unlockableChallenges(
    Set<String> completedIds,
  ) {
    final specials = [
      (
        challenge: const DailyChallenge(
          id: 'sp_1',
          title: 'Host a Mini Book Swap',
          description: 'Invite neighbours or friends to trade 3 favourite books.',
          category: KindnessCategory.communityService,
          karmaPoints: 50,
          difficulty: 'Medium',
          estimatedTime: '30 min',
          instructions: [
            'Pick 2-3 books you enjoyed and want to pass on.',
            'Set up a quick swap table or group chat meetup.',
          ],
        ),
        requiredKarma: 50,
      ),
      (
        challenge: const DailyChallenge(
          id: 'sp_2',
          title: 'Plant a Community Sapling',
          description: 'Plant and water a tree or flowering shrub in a shared space.',
          category: KindnessCategory.environment,
          karmaPoints: 75,
          difficulty: 'Hard',
          estimatedTime: '45 min',
          instructions: [
            'Choose a native sapling or potted herb.',
            'Plant it in an approved community spot and water thoroughly.',
          ],
        ),
        requiredKarma: 100,
      ),
      (
        challenge: const DailyChallenge(
          id: 'sp_3',
          title: 'Sponsor a Shelter Meal',
          description: 'Contribute a meal kit or supplies to a local shelter.',
          category: KindnessCategory.helpingPeople,
          karmaPoints: 100,
          difficulty: 'Hard',
          estimatedTime: '60 min',
          instructions: [
            'Check your local shelter\'s current needs list.',
            'Drop off a meal kit or essential supplies.',
          ],
        ),
        requiredKarma: 250,
      ),
    ];

    return specials
        .map((s) => (
              challenge: s.challenge.copyWith(
                isCompleted: completedIds.contains(s.challenge.id),
              ),
              requiredKarma: s.requiredKarma,
            ))
        .toList();
  }

  static DailyChallenge generateRandomChallenge({
    required List<KindnessAct> history,
    KindnessCategory? preferredCategory,
  }) {
    final pool = [
      const DailyChallenge(
        id: 'rnd_1',
        title: 'Share a warm drink',
        description: 'Surprise a coworker, neighbour, or delivery driver with tea or coffee.',
        category: KindnessCategory.helpingPeople,
        karmaPoints: 25,
        difficulty: 'Easy',
        estimatedTime: '10 min',
        instructions: [
          'Pick up an extra warm drink or bottled water.',
          'Offer it with a friendly greeting.',
        ],
      ),
      const DailyChallenge(
        id: 'rnd_2',
        title: 'Plant or water a tree',
        description: 'Water a street tree or plant herbs in a shared neighborhood planter.',
        category: KindnessCategory.environment,
        karmaPoints: 30,
        difficulty: 'Easy',
        estimatedTime: '15 min',
        instructions: [
          'Check a nearby street tree or planter that looks dry.',
          'Give it a generous watering and clear any debris around the base.',
        ],
      ),
      const DailyChallenge(
        id: 'rnd_3',
        title: 'Donate pet supplies',
        description: 'Drop off an extra blanket, toy, or food bag at a local animal shelter.',
        category: KindnessCategory.animalCare,
        karmaPoints: 35,
        difficulty: 'Medium',
        estimatedTime: '25 min',
        instructions: [
          'Gather clean towels, blankets, or unopened pet food.',
          'Deliver them to a nearby shelter or rescue.',
        ],
      ),
      const DailyChallenge(
        id: 'rnd_4',
        title: 'Cook or share a meal',
        description: 'Prepare a favorite dish or snack for a family member.',
        category: KindnessCategory.family,
        karmaPoints: 30,
        difficulty: 'Medium',
        estimatedTime: '30 min',
        instructions: [
          'Choose a simple meal or treat your family enjoys.',
          'Serve it together without phones at the table.',
        ],
      ),
      const DailyChallenge(
        id: 'rnd_5',
        title: 'Leave a glowing local review',
        description: 'Write a thoughtful 5-star review for a small neighborhood business.',
        category: KindnessCategory.communityService,
        karmaPoints: 20,
        difficulty: 'Easy',
        estimatedTime: '5 min',
        instructions: [
          'Think of a local cafe, shop, or service you appreciate.',
          'Post an honest, encouraging review online.',
        ],
      ),
      const DailyChallenge(
        id: 'rnd_6',
        title: 'Volunteer at a community kitchen',
        description: 'Spend an hour helping prep, pack, or serve meals for neighbors in need.',
        category: KindnessCategory.helpingPeople,
        karmaPoints: 65,
        difficulty: 'Hard',
        estimatedTime: '60 min',
        instructions: [
          'Sign up for a local food bank or community kitchen shift.',
          'Arrive on time and lend a hand wherever needed.',
        ],
      ),
    ];

    final recentTitles = history.take(5).map((a) => a.title.toLowerCase()).toSet();
    var candidates = pool.where((c) {
      if (preferredCategory != null && c.category != preferredCategory) return false;
      return !recentTitles.contains(c.title.toLowerCase());
    }).toList();

    if (candidates.isEmpty) {
      candidates = preferredCategory != null
          ? pool.where((c) => c.category == preferredCategory).toList()
          : pool;
    }

    return candidates[Random().nextInt(candidates.length)];
  }

  static int computeStreak(List<KindnessAct> acts) {
    if (acts.isEmpty) return 0;
    final days = acts
        .map((a) => DateTime(a.timestamp.year, a.timestamp.month, a.timestamp.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final yesterdayDate = todayDate.subtract(const Duration(days: 1));

    if (days.first != todayDate && days.first != yesterdayDate) {
      return 0;
    }

    int streak = 1;
    for (int i = 0; i < days.length - 1; i++) {
      if (days[i].difference(days[i + 1]).inDays == 1) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }

  static List<KindnessAct> _seedActs() {
    final now = DateTime.now();
    return [
      KindnessAct(
        id: 'seed_1',
        title: 'Shared umbrella at the bus stop',
        description: 'Walked a neighbor under my umbrella during the afternoon rain.',
        category: KindnessCategory.helpingPeople,
        karmaPoints: 25,
        timestamp: now.subtract(const Duration(hours: 3)),
        locationName: 'Oak Street Stop',
      ),
      KindnessAct(
        id: 'seed_2',
        title: 'Planted herbs in community box',
        description: 'Added basil and mint to the shared neighborhood planter.',
        category: KindnessCategory.environment,
        karmaPoints: 30,
        timestamp: now.subtract(const Duration(days: 1, hours: 2)),
        locationName: 'Central Parklet',
      ),
      KindnessAct(
        id: 'seed_3',
        title: 'Thanked the crossing guard',
        description: 'Brought a warm cup of tea and a thank-you card.',
        category: KindnessCategory.family,
        karmaPoints: 15,
        timestamp: now.subtract(const Duration(days: 2, hours: 5)),
        locationName: 'Maple & 4th',
      ),
    ];
  }

  static List<CommunityPin> _seedPins() {
    final now = DateTime.now();
    return [
      CommunityPin(
        id: 'pin_1',
        title: 'Free Little Library restocked',
        author: 'Maya R.',
        description: 'Dropped off 12 children\'s books and two mystery novels.',
        category: KindnessCategory.helpingPeople,
        karmaPoints: 25,
        x: 0.28,
        y: 0.34,
        locationName: 'Cedar Ave Corner',
        timestamp: now.subtract(const Duration(hours: 2)),
      ),
      CommunityPin(
        id: 'pin_2',
        title: 'Park trail cleanup',
        author: 'Liam K.',
        description: 'Cleared fallen branches and collected recyclables along the creek.',
        category: KindnessCategory.environment,
        karmaPoints: 35,
        x: 0.68,
        y: 0.26,
        locationName: 'Riverbend Trail',
        timestamp: now.subtract(const Duration(hours: 5)),
      ),
      CommunityPin(
        id: 'pin_3',
        title: 'Pay-it-forward coffee',
        author: 'Sofia T.',
        description: 'Left \$15 on the board for the next three morning commuters.',
        category: KindnessCategory.family,
        karmaPoints: 20,
        x: 0.48,
        y: 0.62,
        locationName: 'Sunbeam Cafe',
        timestamp: now.subtract(const Duration(hours: 7)),
      ),
      CommunityPin(
        id: 'pin_4',
        title: 'Grocery delivery for senior',
        author: 'Noah P.',
        description: 'Picked up fresh produce and pharmacy items for Mrs. Alvarez.',
        category: KindnessCategory.communityService,
        karmaPoints: 30,
        x: 0.76,
        y: 0.72,
        locationName: 'Elmwood Apts',
        timestamp: now.subtract(const Duration(days: 1)),
      ),
    ];
  }
}
