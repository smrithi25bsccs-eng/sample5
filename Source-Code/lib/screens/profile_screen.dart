import 'package:flutter/material.dart';

import '../models/kindness_models.dart';
import 'admin_dashboard_screen.dart';
import 'community_feed_screen.dart';
import 'community_stats_screen.dart';
import 'friends_screen.dart';
import 'leaderboard_screen.dart';
import 'nearby_activities_screen.dart';
import 'notifications_screen.dart';

class ProfileScreen extends StatelessWidget {
  final int totalKarma;
  final int totalActs;
  final int streakDays;
  final List<KindnessAct> acts;
  final ThemeMode themeMode;
  final void Function(ThemeMode mode) onThemeChanged;
  final String? userName;
  final VoidCallback? onSignOut;

  const ProfileScreen({
    super.key,
    required this.totalKarma,
    required this.totalActs,
    required this.streakDays,
    required this.acts,
    required this.themeMode,
    required this.onThemeChanged,
    this.userName,
    this.onSignOut,
  });

  String _levelTitle(int karma) {
    if (karma >= 1000) return 'Legend';
    if (karma >= 500) return 'Hero';
    if (karma >= 250) return 'Champion';
    if (karma >= 100) return 'Explorer';
    return 'Beginner';
  }

  List<KarmaBadge> _badges() {
    final helpingCount = acts.where((a) => a.category == KindnessCategory.helpingPeople).length;
    final ecoCount = acts.where((a) => a.category == KindnessCategory.environment).length;

    return [
      KarmaBadge(
        title: 'Kindness Starter',
        subtitle: 'Log your first kindness act',
        icon: Icons.water_drop,
        unlocked: totalActs >= 1,
      ),
      KarmaBadge(
        title: 'Helping Hero',
        subtitle: 'Complete 3 Helping People acts',
        icon: Icons.volunteer_activism,
        unlocked: helpingCount >= 3,
      ),
      KarmaBadge(
        title: 'Nature Protector',
        subtitle: 'Complete 3 Environment acts',
        icon: Icons.eco,
        unlocked: ecoCount >= 3,
      ),
      KarmaBadge(
        title: 'Century Club',
        subtitle: 'Earn 100+ Karma points',
        icon: Icons.stars,
        unlocked: totalKarma >= 100,
      ),
      KarmaBadge(
        title: '3-Day Streak',
        subtitle: 'Stay kind for 3 consecutive days (+15 Karma)',
        icon: Icons.local_fire_department,
        unlocked: streakDays >= 3,
      ),
      KarmaBadge(
        title: '7-Day Flame',
        subtitle: 'Keep a 7-day kindness streak (+50 Karma)',
        icon: Icons.whatshot,
        unlocked: streakDays >= 7,
      ),
      KarmaBadge(
        title: '14-Day Beacon',
        subtitle: 'Reach 14 consecutive days (+100 Karma)',
        icon: Icons.emoji_events,
        unlocked: streakDays >= 14,
      ),
      KarmaBadge(
        title: 'Community Pillar',
        subtitle: 'Log 10+ acts of kindness',
        icon: Icons.location_city,
        unlocked: totalActs >= 10,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final badges = _badges();

    return Scaffold(
      appBar: AppBar(
        title: Text(userName != null ? '$userName\'s Karma' : 'Karma Profile'),
        actions: [
          if (onSignOut != null)
            IconButton(
              tooltip: 'Sign Out',
              icon: const Icon(Icons.logout),
              onPressed: onSignOut,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Card(
            color: cs.primaryContainer.withValues(alpha: 0.55),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.primary,
                child: Icon(Icons.military_tech, color: cs.onPrimary),
              ),
              title: Text(
                'Level: ${_levelTitle(totalKarma)}',
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Beginner • Explorer • Champion • Hero • Legend'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.secondaryContainer,
                child: Icon(Icons.leaderboard, color: cs.onSecondaryContainer),
              ),
              title: const Text('Leaderboard', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Compare Global, Country & Friends rankings'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => LeaderboardScreen(
                      userKarma: totalKarma,
                      userActs: totalActs,
                      userName: userName ?? 'You',
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.tertiaryContainer,
                child: Icon(Icons.insights, color: cs.onTertiaryContainer),
              ),
              title: const Text('Community Statistics', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Total users, activities & popular challenges'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CommunityStatsScreen(userActs: totalActs),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.primaryContainer,
                child: Icon(Icons.near_me_outlined, color: cs.onPrimaryContainer),
              ),
              title: const Text('Nearby Activities', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Volunteering, donations & local service'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NearbyActivitiesScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.secondaryContainer,
                child: Icon(Icons.forum_outlined, color: cs.onSecondaryContainer),
              ),
              title: const Text('Community Feed', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Share kindness, photos, likes & comments'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => CommunityFeedScreen(userName: userName ?? 'You'),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.tertiaryContainer,
                child: Icon(Icons.group_add_outlined, color: cs.onTertiaryContainer),
              ),
              title: const Text('Friends', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Find friends, follow & celebrate milestones'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const FriendsScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.primaryContainer,
                child: Icon(Icons.notifications_outlined, color: cs.onPrimaryContainer),
              ),
              title: const Text('Push Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Reminders, quotes & achievement alerts'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: cs.secondaryContainer,
                child: Icon(Icons.admin_panel_settings_outlined, color: cs.onSecondaryContainer),
              ),
              title: const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Manage users, challenges, badges & reports'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const AdminDashboardScreen(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  label: 'Total Karma',
                  value: '$totalKarma',
                  icon: Icons.volunteer_activism,
                  color: cs.primary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  label: 'Acts Logged',
                  value: '$totalActs',
                  icon: Icons.check_circle_outline,
                  color: cs.secondary,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  label: 'Streak',
                  value: '${streakDays}d',
                  icon: Icons.local_fire_department,
                  color: cs.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Badges',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: badges.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final badge = badges[index];
              return Card(
                color: badge.unlocked ? cs.secondaryContainer.withValues(alpha: 0.4) : null,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        badge.icon,
                        size: 28,
                        color: badge.unlocked ? cs.primary : cs.outline,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        badge.title,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        badge.subtitle,
                        style: theme.textTheme.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Appearance',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('System'), icon: Icon(Icons.brightness_auto)),
              ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode)),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode)),
            ],
            selected: {themeMode},
            onSelectionChanged: (set) => onThemeChanged(set.first),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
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
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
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
