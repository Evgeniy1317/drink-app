import 'package:flutter/material.dart';

import '../domain/entities/user_entity.dart';
import 'app_card.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.user,
    this.compact = false,
  });

  final UserEntity user;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: compact ? 16 / 9 : 3 / 4,
            child: _PhotoHero(seed: user.id),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${user.name}, ${user.age}',
                  style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 16),
                    const SizedBox(width: 4),
                    Text('${user.distanceKm.toStringAsFixed(1)} km'),
                    const SizedBox(width: 12),
                    const Icon(Icons.star_rounded, size: 18, color: Color(0xFFFFD166)),
                    const SizedBox(width: 2),
                    Text(user.rating.toStringAsFixed(1)),
                  ],
                ),
                if (!compact) ...[
                  const SizedBox(height: 10),
                  Text(user.bio, style: textTheme.bodyMedium),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoHero extends StatelessWidget {
  const _PhotoHero({required this.seed});

  final String seed;

  @override
  Widget build(BuildContext context) {
    // Deterministic “photo” without assets or network.
    final hue = (seed.hashCode % 360).abs().toDouble();
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        HSLColor.fromAHSL(1, hue, 0.55, 0.45).toColor(),
        HSLColor.fromAHSL(1, (hue + 40) % 360, 0.55, 0.25).toColor(),
      ],
    );

    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Center(
        child: Icon(Icons.person, size: 72, color: Colors.white.withOpacity(0.85)),
      ),
    );
  }
}
