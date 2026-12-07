import 'package:flutter/material.dart';

/// Central AI Illustration matching reference screenshot:
/// - Layered soft purple/lavender tilted card effect
/// - Crisp white rounded central card with subtle glow
/// - Centered AI / brain / neural nodes icon
/// - Subtle floating sparkle elements around it
class AiGenerationIllustration extends StatefulWidget {
  const AiGenerationIllustration({super.key});

  @override
  State<AiGenerationIllustration> createState() => _AiGenerationIllustrationState();
}

class _AiGenerationIllustrationState extends State<AiGenerationIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.96, end: 1.04).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _pulseAnimation.value,
            child: child,
          );
        },
        child: SizedBox(
          width: 220,
          height: 150,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              // Ambient soft glow in background
              Container(
                width: 140,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF8B5CF6).withValues(alpha: 0.18),
                      blurRadius: 36,
                      spreadRadius: 10,
                    ),
                  ],
                ),
              ),

              // Left tilted decorative card
              Transform.rotate(
                angle: -0.16,
                child: Container(
                  width: 95,
                  height: 95,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3EEFF),
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),

              // Right tilted decorative card
              Transform.rotate(
                angle: 0.16,
                child: Container(
                  width: 95,
                  height: 95,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3EEFF),
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),

              // Main crisp white card
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6B21A8).withValues(alpha: 0.10),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF5FF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.filter_center_focus_rounded,
                        size: 30,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                  ),
                ),
              ),

              // Sparkles positioned around
              const Positioned(
                top: 8,
                left: 14,
                child: Icon(
                  Icons.auto_awesome,
                  size: 18,
                  color: Color(0xFF64748B),
                ),
              ),
              const Positioned(
                top: 4,
                right: 28,
                child: Icon(
                  Icons.star_rounded,
                  size: 14,
                  color: Color(0xFF94A3B8),
                ),
              ),
              const Positioned(
                bottom: 14,
                right: 12,
                child: Icon(
                  Icons.auto_awesome,
                  size: 20,
                  color: Color(0xFF64748B),
                ),
              ),
              const Positioned(
                bottom: 22,
                left: 36,
                child: Icon(
                  Icons.star_rounded,
                  size: 12,
                  color: Color(0xFFCBD5E1),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
