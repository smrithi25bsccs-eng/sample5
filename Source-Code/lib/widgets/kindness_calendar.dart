import 'package:flutter/material.dart';

import '../models/kindness_models.dart';

class KindnessCalendar extends StatefulWidget {
  final List<KindnessAct> acts;

  const KindnessCalendar({
    super.key,
    required this.acts,
  });

  @override
  State<KindnessCalendar> createState() => _KindnessCalendarState();
}

class _KindnessCalendarState extends State<KindnessCalendar> {
  late DateTime _displayedMonth;
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _displayedMonth = DateTime(now.year, now.month);
    _selectedDay = DateTime(now.year, now.month, now.day);
  }

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];
  static const _weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  Map<DateTime, List<KindnessAct>> _actsByDay() {
    final map = <DateTime, List<KindnessAct>>{};
    for (final act in widget.acts) {
      final key = DateTime(act.timestamp.year, act.timestamp.month, act.timestamp.day);
      map.putIfAbsent(key, () => []).add(act);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final actsMap = _actsByDay();

    final firstOfMonth = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final daysInMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1, 0).day;
    final leadingBlanks = firstOfMonth.weekday - 1;
    final totalCells = leadingBlanks + daysInMonth;
    final today = DateTime.now();
    final todayKey = DateTime(today.year, today.month, today.day);

    final selectedActs = _selectedDay == null ? <KindnessAct>[] : (actsMap[_selectedDay!] ?? []);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Kindness Calendar',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () => setState(() {
                        _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month - 1);
                      }),
                    ),
                    Text(
                      '${_months[_displayedMonth.month - 1]} ${_displayedMonth.year}',
                      style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () => setState(() {
                        _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month + 1);
                      }),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _weekdays
                  .map((d) => SizedBox(
                        width: 32,
                        child: Text(
                          d,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: cs.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(height: 6),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: totalCells,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
              ),
              itemBuilder: (context, index) {
                if (index < leadingBlanks) {
                  return const SizedBox.shrink();
                }
                final day = index - leadingBlanks + 1;
                final cellDate = DateTime(_displayedMonth.year, _displayedMonth.month, day);
                final hasActs = actsMap.containsKey(cellDate);
                final isSelected = _selectedDay == cellDate;
                final isToday = cellDate == todayKey;

                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = cellDate),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? cs.primary
                          : hasActs
                              ? cs.secondaryContainer
                              : null,
                      shape: BoxShape.circle,
                      border: isToday && !isSelected
                          ? Border.all(color: cs.primary, width: 1.5)
                          : null,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$day',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: isSelected
                                  ? cs.onPrimary
                                  : hasActs
                                      ? cs.onSecondaryContainer
                                      : cs.onSurface,
                              fontWeight: hasActs || isToday ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          if (hasActs)
                            Container(
                              width: 4,
                              height: 4,
                              margin: const EdgeInsets.only(top: 1),
                              decoration: BoxDecoration(
                                color: isSelected ? cs.onPrimary : cs.secondary,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            if (selectedActs.isNotEmpty) ...[
              const Divider(height: 20),
              ...selectedActs.map(
                (act) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(act.category.icon, size: 16, color: act.category.color),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          act.title,
                          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '+${act.karmaPoints}',
                        style: theme.textTheme.labelSmall?.copyWith(color: cs.primary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
