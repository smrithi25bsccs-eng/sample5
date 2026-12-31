import 'package:flutter/material.dart';

enum KindnessCategory {
  helpingPeople('Helping People', Icons.volunteer_activism, Color(0xFFE05A47)),
  environment('Environment', Icons.eco, Color(0xFF2A9D8F)),
  animalCare('Animal Care', Icons.pets, Color(0xFFF4A261)),
  family('Family', Icons.family_restroom, Color(0xFFE76F51)),
  communityService('Community Service', Icons.groups, Color(0xFF457B9D));

  const KindnessCategory(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class KindnessAct {
  final String id;
  final String title;
  final String description;
  final KindnessCategory category;
  final int karmaPoints;
  final DateTime timestamp;
  final String? locationName;
  final String? photoLabel;
  final bool isFromChallenge;

  const KindnessAct({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.karmaPoints,
    required this.timestamp,
    this.locationName,
    this.photoLabel,
    this.isFromChallenge = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category.name,
        'karmaPoints': karmaPoints,
        'timestamp': timestamp.toIso8601String(),
        'locationName': locationName,
        'photoLabel': photoLabel,
        'isFromChallenge': isFromChallenge,
      };

  factory KindnessAct.fromJson(Map<String, dynamic> json) {
    return KindnessAct(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      category: KindnessCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => KindnessCategory.helpingPeople,
      ),
      karmaPoints: json['karmaPoints'] as int? ?? 10,
      timestamp: DateTime.parse(json['timestamp'] as String),
      locationName: json['locationName'] as String?,
      photoLabel: json['photoLabel'] as String?,
      isFromChallenge: json['isFromChallenge'] as bool? ?? false,
    );
  }
}

class DailyChallenge {
  final String id;
  final String title;
  final String description;
  final KindnessCategory category;
  final int karmaPoints;
  final String difficulty;
  final String estimatedTime;
  final List<String> instructions;
  final bool isCompleted;

  const DailyChallenge({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.karmaPoints,
    this.difficulty = 'Easy',
    this.estimatedTime = '10 min',
    this.instructions = const [],
    this.isCompleted = false,
  });

  DailyChallenge copyWith({bool? isCompleted}) {
    return DailyChallenge(
      id: id,
      title: title,
      description: description,
      category: category,
      karmaPoints: karmaPoints,
      difficulty: difficulty,
      estimatedTime: estimatedTime,
      instructions: instructions,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class CommunityPin {
  final String id;
  final String title;
  final String author;
  final String description;
  final KindnessCategory category;
  final int karmaPoints;
  final double x;
  final double y;
  final String locationName;
  final DateTime timestamp;

  const CommunityPin({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.category,
    required this.karmaPoints,
    required this.x,
    required this.y,
    required this.locationName,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'author': author,
        'description': description,
        'category': category.name,
        'karmaPoints': karmaPoints,
        'x': x,
        'y': y,
        'locationName': locationName,
        'timestamp': timestamp.toIso8601String(),
      };

  factory CommunityPin.fromJson(Map<String, dynamic> json) {
    return CommunityPin(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String? ?? 'Neighbor',
      description: json['description'] as String? ?? '',
      category: KindnessCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => KindnessCategory.helpingPeople,
      ),
      karmaPoints: json['karmaPoints'] as int? ?? 15,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      locationName: json['locationName'] as String? ?? 'Neighborhood',
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}

class KarmaBadge {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool unlocked;

  const KarmaBadge({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.unlocked,
  });
}
