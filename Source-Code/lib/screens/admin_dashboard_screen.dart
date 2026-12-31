import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  final List<_AdminUser> _users = [
    _AdminUser(name: 'Aarav M.', role: 'Member', karma: 640, active: true),
    _AdminUser(name: 'Maya R.', role: 'Moderator', karma: 520, active: true),
    _AdminUser(name: 'Liam K.', role: 'Member', karma: 410, active: true),
    _AdminUser(name: 'Sam W.', role: 'Member', karma: 90, active: false),
  ];

  final List<_AdminChallenge> _challenges = [
    _AdminChallenge(title: 'Help a neighbour', category: 'Helping People', points: 25, enabled: true),
    _AdminChallenge(title: 'Pick up 5 pieces of litter', category: 'Environment', points: 25, enabled: true),
    _AdminChallenge(title: 'Care for a pet or stray', category: 'Animal Care', points: 20, enabled: true),
    _AdminChallenge(title: 'Organize a neighborhood cleanup', category: 'Environment', points: 60, enabled: true),
  ];

  final List<String> _badges = [
    'Kindness Starter',
    'Helping Hero',
    'Nature Protector',
    'Century Club',
    '3-Day Streak',
    '7-Day Flame',
    '14-Day Beacon',
    'Community Pillar',
  ];

  final List<_AdminReport> _reports = [
    _AdminReport(title: 'Spam comment on feed post', reporter: 'Maya R.', resolved: false),
    _AdminReport(title: 'Duplicate pin on World Map', reporter: 'Liam K.', resolved: false),
    _AdminReport(title: 'Incorrect location label', reporter: 'Aarav M.', resolved: true),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Dashboard'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Users'),
              Tab(text: 'Challenges'),
              Tab(text: 'Badges'),
              Tab(text: 'Reports'),
              Tab(text: 'Stats'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Users
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _users.length,
              itemBuilder: (context, i) {
                final u = _users[i];
                return Card(
                  child: SwitchListTile(
                    secondary: CircleAvatar(
                      backgroundColor: cs.primaryContainer,
                      child: Text(u.name[0]),
                    ),
                    title: Text(u.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${u.role} • ${u.karma} Karma'),
                    value: u.active,
                    onChanged: (v) => setState(() => u.active = v),
                  ),
                );
              },
            ),
            // Challenges
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _challenges.length,
              itemBuilder: (context, i) {
                final c = _challenges[i];
                return Card(
                  child: SwitchListTile(
                    title: Text(c.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${c.category} • +${c.points} Karma'),
                    value: c.enabled,
                    onChanged: (v) => setState(() => c.enabled = v),
                  ),
                );
              },
            ),
            // Badges
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _badges.length,
              itemBuilder: (context, i) {
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.military_tech, color: cs.primary),
                    title: Text(_badges[i]),
                    trailing: const Chip(
                      label: Text('Active'),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                );
              },
            ),
            // Reports
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reports.length,
              itemBuilder: (context, i) {
                final r = _reports[i];
                return Card(
                  child: ListTile(
                    leading: Icon(
                      r.resolved ? Icons.check_circle : Icons.flag_outlined,
                      color: r.resolved ? cs.secondary : cs.error,
                    ),
                    title: Text(r.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('Reported by ${r.reporter}'),
                    trailing: r.resolved
                        ? const Text('Resolved')
                        : TextButton(
                            onPressed: () => setState(() => r.resolved = true),
                            child: const Text('Resolve'),
                          ),
                  ),
                );
              },
            ),
            // Stats
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: ListTile(
                    leading: Icon(Icons.people, color: cs.primary),
                    title: const Text('Total Users'),
                    trailing: Text('4,280', style: theme.textTheme.titleMedium),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.favorite, color: cs.secondary),
                    title: const Text('Total Kindness Activities'),
                    trailing: Text('12,480', style: theme.textTheme.titleMedium),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: Icon(Icons.flag, color: cs.error),
                    title: const Text('Open Reports'),
                    trailing: Text(
                      '${_reports.where((r) => !r.resolved).length}',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminUser {
  final String name;
  final String role;
  final int karma;
  bool active;

  _AdminUser({
    required this.name,
    required this.role,
    required this.karma,
    required this.active,
  });
}

class _AdminChallenge {
  final String title;
  final String category;
  final int points;
  bool enabled;

  _AdminChallenge({
    required this.title,
    required this.category,
    required this.points,
    required this.enabled,
  });
}

class _AdminReport {
  final String title;
  final String reporter;
  bool resolved;

  _AdminReport({
    required this.title,
    required this.reporter,
    required this.resolved,
  });
}
