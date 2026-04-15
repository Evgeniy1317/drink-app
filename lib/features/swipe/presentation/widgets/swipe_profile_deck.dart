import 'package:flutter/material.dart';

import '../../../../core/domain/entities/user_entity.dart';
import '../../../../core/widgets/profile_card.dart';

typedef SwipeDecisionCallback = void Function(UserEntity user, SwipeDecision decision);

enum SwipeDecision { like, skip }

/// A small Tinder-style stack: drag the top card, release to commit.
class SwipeProfileDeck extends StatefulWidget {
  const SwipeProfileDeck({
    super.key,
    required this.users,
    required this.onDecided,
  });

  final List<UserEntity> users;
  final SwipeDecisionCallback onDecided;

  @override
  State<SwipeProfileDeck> createState() => _SwipeProfileDeckState();
}

class _SwipeProfileDeckState extends State<SwipeProfileDeck> with SingleTickerProviderStateMixin {
  late final AnimationController _flyOut = AnimationController(vsync: this, duration: const Duration(milliseconds: 220));

  Offset _drag = Offset.zero;
  SwipeDecision? _pending;
  UserEntity? _flyingUser;

  @override
  void dispose() {
    _flyOut.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.users.isEmpty) {
      return const Center(child: Text('You’re all caught up for now.'));
    }

    final top = widget.users.last;
    final behind = widget.users.length >= 2 ? widget.users[widget.users.length - 2] : null;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        final maxH = constraints.maxHeight;

        return ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              if (behind != null)
                Positioned.fill(
                  child: Transform.translate(
                    offset: const Offset(0, 10),
                    child: Transform.scale(
                      scale: 0.96,
                      child: IgnorePointer(
                        child: Opacity(
                          opacity: 0.75,
                          child: ProfileCard(user: behind, compact: true),
                        ),
                      ),
                    ),
                  ),
                ),
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _flyOut,
                  builder: (context, _) {
                    final t = Curves.easeInOut.transform(_flyOut.value);
                    final flying = _flyingUser != null && _pending != null;
                    final base = flying ? _drag : _drag;

                    final dx = flying
                        ? switch (_pending!) {
                            SwipeDecision.like => _lerpDouble(base.dx, maxW * 1.2, t),
                            SwipeDecision.skip => _lerpDouble(base.dx, -maxW * 1.2, t),
                          }
                        : base.dx;

                    final dy = flying ? _lerpDouble(base.dy, base.dy + 40 * t, t) : base.dy;

                    final rot = (dx / maxW) * 0.18;

                    return GestureDetector(
                      onPanUpdate: _flyOut.isAnimating
                          ? null
                          : (d) => setState(() {
                                _drag += d.delta;
                              }),
                      onPanEnd: _flyOut.isAnimating
                          ? null
                          : (details) => _handlePanEnd(top, maxW, details.velocity.pixelsPerSecond.dx),
                      child: Transform.translate(
                        offset: Offset(dx, dy),
                        child: Transform.rotate(
                          angle: rot,
                          child: Stack(
                            children: [
                              ProfileCard(user: top),
                              Positioned.fill(
                                child: IgnorePointer(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(18),
                                      gradient: LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Colors.red.withOpacity(_skipTint(dx, maxW)),
                                          Colors.transparent,
                                          Colors.green.withOpacity(_likeTint(dx, maxW)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _likeTint(double dx, double maxW) {
    final p = (dx / (maxW * 0.35)).clamp(0.0, 1.0);
    return Curves.easeOut.transform(p) * 0.22;
  }

  double _skipTint(double dx, double maxW) {
    final p = (-dx / (maxW * 0.35)).clamp(0.0, 1.0);
    return Curves.easeOut.transform(p) * 0.22;
  }

  Future<void> _handlePanEnd(UserEntity top, double maxW, double velocityX) async {
    final x = _drag.dx;
    final like = x > 110 || velocityX > 900;
    final skip = x < -110 || velocityX < -900;

    if (!like && !skip) {
      setState(() => _drag = Offset.zero);
      return;
    }

    final decision = like ? SwipeDecision.like : SwipeDecision.skip;
    setState(() {
      _pending = decision;
      _flyingUser = top;
    });

    await _flyOut.forward(from: 0);
    widget.onDecided(top, decision);

    if (!mounted) return;
    setState(() {
      _drag = Offset.zero;
      _pending = null;
      _flyingUser = null;
    });
    await _flyOut.reset();
  }

  static double _lerpDouble(double a, double b, double t) => a + (b - a) * t;
}
