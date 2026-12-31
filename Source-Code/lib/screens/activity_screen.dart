import 'package:flutter/material.dart';

import '../models/kindness_models.dart';
import '../widgets/kindness_calendar.dart';

class ActivityScreen extends StatefulWidget {
  final List<KindnessAct> acts;
  final VoidCallback onLogAct;

  const ActivityScreen({
    super.key,
    required this.acts,
    required this.onLogAct,
  });

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  KindnessCategory? _selectedCategory;

  List<int> _weeklyKarma() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final totals = List<int>.filled(7, 0);
    for (final act in widget.acts) {
      final actDay = DateTime(act.timestamp.year, act.timestamp.month, act.timestamp.day);
      final diff = today.difference(actDay).inDays;
      if (diff >= 0 && diff < 7) {
        totals[6 - diff] += act.karmaPoints;
      }
    }
    return totals;
  }

  String _formatDate(DateTime dt) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final weekly = _weeklyKarma();
    final maxVal = weekly.fold<int>(10, (a, b) => a > b ? a : b);

    final filtered = _selectedCategory == null
        ? widget.acts
        : widget.acts.where((a) => a.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Activity & Tracking'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          KindnessCalendar(acts: widget.acts),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '7-Day Karma Trend',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Total: ${widget.acts.fold<int>(0, (s, a) => s + a.karmaPoints)} Karma',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: cs.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 110,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(7, (i) {
                        final val = weekly[i];
                        final ratio = val / maxVal;
                        final day = DateTime.now().subtract(Duration(days: 6 - i));
                        const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                        final label = labels[day.weekday - 1];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              val > 0 ? '$val' : '',
                              style: theme.textTheme.labelSmall,
                            ),
                            const SizedBox(height: 4),
                            Container(
                              width: 22,
                              height: (70 * ratio).clamp(6.0, 70.0),
                              decoration: BoxDecoration(
                                color: val > 0 ? cs.primary : cs.surfaceContainerHighest,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(label, style: theme.textTheme.labelSmall),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
                const SizedBox(width: 8),
                ...KindnessCategory.values.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(cat.icon, size: 16, color: cat.color),
                      label: Text(cat.label),
                      selected: _selectedCategory == cat,
                      onSelected: (_) => setState(() => _selectedCategory = cat),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (filtered.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Text(
                  'No acts logged in this category yet.',
                  style: theme.textTheme.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                ),
              ),
            )
          else
            ...filtered.map((act) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: act.category.color.withValues(alpha: 0.15),
                      child: Icon(act.category.icon, color: act.category.color),
                    ),
                    title: Text(act.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (act.description.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Text(act.description),
                        ],
                        const SizedBox(height: 4),
                        Text(
                          [
                            act.category.label,
                            _formatDate(act.timestamp),
                            if (act.locationName != null && act.locationName!.isNotEmpty)
                              act.locationName!,
                            if (act.photoLabel != null) '📷 Photo attached',
                          ].join(' • '),
                          style: theme.textTheme.labelSmall?.copyWith(color: cs.onSurfaceVariant),
                        ),
                      ],
                    ),
                    trailing: Chip(
                      label: Text('+${act.karmaPoints}'),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: widget.onLogAct,
        icon: const Icon(Icons.add),
        label: const Text('Log Act'),
      ),
    );
  }
}
