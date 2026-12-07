import 'package:flutter/material.dart';

class WavingHand extends StatefulWidget {
  const WavingHand({super.key});

  @override
  State<WavingHand> createState() => _WavingHandState();
}

class _WavingHandState extends State<WavingHand>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  double degToRad(double deg) => deg * (3.1415926535 / 180);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500), // 2.5s same as CSS
    )..repeat();

    _animation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: degToRad(0), end: degToRad(14)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(14), end: degToRad(-8)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(-8), end: degToRad(14)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(14), end: degToRad(-4)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(-4), end: degToRad(10)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(10), end: degToRad(0)), weight: 10),
      TweenSequenceItem(tween: Tween(begin: degToRad(0), end: degToRad(0)), weight: 40), // pause
    ]).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      child: const Text("👋", style: TextStyle(fontSize: 28)),
      builder: (context, child) {
        return Transform.rotate(
          angle: _animation.value,
          origin: const Offset(8, 8), // pivot adjust (like 70% 70%)
          child: child,
        );
      },
    );
  }
}
