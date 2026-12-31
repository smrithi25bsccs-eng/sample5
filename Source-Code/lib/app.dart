import 'package:flutter/material.dart';

import 'models/kindness_models.dart';
import 'screens/activity_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/community_map_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'services/karma_storage_service.dart';
import 'theme/app_theme.dart';

class KindnessKarmaApp extends StatefulWidget {
  const KindnessKarmaApp({super.key});

  @override
  State<KindnessKarmaApp> createState() => _KindnessKarmaAppState();
}

class _KindnessKarmaAppState extends State<KindnessKarmaApp> {
  final _storage = KarmaStorageService();

  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  List<KindnessAct> _acts = [];
  List<CommunityPin> _pins = [];
  Set<String> _completedChallengeIds = {};
  bool _loaded = false;
  bool _showSplash = true;
  bool _onboardingSeen = false;
  Map<String, String>? _authUser;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    final acts = await _storage.loadActs();
    final pins = await _storage.loadPins();
    final completed = await _storage.loadCompletedChallengeIds();
    final themeMode = await _storage.loadThemeMode();
    final onboardingSeen = await _storage.loadOnboardingSeen();
    final authUser = await _storage.loadAuthUser();
    if (!mounted) return;
    setState(() {
      _acts = acts;
      _pins = pins;
      _completedChallengeIds = completed;
      _themeMode = themeMode;
      _onboardingSeen = onboardingSeen;
      _authUser = authUser;
      _loaded = true;
    });
  }

  int get _totalKarma => _acts.fold<int>(0, (sum, a) => sum + a.karmaPoints);

  int get _streakDays => KarmaStorageService.computeStreak(_acts);

  List<DailyChallenge> get _challenges =>
      KarmaStorageService.dailyChallengesForToday(_completedChallengeIds);

  Future<void> _completeChallenge(DailyChallenge challenge) async {
    if (challenge.isCompleted) return;
    final newAct = KindnessAct(
      id: 'act_${DateTime.now().millisecondsSinceEpoch}',
      title: challenge.title,
      description: challenge.description,
      category: challenge.category,
      karmaPoints: challenge.karmaPoints,
      timestamp: DateTime.now(),
      isFromChallenge: true,
    );
    setState(() {
      _completedChallengeIds = {..._completedChallengeIds, challenge.id};
      _acts = [newAct, ..._acts];
    });
    await _storage.saveCompletedChallengeIds(_completedChallengeIds);
    await _storage.saveActs(_acts);
    if (!mounted) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger?.showSnackBar(
      SnackBar(
        content: Text('+${challenge.karmaPoints} Karma earned! Total: $_totalKarma Karma'),
      ),
    );
  }

  Future<void> _addAct(KindnessAct act) async {
    setState(() {
      _acts = [act, ..._acts];
    });
    await _storage.saveActs(_acts);
  }

  Future<void> _addPin(CommunityPin pin) async {
    final act = KindnessAct(
      id: 'act_${DateTime.now().millisecondsSinceEpoch}',
      title: pin.title,
      description: pin.description,
      category: pin.category,
      karmaPoints: pin.karmaPoints,
      timestamp: pin.timestamp,
      locationName: pin.locationName,
    );
    setState(() {
      _pins = [pin, ..._pins];
      _acts = [act, ..._acts];
    });
    await _storage.savePins(_pins);
    await _storage.saveActs(_acts);
  }

  Future<void> _completeOnboarding() async {
    setState(() => _onboardingSeen = true);
    await _storage.saveOnboardingSeen(true);
  }

  Future<void> _onAuthenticated(String method, String identifier, String displayName) async {
    final user = {'method': method, 'identifier': identifier, 'displayName': displayName};
    setState(() => _authUser = user);
    await _storage.saveAuthUser(user);
  }

  Future<void> _signOut() async {
    setState(() => _authUser = null);
    await _storage.saveAuthUser(null);
  }

  Future<void> _changeTheme(ThemeMode mode) async {
    setState(() => _themeMode = mode);
    await _storage.saveThemeMode(mode);
  }

  void _openLogActSheet(BuildContext context) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    var category = KindnessCategory.helpingPeople;
    var points = 20;
    var selectedDate = DateTime.now();
    String? photoLabel;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Log a Kindness Act',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'What did you do?',
                      hintText: 'e.g. Helped carry groceries',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Details (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: locCtrl,
                    decoration: InputDecoration(
                      labelText: 'Approximate location (optional)',
                      hintText: 'e.g. Oak Street Park, Neighborhood',
                      prefixIcon: const Icon(Icons.location_on_outlined),
                      suffixIcon: IconButton(
                        tooltip: 'Use approximate area',
                        icon: const Icon(Icons.my_location),
                        onPressed: () {
                          locCtrl.text = 'Neighborhood (approx.)';
                          setModalState(() {});
                        },
                      ),
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.calendar_today, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        'Date: ${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: ctx,
                            initialDate: selectedDate,
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                          );
                          if (picked != null) {
                            setModalState(() => selectedDate = picked);
                          }
                        },
                        child: const Text('Change'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.photo_camera_outlined, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          photoLabel ?? 'Proof photo (optional)',
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (photoLabel != null)
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () => setModalState(() => photoLabel = null),
                        )
                      else
                        TextButton(
                          onPressed: () => setModalState(
                            () => photoLabel = 'kindness_proof_${DateTime.now().millisecond}.jpg',
                          ),
                          child: const Text('Attach Photo'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: KindnessCategory.values.map((c) {
                      return ChoiceChip(
                        label: Text(c.label),
                        selected: category == c,
                        onSelected: (_) => setModalState(() => category = c),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text('Karma Points:'),
                      Expanded(
                        child: Slider(
                          value: points.toDouble(),
                          min: 10,
                          max: 50,
                          divisions: 4,
                          label: '+$points',
                          onChanged: (v) => setModalState(() => points = v.round()),
                        ),
                      ),
                      Text('+$points'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (titleCtrl.text.trim().isEmpty) return;
                        _addAct(
                          KindnessAct(
                            id: 'act_${DateTime.now().millisecondsSinceEpoch}',
                            title: titleCtrl.text.trim(),
                            description: descCtrl.text.trim(),
                            category: category,
                            karmaPoints: points,
                            timestamp: selectedDate,
                            locationName: locCtrl.text.trim().isEmpty ? null : locCtrl.text.trim(),
                            photoLabel: photoLabel,
                          ),
                        );
                        Navigator.pop(ctx);
                      },
                      child: const Text('Save Kindness Act'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KindnessKarma',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showSplash
          ? SplashScreen(
              onFinished: () {
                if (mounted) setState(() => _showSplash = false);
              },
            )
          : !_loaded
          ? const Scaffold(body: Center(child: CircularProgressIndicator()))
          : !_onboardingSeen
          ? OnboardingScreen(onComplete: _completeOnboarding)
          : _authUser == null
          ? AuthScreen(onAuthenticated: _onAuthenticated)
          : Builder(
              builder: (navContext) {
                final destinations = <Widget>[
                  HomeScreen(
                    totalKarma: _totalKarma,
                    streakDays: _streakDays,
                    challenges: _challenges,
                    recentActs: _acts,
                    onCompleteChallenge: _completeChallenge,
                    onLogAct: () => _openLogActSheet(navContext),
                  ),
                  ActivityScreen(
                    acts: _acts,
                    onLogAct: () => _openLogActSheet(navContext),
                  ),
                  CommunityMapScreen(
                    pins: _pins,
                    onAddPin: _addPin,
                  ),
                  ProfileScreen(
                    totalKarma: _totalKarma,
                    totalActs: _acts.length,
                    streakDays: _streakDays,
                    acts: _acts,
                    themeMode: _themeMode,
                    onThemeChanged: _changeTheme,
                    userName: _authUser?['displayName'],
                    onSignOut: _signOut,
                  ),
                ];

                return Scaffold(
                  body: IndexedStack(index: _selectedIndex, children: destinations),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                    destinations: const [
                      NavigationDestination(
                        icon: Icon(Icons.home_outlined),
                        selectedIcon: Icon(Icons.home),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.timeline_outlined),
                        selectedIcon: Icon(Icons.timeline),
                        label: 'Activity',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.map_outlined),
                        selectedIcon: Icon(Icons.map),
                        label: 'Map',
                      ),
                      NavigationDestination(
                        icon: Icon(Icons.person_outline),
                        selectedIcon: Icon(Icons.person),
                        label: 'Profile',
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
