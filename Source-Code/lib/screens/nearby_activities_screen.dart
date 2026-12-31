import 'package:flutter/material.dart';

class NearbyActivitiesScreen extends StatefulWidget {
  const NearbyActivitiesScreen({super.key});

  @override
  State<NearbyActivitiesScreen> createState() => _NearbyActivitiesScreenState();
}

class _NearbyActivitiesScreenState extends State<NearbyActivitiesScreen> {
  String _selectedType = 'All';
  final Set<String> _joinedIds = {};

  static const _opportunities = [
    _NearbyOpportunity(
      id: 'nb_1',
      title: 'Weekend Park Cleanup',
      type: 'Volunteering',
      distance: '1.2 km away',
      schedule: 'Sat, 8:00 AM',
      location: 'Central Community Park',
      karmaPoints: 45,
      icon: Icons.eco,
    ),
    _NearbyOpportunity(
      id: 'nb_2',
      title: 'Winter Clothes Donation Drive',
      type: 'Donation',
      distance: '1.8 km away',
      schedule: 'Daily, 9:00 AM - 6:00 PM',
      location: 'Town Hall Drop-off Point',
      karmaPoints: 35,
      icon: Icons.card_giftcard,
    ),
    _NearbyOpportunity(
      id: 'nb_3',
      title: 'Community Kitchen Meal Prep',
      type: 'Community Service',
      distance: '2.4 km away',
      schedule: 'Sun, 10:30 AM',
      location: 'Hope Sharing Center',
      karmaPoints: 60,
      icon: Icons.volunteer_activism,
    ),
    _NearbyOpportunity(
      id: 'nb_4',
      title: 'Little Library Book Drop',
      type: 'Donation',
      distance: '0.9 km away',
      schedule: 'Open anytime',
      location: 'Cedar Avenue Corner',
      karmaPoints: 25,
      icon: Icons.menu_book,
    ),
    _NearbyOpportunity(
      id: 'nb_5',
      title: 'Animal Shelter Dog Walking',
      type: 'Volunteering',
      distance: '3.1 km away',
      schedule: 'Sat & Sun, 4:00 PM',
      location: 'Paws & Care Rescue',
      karmaPoints: 40,
      icon: Icons.pets,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final filtered = _selectedType == 'All'
        ? _opportunities
        : _opportunities.where((o) => o.type == _selectedType).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Activities'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: ['All', 'Volunteering', 'Donation', 'Community Service'].map((type) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(type),
                    selected: _selectedType == type,
                    onSelected: (_) => setState(() => _selectedType = type),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                final joined = _joinedIds.contains(item.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: cs.primaryContainer,
                            child: Icon(item.icon, color: cs.onPrimaryContainer),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '${item.type} • ${item.distance}',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: cs.primary,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${item.location} • ${item.schedule}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: cs.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          joined
                              ? Chip(
                                  avatar: Icon(Icons.check_circle, size: 16, color: cs.secondary),
                                  label: const Text('Joined'),
                                  visualDensity: VisualDensity.compact,
                                )
                              : FilledButton.tonal(
                                  onPressed: () {
                                    setState(() => _joinedIds.add(item.id));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Saved "${item.title}" (+${item.karmaPoints} Karma)')),
                                    );
                                  },
                                  child: const Text('Join'),
                                ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NearbyOpportunity {
  final String id;
  final String title;
  final String type;
  final String distance;
  final String schedule;
  final String location;
  final int karmaPoints;
  final IconData icon;

  const _NearbyOpportunity({
    required this.id,
    required this.title,
    required this.type,
    required this.distance,
    required this.schedule,
    required this.location,
    required this.karmaPoints,
    required this.icon,
  });
}
