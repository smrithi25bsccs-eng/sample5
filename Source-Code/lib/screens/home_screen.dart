import 'package:flutter/material.dart';

import '../models/kindness_models.dart';
import '../services/karma_storage_service.dart';
import 'challenge_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final int totalKarma;
  final int streakDays;
  final List<DailyChallenge> challenges;
  final List<KindnessAct> recentActs;
  final void Function(DailyChallenge challenge) onCompleteChallenge;
  final VoidCallback onLogAct;

  const HomeScreen({
    super.key,
    required this.totalKarma,
    required this.streakDays,
    required this.challenges,
    required this.recentActs,
    required this.onCompleteChallenge,
    required this.onLogAct,
  });

  static const _quotes = [
    (
      quote: 'No act of kindness, no matter how small, is ever wasted.',
      author: 'Aesop',
    ),
    (
      quote: 'Carry out a random act of kindness, with no expectation of reward.',
      author: 'Princess Diana',
    ),
    (
      quote: 'Kindness is a language which the deaf can hear and the blind can see.',
      author: 'Mark Twain',
    ),
    (
      quote: 'A single act of kindness throws out roots in all directions.',
      author: 'Amelia Earhart',
    ),
  ];

  String _levelTitle(int karma) {
    if (karma >= 1000) return 'Legend';
    if (karma >= 500) return 'Hero';
    if (karma >= 250) return 'Champion';
    if (karma >= 100) return 'Explorer';
    return 'Beginner';
  }

  int _nextLevelTarget(int karma) {
    if (karma >= 1000) return 2000;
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
    final quoteOfDay = _quotes[DateTime.now().day % _quotes.length];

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
          const SizedBox(height: 16),
          Card(
            color: cs.tertiaryContainer.withValues(alpha: 0.45),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.format_quote, color: cs.tertiary, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          quoteOfDay.quote,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontStyle: FontStyle.italic,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '— ${quoteOfDay.author}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Today\'s Challenge',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                onPressed: () => _showRandomChallengeSheet(context),
                icon: const Icon(Icons.casino_outlined, size: 18),
                label: const Text('Surprise Me'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...challenges.map((challenge) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ChallengeDetailScreen(
                          challenge: challenge,
                          onComplete: () => onCompleteChallenge(challenge),
                        ),
                      ),
                    );
                  },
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
          const SizedBox(height: 20),
          Text(
            'Special Unlockable Challenges',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...KarmaStorageService.unlockableChallenges(
            challenges.where((c) => c.isCompleted).map((c) => c.id).toSet(),
          ).map((item) {
            final unlocked = totalKarma >= item.requiredKarma;
            final ch = item.challenge;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                color: unlocked ? null : cs.surfaceContainerHighest.withValues(alpha: 0.5),
                child: ListTile(
                  onTap: unlocked
                      ? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ChallengeDetailScreen(
                                challenge: ch,
                                onComplete: () => onCompleteChallenge(ch),
                              ),
                            ),
                          );
                        }
                      : null,
                  leading: CircleAvatar(
                    backgroundColor: unlocked
                        ? ch.category.color.withValues(alpha: 0.15)
                        : cs.outlineVariant.withValues(alpha: 0.4),
                    child: Icon(
                      unlocked ? ch.category.icon : Icons.lock_outline,
                      color: unlocked ? ch.category.color : cs.onSurfaceVariant,
                    ),
                  ),
                  title: Text(
                    ch.title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: unlocked ? null : cs.onSurfaceVariant,
                    ),
                  ),
                  subtitle: Text(
                    unlocked
                        ? ch.description
                        : 'Unlock at ${item.requiredKarma} Karma (${item.requiredKarma - totalKarma} more needed)',
                  ),
                  trailing: unlocked
                      ? FilledButton.tonal(
                          onPressed: () => onCompleteChallenge(ch),
                          child: Text('+${ch.karmaPoints}'),
                        )
                      : Chip(
                          avatar: const Icon(Icons.lock, size: 14),
                          label: Text('${item.requiredKarma}'),
                          visualDensity: VisualDensity.compact,
                        ),
                ),
              ),
            );
          }),
          if (recentActs.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Completed Activities',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...recentActs.take(3).map((act) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: act.category.color.withValues(alpha: 0.15),
                      child: Icon(act.category.icon, color: act.category.color),
                    ),
                    title: Text(act.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: act.locationName != null ? Text(act.locationName!) : null,
                    trailing: Chip(
                      label: Text('+${act.karmaPoints}'),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              );
            }),
          ],
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: onLogAct,
        icon: const Icon(Icons.add),
        label: const Text('Log Kindness'),
      ),
    );
  }

  void _showRandomChallengeSheet(BuildContext context) {
    KindnessCategory? selectedPref;
    var generated = KarmaStorageService.generateRandomChallenge(
      history: recentActs,
      preferredCategory: selectedPref,
    );

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final theme = Theme.of(ctx);
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Random Challenge Generator',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        ChoiceChip(
                          label: const Text('Any'),
                          selected: selectedPref == null,
                          onSelected: (_) {
                            setModalState(() {
                              selectedPref = null;
                              generated = KarmaStorageService.generateRandomChallenge(
                                history: recentActs,
                                preferredCategory: null,
                              );
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        ...KindnessCategory.values.map((cat) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(cat.label),
                              selected: selectedPref == cat,
                              onSelected: (_) {
                                setModalState(() {
                                  selectedPref = cat;
                                  generated = KarmaStorageService.generateRandomChallenge(
                                    history: recentActs,
                                    preferredCategory: cat,
                                  );
                                });
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: generated.category.color.withValues(alpha: 0.15),
                        child: Icon(generated.category.icon, color: generated.category.color),
                      ),
                      title: Text(generated.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${generated.description}\n${generated.difficulty} • ${generated.estimatedTime}'),
                      isThreeLine: true,
                      trailing: Chip(label: Text('+${generated.karmaPoints}')),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          setModalState(() {
                            generated = KarmaStorageService.generateRandomChallenge(
                              history: recentActs,
                              preferredCategory: selectedPref,
                            );
                          });
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Re-roll'),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: () {
                            onCompleteChallenge(generated);
                            Navigator.pop(ctx);
                          },
                          child: Text('Complete (+${generated.karmaPoints} Karma)'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
