import 'package:flutter/material.dart';

import '../models/kindness_models.dart';

class HomeScreen extends StatelessWidget {
  final int totalKarma;
  final int streakDays;
  final List<DailyChallenge> challenges;
  final void Function(DailyChallenge challenge) onCompleteChallenge;
  final VoidCallback onLogAct;

  const HomeScreen({
    super.key,
    required this.totalKarma,
    required this.streakDays,
    required this.challenges,
    required this.onCompleteChallenge,
    required this.onLogAct,
  });

  String _levelTitle(int karma) {
    if (karma >= 500) return 'Kindness Beacon';
    if (karma >= 250) return 'Community Champion';
    if (karma >= 100) return 'Ripple Maker';
    return 'Kindness Sprout';
  }

  int _nextLevelTarget(int karma) {
    if (karma >= 500) return 1000;
    if (karma >= 250) return 500;
    if (karma >= 100) return 250;
    return 100;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final completedCount = challenges.where((c) => c.isCompleted).length;
    final nextTarget = _nextLevelTarget(totalKarma);
    final progress = (totalKarma / nextTarget).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text('KindnessKarma'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Chip(
              avatar: Icon(Icons.local_fire_department, color: cs.primary, size: 18),
              label: Text('$streakDays d streak'),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [cs.primaryContainer, cs.secondaryContainer],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _levelTitle(totalKarma),
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: cs.onPrimaryContainer.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalKarma Karma',
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: cs.surface.withValues(alpha: 0.85),
                      child: Icon(Icons.volunteer_activism, color: cs.primary, size: 28),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: cs.surface.withValues(alpha: 0.45),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$totalKarma / $nextTarget pts to next level',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Challenges',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                '$completedCount/${challenges.length} done',
                style: theme.textTheme.labelLarge?.copyWith(color: cs.primary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...challenges.map((challenge) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: challenge.category.color.withValues(alpha: 0.15),
                    child: Icon(challenge.category.icon, color: challenge.category.color),
                  ),
                  title: Text(
                    challenge.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      decoration: challenge.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(challenge.description),
                  ),
                  trailing: challenge.isCompleted
                      ? Icon(Icons.check_circle, color: cs.secondary, size: 28)
                      : FilledButton.tonal(
                          onPressed: () => onCompleteChallenge(challenge),
                          child: Text('+${challenge.karmaPoints}'),
                        ),
                ),
              ),
            );
          }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onLogAct,
        icon: const Icon(Icons.add),
        label: const Text('Log Kindness'),
      ),
    );
  }
}
