import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  final int userKarma;
  final int userActs;
  final String userName;

  const LeaderboardScreen({
    super.key,
    required this.userKarma,
    required this.userActs,
    this.userName = 'You',
  });

  List<_RankEntry> _entriesForScope(String scope) {
    final base = switch (scope) {
      'Global' => [
          const _RankEntry(name: 'Aarav M.', location: 'India', karma: 640, acts: 24),
          const _RankEntry(name: 'Maya R.', location: 'USA', karma: 520, acts: 19),
          const _RankEntry(name: 'Liam K.', location: 'UK', karma: 410, acts: 15),
          const _RankEntry(name: 'Sofia T.', location: 'Spain', karma: 290, acts: 12),
          const _RankEntry(name: 'Kenji S.', location: 'Japan', karma: 185, acts: 8),
        ],
      'Country' => [
          const _RankEntry(name: 'Aarav M.', location: 'Chennai', karma: 640, acts: 24),
          const _RankEntry(name: 'Priya S.', location: 'Bengaluru', karma: 450, acts: 17),
          const _RankEntry(name: 'Rohan D.', location: 'Mumbai', karma: 310, acts: 13),
          const _RankEntry(name: 'Ananya K.', location: 'Coimbatore', karma: 215, acts: 9),
        ],
      _ => [
          const _RankEntry(name: 'Noah P.', location: 'Friend', karma: 260, acts: 10),
          const _RankEntry(name: 'Diya V.', location: 'Friend', karma: 145, acts: 6),
          const _RankEntry(name: 'Sam W.', location: 'Friend', karma: 90, acts: 4),
        ],
    };

    final list = [
      ...base,
      _RankEntry(name: userName, location: 'You', karma: userKarma, acts: userActs, isUser: true),
    ];
    list.sort((a, b) => b.karma.compareTo(a.karma));
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Leaderboard'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Global'),
              Tab(text: 'Country'),
              Tab(text: 'Friends'),
            ],
          ),
        ),
        body: TabBarView(
          children: ['Global', 'Country', 'Friends'].map((scope) {
            final entries = _entriesForScope(scope);
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                final rank = index + 1;
                final medalColor = switch (rank) {
                  1 => const Color(0xFFD4AF37),
                  2 => const Color(0xFF9EA5AD),
                  3 => const Color(0xFFCD7F32),
                  _ => cs.surfaceContainerHighest,
                };

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    color: entry.isUser ? cs.primaryContainer.withValues(alpha: 0.6) : null,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: medalColor,
                        child: Text(
                          '#$rank',
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: rank <= 3 ? Colors.white : cs.onSurface,
                          ),
                        ),
                      ),
                      title: Text(
                        entry.isUser ? '${entry.name} (You)' : entry.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text('${entry.location} • ${entry.acts} acts'),
                      trailing: Chip(
                        avatar: Icon(Icons.stars, size: 16, color: cs.primary),
                        label: Text('${entry.karma}'),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                );
              },
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _RankEntry {
  final String name;
  final String location;
  final int karma;
  final int acts;
  final bool isUser;

  const _RankEntry({
    required this.name,
    required this.location,
    required this.karma,
    required this.acts,
    this.isUser = false,
  });
}
