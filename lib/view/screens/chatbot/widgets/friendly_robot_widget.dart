import 'package:flutter/material.dart';

/// Custom Painter that accurately renders the friendly AI robot assistant
/// from the reference design:
/// - Friendly cute head with rounded purple ears/headphones
/// - Antenna with purple circle tip
/// - Shiny visor screen with glowing happy curved eyes (^_^) and smile
/// - White body and arms holding a purple book with a star
/// - Soft purple glow background and floating sparkle stars
class FriendlyRobotWidget extends StatelessWidget {
  final double size;

  const FriendlyRobotWidget({
    super.key,
    this.size = 220,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 1.05,
      child: CustomPaint(
        painter: _FriendlyRobotPainter(),
      ),
    );
  }
}

/// Mini version of the robot for the AI response avatar and app bar
class RobotAvatarWidget extends StatelessWidget {
  final double size;

  const RobotAvatarWidget({
    super.key,
    this.size = 36,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF0EBFF),
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFE2D6FF),
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A7C3AED),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: CustomPaint(
          size: Size(size, size),
          painter: _MiniRobotAvatarPainter(),
        ),
      ),
    );
  }
}

class _FriendlyRobotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset center = Offset(w * 0.5, h * 0.48);

    // 1. Soft glowing circular backdrop
    final Paint glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFEADBFF).withOpacity(0.85),
          const Color(0xFFF3EBFF).withOpacity(0.5),
          const Color(0xFFFAF7FF).withOpacity(0.0),
        ],
      ).createShader(Rect.fromCircle(center: Offset(center.dx, h * 0.42), radius: w * 0.46));

    canvas.drawCircle(Offset(center.dx, h * 0.42), w * 0.46, glowPaint);

    // 2. Sparkles (4-pointed stars)
    _drawSparkle(canvas, Offset(w * 0.25, h * 0.30), 12, const Color(0xFF9F75FF));
    _drawSparkle(canvas, Offset(w * 0.25, h * 0.42), 10, const Color(0xFFBCA6FF));
    _drawSparkle(canvas, Offset(w * 0.78, h * 0.29), 11, const Color(0xFFC7B3FF));
    _drawSparkle(canvas, Offset(w * 0.81, h * 0.35), 15, const Color(0xFF7C3AED));

    // 3. Antenna
    final Paint purpleAntenna = Paint()
      ..color = const Color(0xFF9066FF)
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawLine(Offset(center.dx, h * 0.30), Offset(center.dx, h * 0.28), purpleAntenna);

    final Paint antennaBall = Paint()..color = const Color(0xFF7C3AED);
    canvas.drawCircle(Offset(center.dx, h * 0.28), 6.5, antennaBall);
    final Paint antennaBallGlow = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(center.dx - 1.5, h * 0.28 - 1.5), 2.2, antennaBallGlow);

    // 4. Headphones / Ears
    final Paint earPaint = Paint()..color = const Color(0xFFB197FC);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.32, h * 0.37), width: 14, height: 26),
        const Radius.circular(8),
      ),
      earPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(w * 0.68, h * 0.37), width: 14, height: 26),
        const Radius.circular(8),
      ),
      earPaint,
    );

    // 5. White Outer Head
    final Paint headWhite = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final Paint headShadow = Paint()
      ..color = const Color(0x1F6B46C1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    final RRect headRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, h * 0.37), width: w * 0.39, height: h * 0.26),
      const Radius.circular(38),
    );
    canvas.drawRRect(headRRect, headShadow);
    canvas.drawRRect(headRRect, headWhite);

    // Subtle head rim border
    final Paint headRim = Paint()
      ..color = const Color(0xFFEDE5FF)
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(headRRect, headRim);

    // 6. Visor (Dark Navy Screen)
    final RRect visorRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, h * 0.37), width: w * 0.29, height: h * 0.17),
      const Radius.circular(24),
    );
    final Paint visorPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1E1B4B), Color(0xFF2E1065)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(visorRRect.outerRect);
    canvas.drawRRect(visorRRect, visorPaint);

    // 7. Visor Screen Eyes & Smile (Glowing Cyan/Teal/White curved happy eyes)
    final Paint cyanGlow = Paint()
      ..color = const Color(0xFF67E8F9)
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Left curved happy eye
    final Path leftEye = Path();
    leftEye.moveTo(w * 0.435, h * 0.37);
    leftEye.quadraticBezierTo(w * 0.46, h * 0.345, w * 0.485, h * 0.37);
    canvas.drawPath(leftEye, cyanGlow);

    // Right curved happy eye
    final Path rightEye = Path();
    rightEye.moveTo(w * 0.515, h * 0.37);
    rightEye.quadraticBezierTo(w * 0.54, h * 0.345, w * 0.565, h * 0.37);
    canvas.drawPath(rightEye, cyanGlow);

    // Smile
    final Path smile = Path();
    smile.moveTo(w * 0.485, h * 0.388);
    smile.quadraticBezierTo(w * 0.50, h * 0.402, w * 0.515, h * 0.388);
    canvas.drawPath(smile, cyanGlow..strokeWidth = 2.8);

    // 8. Body (White robot torso)
    final Paint bodyPaint = Paint()..color = const Color(0xFFFDFCFF);
    final Path bodyPath = Path();
    bodyPath.moveTo(w * 0.42, h * 0.45);
    bodyPath.lineTo(w * 0.38, h * 0.58);
    bodyPath.quadraticBezierTo(w * 0.50, h * 0.60, w * 0.62, h * 0.58);
    bodyPath.lineTo(w * 0.58, h * 0.45);
    bodyPath.close();
    canvas.drawPath(bodyPath, bodyPaint);

    // 9. Book held by robot (Purple Book with gold star)
    final Paint bookCover = Paint()..color = const Color(0xFF5B21B6);
    final RRect bookRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, h * 0.525), width: w * 0.28, height: h * 0.13),
      const Radius.circular(8),
    );
    canvas.drawRRect(bookRect, bookCover);

    // Book spine / pages detail
    final Paint bookSpine = Paint()..color = const Color(0xFF4C1D95);
    canvas.drawRect(Rect.fromLTWH(center.dx - 1.5, h * 0.46, 3, h * 0.13), bookSpine);

    // Small gold star on book cover
    _drawStar(canvas, Offset(w * 0.575, h * 0.525), 6.5, const Color(0xFFFBBF24));

    // 10. Robot hands holding book
    final Paint handPaint = Paint()..color = Colors.white;
    final Paint handBorder = Paint()
      ..color = const Color(0xFFE5DEFF)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final RRect leftHand = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.395, h * 0.525), width: 14, height: 16),
      const Radius.circular(7),
    );
    canvas.drawRRect(leftHand, handPaint);
    canvas.drawRRect(leftHand, handBorder);

    final RRect rightHand = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(w * 0.445, h * 0.535), width: 13, height: 15),
      const Radius.circular(6),
    );
    canvas.drawRRect(rightHand, handPaint);
    canvas.drawRRect(rightHand, handBorder);
  }

  void _drawSparkle(Canvas canvas, Offset center, double size, Color color) {
    final Paint paint = Paint()..color = color;
    final Path path = Path();
    path.moveTo(center.dx, center.dy - size);
    path.quadraticBezierTo(center.dx, center.dy, center.dx + size, center.dy);
    path.quadraticBezierTo(center.dx, center.dy, center.dx, center.dy + size);
    path.quadraticBezierTo(center.dx, center.dy, center.dx - size, center.dy);
    path.quadraticBezierTo(center.dx, center.dy, center.dx, center.dy - size);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Color color) {
    final Paint paint = Paint()..color = color;
    final Path path = Path();
    for (int i = 0; i < 5; i++) {
      // simple 5 pt star
      final double rOuter = radius;
      final double rInner = radius * 0.45;
      final double ox = center.dx + rOuter * (i == 0 ? 0 : (i == 1 ? 0.95 : i == 2 ? 0.59 : i == 3 ? -0.59 : -0.95));
      final double oy = center.dy - rOuter * (i == 0 ? 1 : (i == 1 ? 0.31 : i == 2 ? -0.81 : i == 3 ? -0.81 : 0.31));
      final double ix = center.dx + rInner * (i == 0 ? 0.59 : (i == 1 ? 0.95 : i == 2 ? 0 : i == 3 ? -0.95 : -0.59));
      final double iy = center.dy - rInner * (i == 0 ? 0.81 : (i == 1 ? -0.31 : i == 2 ? -1 : i == 3 ? -0.31 : 0.81));
      if (i == 0) {
        path.moveTo(ox, oy);
      } else {
        path.lineTo(ox, oy);
      }
      path.lineTo(ix, iy);
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MiniRobotAvatarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset center = Offset(w * 0.5, h * 0.52);

    // Antenna
    final Paint antennaPaint = Paint()
      ..color = const Color(0xFF7C3AED)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(center.dx, h * 0.22), Offset(center.dx, h * 0.16), antennaPaint);
    canvas.drawCircle(Offset(center.dx, h * 0.15), 3, antennaPaint..style = PaintingStyle.fill);

    // Headphones
    final Paint earPaint = Paint()..color = const Color(0xFF8B5CF6);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.10, h * 0.32, 5, 14), const Radius.circular(3)),
      earPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.90 - 5, h * 0.32, 5, 14), const Radius.circular(3)),
      earPaint,
    );

    // Outer head
    final Paint headPaint = Paint()..color = Colors.white;
    final RRect headRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, h * 0.44), width: w * 0.72, height: h * 0.52),
      const Radius.circular(16),
    );
    canvas.drawRRect(headRRect, headPaint);

    // Visor
    final Paint visorPaint = Paint()..color = const Color(0xFF1E1B4B);
    final RRect visorRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx, h * 0.44), width: w * 0.54, height: h * 0.34),
      const Radius.circular(10),
    );
    canvas.drawRRect(visorRRect, visorPaint);

    // Eyes
    final Paint eyePaint = Paint()
      ..color = const Color(0xFF38BDF8)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final Path leftEye = Path();
    leftEye.moveTo(w * 0.36, h * 0.45);
    leftEye.quadraticBezierTo(w * 0.40, h * 0.40, w * 0.44, h * 0.45);
    canvas.drawPath(leftEye, eyePaint);

    final Path rightEye = Path();
    rightEye.moveTo(w * 0.56, h * 0.45);
    rightEye.quadraticBezierTo(w * 0.60, h * 0.40, w * 0.64, h * 0.45);
    canvas.drawPath(rightEye, eyePaint);

    // Smile
    final Path smile = Path();
    smile.moveTo(w * 0.46, h * 0.50);
    smile.quadraticBezierTo(w * 0.50, h * 0.53, w * 0.54, h * 0.50);
    canvas.drawPath(smile, eyePaint..strokeWidth = 1.5);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
