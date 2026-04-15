import 'package:flutter/material.dart';

import '../../../core/domain/entities/user_entity.dart';
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.peer});

  final UserEntity? peer;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();

  final List<_ChatBubble> _messages = const [
    _ChatBubble(text: 'Hey — want to grab that drink?', mine: false, at: '8:12 PM'),
    _ChatBubble(text: 'Yes. I’m free in ~20.', mine: true, at: '8:13 PM'),
    _ChatBubble(text: 'Perfect. Same category, same intent.', mine: false, at: '8:13 PM'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.peer?.name ?? 'Chat';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'UI-only demo (no backend yet).',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: _messages.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, i) => _BubbleTile(b: _messages[i]),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    minLines: 1,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      hintText: 'Message…',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  onPressed: () {
                    // UI-only: keep the field feeling “alive” without persistence.
                    _controller.clear();
                    FocusScope.of(context).unfocus();
                  },
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble {
  const _ChatBubble({required this.text, required this.mine, required this.at});

  final String text;
  final bool mine;
  final String at;
}

class _BubbleTile extends StatelessWidget {
  const _BubbleTile({required this.b});

  final _ChatBubble b;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final bubble = Material(
      color: b.mine ? scheme.primary.withOpacity(0.18) : scheme.surface,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(b.text),
            const SizedBox(height: 6),
            Text(
              b.at,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurface.withOpacity(0.55),
                  ),
            ),
          ],
        ),
      ),
    );

    return Align(
      alignment: b.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: bubble,
      ),
    );
  }
}
