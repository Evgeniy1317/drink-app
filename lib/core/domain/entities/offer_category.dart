/// High-level intent users match on. Kept separate from Material `Category`.
enum OfferCategory {
  drink,
  club,
  restaurant,
  night,
}

extension OfferCategoryX on OfferCategory {
  String get label => switch (this) {
        OfferCategory.drink => 'Drink',
        OfferCategory.club => 'Club',
        OfferCategory.restaurant => 'Restaurant',
        OfferCategory.night => 'Night vibe',
      };

  String get shortDescription => switch (this) {
        OfferCategory.drink => 'Casual drinks nearby',
        OfferCategory.club => 'Dance floors & DJs',
        OfferCategory.restaurant => 'Food-first plans',
        OfferCategory.night => 'Adult social energy (no explicit content)',
      };
}
