import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/entities/user_entity.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/providers/swipe_candidates_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_button.dart';
import 'widgets/swipe_profile_deck.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  List<UserEntity>? _deck;

  @override
  Widget build(BuildContext context) {
    ref.listen<SessionState>(sessionProvider, (prev, next) {
      final categoryChanged = prev?.activeCategory != next.activeCategory;
      final offerChanged = prev?.offer?.id != next.offer?.id;
      if (categoryChanged || offerChanged) {
        setState(() => _deck = null);
        ref.invalidate(swipeCandidatesProvider);
      }
    });

    final session = ref.watch(sessionProvider);
    final async = ref.watch(swipeCandidatesProvider);

    return async.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: const Text('Discover')),
        body: Center(child: Text('Could not load cards: $e')),
      ),
      data: (users) {
        _deck ??= [...users];
        final deck = _deck ?? const <UserEntity>[];

        return Scaffold(
          appBar: AppBar(
            title: Text(session.activeCategory?.label ?? 'Discover'),
            actions: [
              TextButton(
                onPressed: () => context.push(AppPaths.chat),
                child: const Text('Chats'),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              children: [
                if (session.offer != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Your offer: ${session.offer!.subtype} • expires soon (demo)',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                          ),
                    ),
                  ),
                const SizedBox(height: 8),
                Expanded(
                  child: SwipeProfileDeck(
                    users: deck,
                    onDecided: _onDecided,
                  ),
                ),
                if (deck.isEmpty && users.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  AppButton(
                    label: 'Reload demo stack',
                    variant: AppButtonVariant.secondary,
                    onPressed: () => setState(() => _deck = [...users]),
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Skip',
                        variant: AppButtonVariant.secondary,
                        expand: true,
                        onPressed: deck.isEmpty ? null : () => _forceDecision(SwipeDecision.skip),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AppButton(
                        label: 'Like',
                        expand: true,
                        icon: Icons.favorite_border,
                        onPressed: deck.isEmpty ? null : () => _forceDecision(SwipeDecision.like),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _forceDecision(SwipeDecision decision) {
    final deck = _deck;
    if (deck == null || deck.isEmpty) return;
    final top = deck.last;
    _onDecided(top, decision);
  }

  void _onDecided(UserEntity user, SwipeDecision decision) {
    setState(() {
      final deck = _deck;
      if (deck == null || deck.isEmpty) return;
      if (deck.last.id != user.id) return;
      deck.removeLast();
    });

    if (!mounted) return;
    if (decision == SwipeDecision.like) {
      context.push(AppPaths.match, extra: user);
    }
  }
}
