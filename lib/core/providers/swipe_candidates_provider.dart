import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../domain/entities/user_entity.dart';
import 'repository_providers.dart';
import 'session_provider.dart';

final swipeCandidatesProvider = FutureProvider<List<UserEntity>>((ref) async {
  final session = ref.watch(sessionProvider);
  final category = session.activeCategory;
  if (category == null || !session.offerCompleted) return const [];

  final repo = ref.watch(discoveryRepositoryProvider);
  return repo.fetchCandidates(category: category, excludeUserId: kLocalUserId);
});
