import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/entities/offer_category.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/category_card.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  OfferCategory? _selected;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (!mounted) return;
      final existing = ref.read(sessionProvider).activeCategory;
      if (existing != null) setState(() => _selected = existing);
    });
  }

  void _continue() {
    final category = _selected;
    if (category == null) return;

    ref.read(sessionProvider.notifier).selectCategoryAndFinishOnboarding(category);
    context.go(AppPaths.profileSetup);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pick your vibe')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            'Choose ONE active category. You’ll only see people with the same intent.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withOpacity(0.75),
                ),
          ),
          const SizedBox(height: 14),
          ...OfferCategory.values.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CategoryCard(
                category: c,
                selected: _selected == c,
                onTap: () => setState(() => _selected = c),
              ),
            ),
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'Continue',
            onPressed: _selected == null ? null : _continue,
            icon: Icons.arrow_forward,
          ),
        ],
      ),
    );
  }
}
