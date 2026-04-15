import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/entities/offer_category.dart';
import '../../../core/providers/session_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

class CreateOfferScreen extends ConsumerStatefulWidget {
  const CreateOfferScreen({super.key});

  @override
  ConsumerState<CreateOfferScreen> createState() => _CreateOfferScreenState();
}

class _CreateOfferScreenState extends ConsumerState<CreateOfferScreen> {
  final _formKey = GlobalKey<FormState>();
  final _subtype = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _subtype.dispose();
    _description.dispose();
    super.dispose();
  }

  List<String> _suggestions(OfferCategory category) {
    return switch (category) {
      OfferCategory.drink => const ['Bar', 'Wine bar', 'Pub', 'Home drinks', 'Rooftop'],
      OfferCategory.club => const ['House', 'Techno', 'Hip-hop room', 'Lounge club'],
      OfferCategory.restaurant => const ['Casual dinner', 'Tasting menu', 'Late reservations'],
      OfferCategory.night => const ['Speakeasy', 'Live jazz', 'Social lounge'],
    };
  }

  void _publish() {
    if (!_formKey.currentState!.validate()) return;

    ref.read(sessionProvider.notifier).createOffer(
          subtype: _subtype.text,
          description: _description.text,
        );
    context.go(AppPaths.home);
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);
    final category = session.activeCategory;

    if (category == null) {
      return const Scaffold(
        body: Center(child: Text('Missing category — go back to onboarding.')),
      );
    }

    final suggestions = _suggestions(category);

    return Scaffold(
      appBar: AppBar(title: const Text('Create your offer')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'Active category: ${category.label}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'Your offer is what you want to do tonight. People only see you in this category.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.75),
                  ),
            ),
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick subtype', style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: suggestions
                        .map(
                          (s) => ActionChip(
                            label: Text(s),
                            onPressed: () => setState(() => _subtype.text = s),
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _subtype,
                    decoration: const InputDecoration(
                      labelText: 'Subtype',
                      hintText: 'Bar / tasting menu / house room…',
                    ),
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.length < 2) return 'Pick or type a subtype';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _description,
                    minLines: 3,
                    maxLines: 6,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      alignLabelWithHint: true,
                      hintText: 'What are you offering? Keep it respectful (18+ social).',
                    ),
                    inputFormatters: [LengthLimitingTextInputFormatter(280)],
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.length < 12) return 'Add a bit more context';
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppButton(label: 'Publish offer', onPressed: _publish, icon: Icons.bolt_outlined),
          ],
        ),
      ),
    );
  }
}
