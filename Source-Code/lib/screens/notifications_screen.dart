import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _dailyChallengeReminder = true;
  bool _motivationalQuotes = true;
  bool _achievementAlerts = true;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 9, minute: 0);

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (picked != null) {
      setState(() => _reminderTime = picked);
    }
  }

  void _sendPreview(String title, String body) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title — $body'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Push Notifications'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(Icons.wb_sunny_outlined, color: cs.primary),
                  title: const Text('Daily Challenge Reminders'),
                  subtitle: Text('Every day at ${_reminderTime.format(context)}'),
                  value: _dailyChallengeReminder,
                  onChanged: (v) => setState(() => _dailyChallengeReminder = v),
                ),
                ListTile(
                  enabled: _dailyChallengeReminder,
                  leading: const Icon(Icons.schedule),
                  title: const Text('Reminder Time'),
                  trailing: Text(
                    _reminderTime.format(context),
                    style: theme.textTheme.labelLarge?.copyWith(color: cs.primary),
                  ),
                  onTap: _dailyChallengeReminder ? _pickTime : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              secondary: Icon(Icons.format_quote, color: cs.secondary),
              title: const Text('Motivational Messages'),
              subtitle: const Text('Receive uplifting kindness quotes during the day'),
              value: _motivationalQuotes,
              onChanged: (v) => setState(() => _motivationalQuotes = v),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: SwitchListTile(
              secondary: Icon(Icons.emoji_events_outlined, color: cs.tertiary),
              title: const Text('Achievement Notifications'),
              subtitle: const Text('Celebrate new badges, levels, and streak milestones'),
              value: _achievementAlerts,
              onChanged: (v) => setState(() => _achievementAlerts = v),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Test Notifications',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          FilledButton.tonalIcon(
            onPressed: () => _sendPreview(
              'Today\'s Challenge',
              'Help a neighbour today and earn +25 Karma!',
            ),
            icon: const Icon(Icons.notifications_active_outlined),
            label: const Text('Preview Challenge Reminder'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _sendPreview(
              'Daily Motivation',
              'No act of kindness, no matter how small, is ever wasted.',
            ),
            icon: const Icon(Icons.auto_awesome_outlined),
            label: const Text('Preview Motivational Message'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _sendPreview(
              'Badge Unlocked',
              'You earned the Kindness Starter badge!',
            ),
            icon: const Icon(Icons.emoji_events_outlined),
            label: const Text('Preview Achievement Alert'),
          ),
        ],
      ),
    );
  }
}
