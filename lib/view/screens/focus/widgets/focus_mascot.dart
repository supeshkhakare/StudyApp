import 'package:flutter/material.dart';

/// Custom Painter for the cute Focus Mascot matching the reference screenshot:
/// - Soft circular pill container with light cyan/purple ring
/// - Cute white blob character with little green sprout / leaf on top
/// - Happy round eyes with cute pupils and subtle blush
class FocusMascot extends StatelessWidget {
  final double size;

  const FocusMascot({
    super.key,
    this.size = 62,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFFD8F3DC), // Minty pastel border
          width: 2.5,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x127C3AED),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: Size(size * 0.72, size * 0.72),
          painter: _FocusMascotPainter(),
        ),
      ),
    );
  }
}

class _FocusMascotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final Offset center = Offset(w * 0.5, h * 0.56);

    // 1. Sprout / Green Leaf on top
    final Paint sproutPaint = Paint()
      ..color = const Color(0xFF22C55E)
      ..style = PaintingStyle.fill;

    // Small stem
    final Paint stemPaint = Paint()
      ..color = const Color(0xFF16A34A)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(center.dx, h * 0.22), Offset(center.dx, h * 0.12), stemPaint);

    // Left leaf
    final Path leftLeaf = Path();
    leftLeaf.moveTo(center.dx, h * 0.14);
    leftLeaf.quadraticBezierTo(center.dx - 8, h * 0.08, center.dx - 10, h * 0.14);
    leftLeaf.quadraticBezierTo(center.dx - 6, h * 0.19, center.dx, h * 0.16);
    leftLeaf.close();
    canvas.drawPath(leftLeaf, sproutPaint);

    // Right leaf
    final Path rightLeaf = Path();
    rightLeaf.moveTo(center.dx, h * 0.14);
    rightLeaf.quadraticBezierTo(center.dx + 8, h * 0.08, center.dx + 10, h * 0.14);
    rightLeaf.quadraticBezierTo(center.dx + 6, h * 0.19, center.dx, h * 0.16);
    rightLeaf.close();
    canvas.drawPath(rightLeaf, sproutPaint);

    // 2. Head / Blob Body
    final Paint bodyPaint = Paint()
      ..color = const Color(0xFFFAF5FF)
      ..style = PaintingStyle.fill;

    final Paint bodyBorder = Paint()
      ..color = const Color(0xFF6366F1)
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    final RRect bodyRRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w * 0.82, height: h * 0.68),
      const Radius.circular(22),
    );
    canvas.drawRRect(bodyRRect, bodyPaint);
    canvas.drawRRect(bodyRRect, bodyBorder);

    // 3. Cute Blush (Pink soft circles)
    final Paint blushPaint = Paint()..color = const Color(0xFFFFB5C5);
    canvas.drawCircle(Offset(center.dx - 14, center.dy + 4), 3.2, blushPaint);
    canvas.drawCircle(Offset(center.dx + 14, center.dy + 4), 3.2, blushPaint);

    // 4. Large Cute Kawaii Eyes
    final Paint eyePaint = Paint()..color = const Color(0xFF1E1B4B);
    final Offset leftEye = Offset(center.dx - 8.5, center.dy - 1);
    final Offset rightEye = Offset(center.dx + 8.5, center.dy - 1);

    canvas.drawCircle(leftEye, 3.8, eyePaint);
    canvas.drawCircle(rightEye, 3.8, eyePaint);

    // Eye catchlights (white reflections)
    final Paint lightPaint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(leftEye.dx - 1, leftEye.dy - 1), 1.3, lightPaint);
    canvas.drawCircle(Offset(rightEye.dx - 1, rightEye.dy - 1), 1.3, lightPaint);

    // 5. Smile (Cute mini curve)
    final Paint mouthPaint = Paint()
      ..color = const Color(0xFF1E1B4B)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final Path mouthPath = Path();
    mouthPath.moveTo(center.dx - 2.5, center.dy + 4.5);
    mouthPath.quadraticBezierTo(center.dx, center.dy + 7, center.dx + 2.5, center.dy + 4.5);
    canvas.drawPath(mouthPath, mouthPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
