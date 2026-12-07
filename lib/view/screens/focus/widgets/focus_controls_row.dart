import 'package:flutter/material.dart';
import 'focus_mascot.dart';

/// Focus Controls Row containing ONLY the centered FocusMascot
/// with a gentle, continuous floating up-and-down animation.
/// Lightweight and decoupled from timer state.
class FocusControlsRow extends StatefulWidget {
  const FocusControlsRow({super.key});

  @override
  State<FocusControlsRow> createState() => _FocusControlsRowState();
}

class _FocusControlsRowState extends State<FocusControlsRow>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _floatingAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _floatingAnim = Tween<double>(begin: -4.0, end: 4.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: AnimatedBuilder(
          animation: _floatingAnim,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, _floatingAnim.value),
              child: child,
            );
          },
          child: const FocusMascot(size: 64),
        ),
      ),
    );
  }
}
