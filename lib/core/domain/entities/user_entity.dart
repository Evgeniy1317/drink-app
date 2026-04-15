import 'package:flutter/foundation.dart';

@immutable
class UserEntity {
  const UserEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.bio,
    required this.photos,
    required this.distanceKm,
    required this.rating,
  });

  final String id;
  final String name;
  final int age;
  final String bio;
  /// Placeholder asset paths or stable keys for demo UI (no network required).
  final List<String> photos;
  final double distanceKm;
  final double rating;
}
