import '../../domain/entities/offer_category.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/discovery_repository.dart';

class MockDiscoveryRepository implements DiscoveryRepository {
  static final List<UserEntity> _users = [
    const UserEntity(
      id: 'u1',
      name: 'Alex',
      age: 27,
      bio: 'Into rooftop bars and good playlists.',
      photos: ['demo:1'],
      distanceKm: 0.8,
      rating: 4.7,
    ),
    const UserEntity(
      id: 'u2',
      name: 'Jordan',
      age: 29,
      bio: 'Looking for low-key spots with great cocktails.',
      photos: ['demo:2'],
      distanceKm: 1.2,
      rating: 4.5,
    ),
    const UserEntity(
      id: 'u3',
      name: 'Sam',
      age: 24,
      bio: 'Night owl, not a party animal — just good vibes.',
      photos: ['demo:3'],
      distanceKm: 2.4,
      rating: 4.9,
    ),
    const UserEntity(
      id: 'u4',
      name: 'Riley',
      age: 31,
      bio: 'Foodie first. Wine second. Dancing optional.',
      photos: ['demo:4'],
      distanceKm: 3.1,
      rating: 4.6,
    ),
    const UserEntity(
      id: 'u5',
      name: 'Casey',
      age: 26,
      bio: 'Club nights with friends, always down to meet new people.',
      photos: ['demo:5'],
      distanceKm: 1.9,
      rating: 4.4,
    ),
    const UserEntity(
      id: 'u6',
      name: 'Taylor',
      age: 28,
      bio: 'Restaurant explorer — share plates > small talk.',
      photos: ['demo:6'],
      distanceKm: 0.6,
      rating: 4.8,
    ),
  ];

  @override
  Future<List<UserEntity>> fetchCandidates({
    required OfferCategory category,
    required String excludeUserId,
  }) async {
    // Deterministic shuffle per category for demo variety.
    final seed = category.index + excludeUserId.hashCode;
    final copy = [..._users]..sort((a, b) => (a.id.hashCode ^ seed).compareTo(b.id.hashCode ^ seed));
    return copy.where((u) => u.id != excludeUserId).toList();
  }
}
