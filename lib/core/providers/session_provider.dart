import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../domain/entities/offer_category.dart';
import '../domain/entities/offer_entity.dart';

@immutable
class SessionState {
  const SessionState({
    this.onboardingCompleted = false,
    this.profileCompleted = false,
    this.offerCompleted = false,
    this.activeCategory,
    this.displayName = '',
    this.age = 21,
    this.bio = '',
    this.offer,
  });

  final bool onboardingCompleted;
  final bool profileCompleted;
  final bool offerCompleted;

  final OfferCategory? activeCategory;

  final String displayName;
  final int age;
  final String bio;

  final OfferEntity? offer;

  bool get isReadyToSwipe =>
      onboardingCompleted && profileCompleted && offerCompleted && activeCategory != null && offer != null;

  SessionState copyWith({
    bool? onboardingCompleted,
    bool? profileCompleted,
    bool? offerCompleted,
    OfferCategory? activeCategory,
    String? displayName,
    int? age,
    String? bio,
    OfferEntity? offer,
  }) {
    return SessionState(
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      profileCompleted: profileCompleted ?? this.profileCompleted,
      offerCompleted: offerCompleted ?? this.offerCompleted,
      activeCategory: activeCategory ?? this.activeCategory,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      bio: bio ?? this.bio,
      offer: offer ?? this.offer,
    );
  }
}

class SessionNotifier extends Notifier<SessionState> {
  @override
  SessionState build() => const SessionState();

  void selectCategoryAndFinishOnboarding(OfferCategory category) {
    state = state.copyWith(
      onboardingCompleted: true,
      activeCategory: category,
    );
  }

  void saveProfile({
    required String name,
    required int age,
    required String bio,
  }) {
    state = state.copyWith(
      profileCompleted: true,
      displayName: name.trim(),
      age: age,
      bio: bio.trim(),
    );
  }

  void createOffer({
    required String subtype,
    required String description,
    Duration ttl = const Duration(hours: 6),
  }) {
    final category = state.activeCategory;
    if (category == null) return;

    final now = DateTime.now();
    final offer = OfferEntity(
      id: 'offer_${now.millisecondsSinceEpoch}',
      userId: kLocalUserId,
      category: category,
      subtype: subtype.trim(),
      description: description.trim(),
      createdAt: now,
      expiresAt: now.add(ttl),
    );

    state = state.copyWith(
      offerCompleted: true,
      offer: offer,
    );
  }

  /// Dev escape hatch / future “reset onboarding”.
  void resetAll() {
    state = const SessionState();
  }
}

final sessionProvider = NotifierProvider<SessionNotifier, SessionState>(SessionNotifier.new);
