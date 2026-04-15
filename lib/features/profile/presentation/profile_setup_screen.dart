import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/session_provider.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _bio = TextEditingController();
  int _age = 24;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (!mounted) return;
      final s = ref.read(sessionProvider);
      setState(() {
        _name.text = s.displayName;
        _bio.text = s.bio;
        _age = s.age;
      });
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    ref.read(sessionProvider.notifier).saveProfile(
          name: _name.text,
          age: _age,
          bio: _bio.text,
        );
    context.go(AppPaths.createOffer);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Text(
              'Keep it real — this is what people see on your card.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.75),
                  ),
            ),
            const SizedBox(height: 14),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _name,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Name'),
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.length < 2) return 'Add a name';
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text('Age', style: Theme.of(context).textTheme.titleSmall),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _age = math.max(18, _age - 1)),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Text('$_age'),
                      IconButton(
                        onPressed: () => setState(() => _age = math.min(99, _age + 1)),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _bio,
                    minLines: 3,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Bio',
                      alignLabelWithHint: true,
                    ),
                    inputFormatters: [LengthLimitingTextInputFormatter(240)],
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.length < 8) return 'A bit more detail helps';
                      return null;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppButton(label: 'Save & continue', onPressed: _save, icon: Icons.check),
          ],
        ),
      ),
    );
  }
}
