import '../entities/offer_category.dart';
import '../entities/user_entity.dart';

/// Supplies other people to swipe on for a given intent category.
abstract class DiscoveryRepository {
  Future<List<UserEntity>> fetchCandidates({
    required OfferCategory category,
    required String excludeUserId,
  });
}
