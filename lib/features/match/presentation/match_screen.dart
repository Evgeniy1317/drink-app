import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/domain/entities/user_entity.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/profile_card.dart';

class MatchScreen extends StatelessWidget {
  const MatchScreen({super.key, required this.matchedUser});

  final UserEntity? matchedUser;

  @override
  Widget build(BuildContext context) {
    final user = matchedUser;

    return Scaffold(
      appBar: AppBar(title: const Text('It’s a match')),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: Column(
          children: [
            Text(
              user == null ? 'Match recorded (demo).' : 'You both liked each other.',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 14),
            if (user != null) Expanded(child: SingleChildScrollView(child: ProfileCard(user: user))),
            if (user == null) const Spacer(),
            const SizedBox(height: 12),
            AppButton(
              label: 'Send a message',
              icon: Icons.chat_bubble_outline,
              onPressed: user == null ? null : () => context.push(AppPaths.chat, extra: user),
            ),
            const SizedBox(height: 10),
            AppButton(
              label: 'Keep swiping',
              variant: AppButtonVariant.ghost,
              onPressed: () => context.go(AppPaths.home),
            ),
          ],
        ),
      ),
    );
  }
}
