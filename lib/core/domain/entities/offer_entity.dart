import 'package:flutter/foundation.dart';

import 'offer_category.dart';

@immutable
class OfferEntity {
  const OfferEntity({
    required this.id,
    required this.userId,
    required this.category,
    required this.subtype,
    required this.description,
    required this.createdAt,
    required this.expiresAt,
  });

  final String id;
  final String userId;
  final OfferCategory category;
  final String subtype;
  final String description;
  final DateTime createdAt;
  final DateTime expiresAt;
}
