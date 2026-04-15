import 'package:flutter/material.dart';

import '../domain/entities/offer_category.dart';
import 'app_card.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final OfferCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: scheme.primary.withOpacity(selected ? 0.35 : 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _icon(category),
              color: selected ? scheme.onPrimary : scheme.onSurface,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.label,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  category.shortDescription,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.72),
                      ),
                ),
              ],
            ),
          ),
          Icon(
            selected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: selected ? scheme.primary : scheme.onSurface.withOpacity(0.45),
          ),
        ],
      ),
    );
  }

  IconData _icon(OfferCategory c) => switch (c) {
        OfferCategory.drink => Icons.local_bar_outlined,
        OfferCategory.club => Icons.nightlife_outlined,
        OfferCategory.restaurant => Icons.restaurant_outlined,
        OfferCategory.night => Icons.dark_mode_outlined,
      };
}
