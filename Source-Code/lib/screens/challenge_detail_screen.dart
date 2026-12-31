import 'package:flutter/material.dart';

import '../models/kindness_models.dart';

class ChallengeDetailScreen extends StatelessWidget {
  final DailyChallenge challenge;
  final VoidCallback onComplete;

  const ChallengeDetailScreen({
    super.key,
    required this.challenge,
    required this.onComplete,
  });

  Color _difficultyColor(String difficulty) {
    return switch (difficulty.toLowerCase()) {
      'hard' => const Color(0xFFD62828),
      'medium' => const Color(0xFFF77F00),
      _ => const Color(0xFF2A9D8F),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Challenge Details'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: challenge.category.color.withValues(alpha: 0.15),
                child: Icon(challenge.category.icon, color: challenge.category.color, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      challenge.category.label,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: challenge.category.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      challenge.title,
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Chip(
                avatar: Icon(Icons.bolt, size: 18, color: _difficultyColor(challenge.difficulty)),
                label: Text(
                  challenge.difficulty,
                  style: TextStyle(
                    color: _difficultyColor(challenge.difficulty),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Chip(
                avatar: const Icon(Icons.schedule, size: 18),
                label: Text(challenge.estimatedTime),
              ),
              Chip(
                avatar: Icon(Icons.stars, size: 18, color: cs.primary),
                label: Text('+${challenge.karmaPoints} Karma'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            'About this Challenge',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            challenge.description,
            style: theme.textTheme.bodyLarge?.copyWith(color: cs.onSurfaceVariant, height: 1.45),
          ),
          const SizedBox(height: 24),
          Text(
            'Instructions',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...List.generate(challenge.instructions.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: cs.primaryContainer,
                    child: Text(
                      '${i + 1}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: cs.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      challenge.instructions[i],
                      style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 28),
          SizedBox(
            height: 50,
            child: challenge.isCompleted
                ? FilledButton.tonalIcon(
                    onPressed: null,
                    icon: const Icon(Icons.check_circle),
                    label: const Text('Completed Today'),
                  )
                : FilledButton.icon(
                    onPressed: () {
                      onComplete();
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.check),
                    label: Text('Complete Challenge (+${challenge.karmaPoints} Karma)'),
                  ),
          ),
        ],
      ),
    );
  }
}
