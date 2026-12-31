import 'package:flutter/material.dart';

class CommunityStatsScreen extends StatelessWidget {
  final int userActs;

  const CommunityStatsScreen({
    super.key,
    required this.userActs,
  });

  static const _popularChallenges = [
    (title: 'Help a neighbour', count: 3420, icon: Icons.volunteer_activism),
    (title: 'Pick up 5 pieces of litter', count: 2890, icon: Icons.eco),
    (title: 'Care for a pet or stray', count: 2150, icon: Icons.pets),
    (title: 'Call a family member', count: 1980, icon: Icons.family_restroom),
    (title: 'Support a community spot', count: 1640, icon: Icons.groups),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final totalActivities = 12480 + userActs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Community Statistics'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.45,
            children: [
              _StatTile(
                label: 'Total Users',
                value: '4,280',
                icon: Icons.people_outline,
                color: cs.primary,
              ),
              _StatTile(
                label: 'Kindness Activities',
                value: '$totalActivities',
                icon: Icons.favorite_outline,
                color: cs.secondary,
              ),
              _StatTile(
                label: 'Participating Countries',
                value: '42',
                icon: Icons.public,
                color: cs.tertiary,
              ),
              _StatTile(
                label: 'Active Today',
                value: '618',
                icon: Icons.trending_up,
                color: cs.primary,
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Popular Challenges',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ..._popularChallenges.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: cs.primaryContainer,
                    child: Icon(item.icon, color: cs.onPrimaryContainer),
                  ),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text('${item.count} participants'),
                  trailing: Chip(
                    label: Text('${item.count}'),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: theme.textTheme.labelSmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
