import 'package:flutter/material.dart';

import '../models/kindness_models.dart';

class CommunityMapScreen extends StatefulWidget {
  final List<CommunityPin> pins;
  final void Function(CommunityPin pin) onAddPin;

  const CommunityMapScreen({
    super.key,
    required this.pins,
    required this.onAddPin,
  });

  @override
  State<CommunityMapScreen> createState() => _CommunityMapScreenState();
}

class _CommunityMapScreenState extends State<CommunityMapScreen> {
  KindnessCategory? _filter;
  bool _worldView = true;

  static final List<CommunityPin> _worldPins = [
    CommunityPin(
      id: 'wp_1',
      title: 'Community kitchen meal drive',
      author: 'Aarav M.',
      description: 'Served 150 hot lunches to students and commuters.',
      category: KindnessCategory.helpingPeople,
      karmaPoints: 50,
      x: 0.70,
      y: 0.45,
      locationName: 'India',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    CommunityPin(
      id: 'wp_2',
      title: 'Free Little Library restocked',
      author: 'Maya R.',
      description: 'Added 20 children\'s books and warm notes.',
      category: KindnessCategory.communityService,
      karmaPoints: 30,
      x: 0.20,
      y: 0.36,
      locationName: 'USA',
      timestamp: DateTime.now().subtract(const Duration(hours: 4)),
    ),
    CommunityPin(
      id: 'wp_3',
      title: 'Park tree planting',
      author: 'Liam K.',
      description: 'Planted 12 native saplings along the river path.',
      category: KindnessCategory.environment,
      karmaPoints: 45,
      x: 0.48,
      y: 0.28,
      locationName: 'UK',
      timestamp: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    CommunityPin(
      id: 'wp_4',
      title: 'Stray shelter supplies',
      author: 'Kenji S.',
      description: 'Donated blankets and food bowls to a local rescue.',
      category: KindnessCategory.animalCare,
      karmaPoints: 35,
      x: 0.85,
      y: 0.36,
      locationName: 'Japan',
      timestamp: DateTime.now().subtract(const Duration(hours: 8)),
    ),
    CommunityPin(
      id: 'wp_5',
      title: 'Beach cleanup crew',
      author: 'Lucas F.',
      description: 'Cleared 18 bags of plastic from the shoreline.',
      category: KindnessCategory.environment,
      karmaPoints: 55,
      x: 0.31,
      y: 0.68,
      locationName: 'Brazil',
      timestamp: DateTime.now().subtract(const Duration(hours: 10)),
    ),
    CommunityPin(
      id: 'wp_6',
      title: 'Family care packages',
      author: 'Chloe B.',
      description: 'Delivered groceries and handmade cards to elders.',
      category: KindnessCategory.family,
      karmaPoints: 30,
      x: 0.84,
      y: 0.72,
      locationName: 'Australia',
      timestamp: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    CommunityPin(
      id: 'wp_7',
      title: 'Solar study lamps shared',
      author: 'Zuri N.',
      description: 'Distributed rechargeable lamps to a rural school.',
      category: KindnessCategory.helpingPeople,
      karmaPoints: 60,
      x: 0.56,
      y: 0.56,
      locationName: 'Kenya',
      timestamp: DateTime.now().subtract(const Duration(hours: 14)),
    ),
  ];

  void _showPinDetails(CommunityPin pin) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: pin.category.color.withValues(alpha: 0.15),
                    child: Icon(pin.category.icon, color: pin.category.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pin.title,
                          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          '${pin.author} • ${pin.locationName}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Chip(label: Text('+${pin.karmaPoints}')),
                ],
              ),
              const SizedBox(height: 12),
              Text(pin.description, style: theme.textTheme.bodyMedium),
            ],
          ),
        );
      },
    );
  }

  void _showAddPinDialog() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    var category = KindnessCategory.communityService;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pin Kindness on Map',
                    style: Theme.of(ctx).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Title',
                      hintText: 'e.g. Shared umbrella at bus stop',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: locCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Neighborhood / Spot',
                      hintText: 'e.g. Oak Street Park',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: descCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: KindnessCategory.values.map((c) {
                      return ChoiceChip(
                        label: Text(c.label),
                        selected: category == c,
                        onSelected: (_) => setModalState(() => category = c),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (titleCtrl.text.trim().isEmpty) return;
                        final idx = widget.pins.length;
                        final x = 0.2 + ((idx * 0.23) % 0.6);
                        final y = 0.25 + ((idx * 0.19) % 0.55);
                        widget.onAddPin(
                          CommunityPin(
                            id: 'pin_${DateTime.now().millisecondsSinceEpoch}',
                            title: titleCtrl.text.trim(),
                            author: 'You',
                            description: descCtrl.text.trim().isEmpty
                                ? 'Shared a moment of kindness with the neighborhood.'
                                : descCtrl.text.trim(),
                            category: category,
                            karmaPoints: 25,
                            x: x,
                            y: y,
                            locationName: locCtrl.text.trim().isEmpty
                                ? 'Local Neighborhood'
                                : locCtrl.text.trim(),
                            timestamp: DateTime.now(),
                          ),
                        );
                        Navigator.pop(ctx);
                      },
                      child: const Text('Drop Pin (+25 Karma)'),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sourcePins = _worldView ? _worldPins : widget.pins;
    final visiblePins = _filter == null
        ? sourcePins
        : sourcePins.where((p) => p.category == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_worldView ? 'World Kindness Map' : 'Community Map'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(value: true, label: Text('World')),
                ButtonSegment(value: false, label: Text('Local')),
              ],
              selected: {_worldView},
              onSelectionChanged: (set) => setState(() => _worldView = set.first),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: Text('All (${widget.pins.length})'),
                  selected: _filter == null,
                  onSelected: (_) => setState(() => _filter = null),
                ),
                const SizedBox(width: 8),
                ...KindnessCategory.values.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      avatar: Icon(cat.icon, size: 16, color: cat.color),
                      label: Text(cat.label),
                      selected: _filter == cat,
                      onSelected: (_) => setState(() => _filter = cat),
                    ),
                  );
                }),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: cs.surfaceContainerLowest,
                    border: Border.all(color: cs.outlineVariant),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: InteractiveViewer(
                    minScale: 0.8,
                    maxScale: 2.5,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final w = constraints.maxWidth;
                        final h = constraints.maxHeight;
                        return Stack(
                          children: [
                            CustomPaint(
                              size: Size(w, h),
                              painter: _worldView
                                  ? _WorldMapPainter(cs)
                                  : _NeighborhoodMapPainter(cs),
                            ),
                            ...visiblePins.map((pin) {
                              return Positioned(
                                left: (pin.x * w) - 20,
                                top: (pin.y * h) - 20,
                                child: GestureDetector(
                                  onTap: () => _showPinDetails(pin),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: pin.category.color,
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withValues(alpha: 0.2),
                                              blurRadius: 6,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Icon(
                                          pin.category.icon,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: cs.surface.withValues(alpha: 0.9),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          pin.locationName,
                                          style: Theme.of(context).textTheme.labelSmall,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPinDialog,
        icon: const Icon(Icons.add_location_alt),
        label: const Text('Pin Kindness'),
      ),
    );
  }
}

class _NeighborhoodMapPainter extends CustomPainter {
  final ColorScheme cs;
  _NeighborhoodMapPainter(this.cs);

  @override
  void paint(Canvas canvas, Size size) {
    final parkPaint = Paint()..color = cs.secondaryContainer.withValues(alpha: 0.35);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.55, size.height * 0.12, size.width * 0.35, size.height * 0.28),
        const Radius.circular(24),
      ),
      parkPaint,
    );

    final roadPaint = Paint()
      ..color = cs.outlineVariant.withValues(alpha: 0.45)
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.35), Offset(size.width, size.height * 0.42), roadPaint);
    canvas.drawLine(Offset(0, size.height * 0.68), Offset(size.width, size.height * 0.62), roadPaint);
    canvas.drawLine(Offset(size.width * 0.32, 0), Offset(size.width * 0.38, size.height), roadPaint);
    canvas.drawLine(Offset(size.width * 0.72, 0), Offset(size.width * 0.66, size.height), roadPaint);
  }

  @override
  bool shouldRepaint(covariant _NeighborhoodMapPainter oldDelegate) => false;
}

class _WorldMapPainter extends CustomPainter {
  final ColorScheme cs;
  _WorldMapPainter(this.cs);

  @override
  void paint(Canvas canvas, Size size) {
    final landPaint = Paint()..color = cs.secondaryContainer.withValues(alpha: 0.55);
    final gridPaint = Paint()
      ..color = cs.outlineVariant.withValues(alpha: 0.25)
      ..strokeWidth = 1;

    for (var i = 1; i < 6; i++) {
      final y = size.height * (i / 6);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
      final x = size.width * (i / 6);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }

    // Simplified stylized continents
    final continents = [
      // North America
      Rect.fromLTWH(size.width * 0.08, size.height * 0.18, size.width * 0.22, size.height * 0.28),
      // South America
      Rect.fromLTWH(size.width * 0.24, size.height * 0.52, size.width * 0.14, size.height * 0.30),
      // Europe
      Rect.fromLTWH(size.width * 0.44, size.height * 0.18, size.width * 0.16, size.height * 0.18),
      // Africa
      Rect.fromLTWH(size.width * 0.45, size.height * 0.38, size.width * 0.19, size.height * 0.34),
      // Asia
      Rect.fromLTWH(size.width * 0.60, size.height * 0.18, size.width * 0.30, size.height * 0.34),
      // Australia
      Rect.fromLTWH(size.width * 0.76, size.height * 0.62, size.width * 0.16, size.height * 0.18),
    ];

    for (final rect in continents) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(28)),
        landPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WorldMapPainter oldDelegate) => false;
}
