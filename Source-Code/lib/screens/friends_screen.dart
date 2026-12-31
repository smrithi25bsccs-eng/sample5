import 'package:flutter/material.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final _searchCtrl = TextEditingController();
  final Set<String> _followingIds = {'fr_1', 'fr_2'};
  final Set<String> _celebratedIds = {};

  static const _profiles = [
    _FriendProfile(
      id: 'fr_1',
      name: 'Noah P.',
      level: 'Champion',
      karma: 260,
      recentAchievement: 'Unlocked 7-Day Flame badge',
    ),
    _FriendProfile(
      id: 'fr_2',
      name: 'Diya V.',
      level: 'Explorer',
      karma: 145,
      recentAchievement: 'Completed 5 Environment challenges',
    ),
    _FriendProfile(
      id: 'fr_3',
      name: 'Sam W.',
      level: 'Beginner',
      karma: 90,
      recentAchievement: 'Logged first kindness act',
    ),
    _FriendProfile(
      id: 'fr_4',
      name: 'Priya S.',
      level: 'Champion',
      karma: 450,
      recentAchievement: 'Unlocked Helping Hero badge',
    ),
    _FriendProfile(
      id: 'fr_5',
      name: 'Rohan D.',
      level: 'Champion',
      karma: 310,
      recentAchievement: 'Reached a 14-day streak',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final query = _searchCtrl.text.trim().toLowerCase();
    final filtered = query.isEmpty
        ? _profiles
        : _profiles.where((p) => p.name.toLowerCase().contains(query)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Friends'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search friends...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() {});
                        },
                      )
                    : null,
                border: const OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final friend = filtered[index];
                final isFollowing = _followingIds.contains(friend.id);
                final celebrated = _celebratedIds.contains(friend.id);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: cs.primaryContainer,
                                child: Text(
                                  friend.name[0],
                                  style: TextStyle(
                                    color: cs.onPrimaryContainer,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      friend.name,
                                      style: theme.textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      '${friend.level} • ${friend.karma} Karma',
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: cs.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              isFollowing
                                  ? OutlinedButton(
                                      onPressed: () =>
                                          setState(() => _followingIds.remove(friend.id)),
                                      child: const Text('Following'),
                                    )
                                  : FilledButton.tonal(
                                      onPressed: () =>
                                          setState(() => _followingIds.add(friend.id)),
                                      child: const Text('Follow'),
                                    ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.emoji_events_outlined, size: 16, color: cs.secondary),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  friend.recentAchievement,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                              TextButton.icon(
                                onPressed: celebrated
                                    ? null
                                    : () {
                                        setState(() => _celebratedIds.add(friend.id));
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Celebrated ${friend.name}\'s achievement!'),
                                          ),
                                        );
                                      },
                                icon: Icon(
                                  celebrated ? Icons.celebration : Icons.celebration_outlined,
                                  size: 16,
                                ),
                                label: Text(celebrated ? 'Celebrated' : 'Celebrate'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FriendProfile {
  final String id;
  final String name;
  final String level;
  final int karma;
  final String recentAchievement;

  const _FriendProfile({
    required this.id,
    required this.name,
    required this.level,
    required this.karma,
    required this.recentAchievement,
  });
}
