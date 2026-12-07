import 'package:flutter/material.dart';

/// Reconfigurable asset paths for Project Information Screen
/// Replace these paths when actual assets are provided.
class ProjectInfoAssets {
  ProjectInfoAssets._();

  /// College Logo path
  static const String collegeLogo = 'Assets/Images/college_logo.png';

  /// Project Illustration / Logo path
  /// When you provide the project illustration image, place it in Assets/Images/ and update this path if needed.
  static const String? projectIllustration = null; // e.g. 'Assets/Images/project_illustration.png'
}

/// Circular College Logo Placeholder matching reference design:
/// Minty circular badge with layered rings and subtle inner crest icon
class CollegeLogoPlaceholder extends StatelessWidget {
  final double size;

  const CollegeLogoPlaceholder({super.key, this.size = 46});

  @override
  Widget build(BuildContext context) {
    if (ProjectInfoAssets.collegeLogo != null) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          ProjectInfoAssets.collegeLogo!,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _buildPlaceholder(),
        ),
      );
    }

    return _buildPlaceholder();
  }

  Widget _buildPlaceholder() {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4), // Soft mint pastel
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF86EFAC), // Mint green ring
          width: 2.0,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F16A34A),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.72,
          height: size * 0.72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF16A34A).withValues(alpha: 0.6),
              width: 1.5,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.camera_outlined,
              size: 18,
              color: Color(0xFF15803D), // Forest green crest icon
            ),
          ),
        ),
      ),
    );
  }
}

/// Graduation Cap and Blue Books Illustration matching reference screenshot:
/// - Dark navy graduation mortarboard cap with golden tassel
/// - Stack of curved blue books beneath it
/// - Soft purple sparkle stars around it
class GraduationIllustrationWidget extends StatelessWidget {
  final double width;
  final double height;

  const GraduationIllustrationWidget({
    super.key,
    this.width = 110,
    this.height = 100,
  });

  @override
  Widget build(BuildContext context) {
    if (ProjectInfoAssets.projectIllustration != null) {
      return Image.asset(
        ProjectInfoAssets.projectIllustration!,
        width: width,
        height: height,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _buildCustomPainter(),
      );
    }
    return _buildCustomPainter();
  }

  Widget _buildCustomPainter() {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: _GraduationCapPainter(),
      ),
    );
  }
}

class _GraduationCapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // 1. Sparkles (4-pointed stars)
    _drawSparkle(canvas, Offset(w * 0.12, h * 0.38), 6, const Color(0xFFBCA6FF));
    _drawSparkle(canvas, Offset(w * 0.94, h * 0.28), 7, const Color(0xFF93C5FD));

    // 2. Books Stack beneath cap (Curved Blue Ribbon / Books)
    final Paint bookPaint1 = Paint()..color = const Color(0xFF1D4ED8);
    final Paint bookPaint2 = Paint()..color = const Color(0xFF2563EB);
    final Paint bookShadow = Paint()..color = const Color(0xFF1E3A8A);

    // Bottom book
    final Path path1 = Path();
    path1.moveTo(w * 0.16, h * 0.88);
    path1.quadraticBezierTo(w * 0.52, h * 0.76, w * 0.88, h * 0.88);
    path1.lineTo(w * 0.88, h * 0.96);
    path1.quadraticBezierTo(w * 0.52, h * 0.84, w * 0.16, h * 0.96);
    path1.close();
    canvas.drawPath(path1, bookShadow);

    // Middle book
    final Path path2 = Path();
    path2.moveTo(w * 0.14, h * 0.77);
    path2.quadraticBezierTo(w * 0.52, h * 0.65, w * 0.90, h * 0.77);
    path2.lineTo(w * 0.90, h * 0.86);
    path2.quadraticBezierTo(w * 0.52, h * 0.74, w * 0.14, h * 0.86);
    path2.close();
    canvas.drawPath(path2, bookPaint1);

    // Top book
    final Path path3 = Path();
    path3.moveTo(w * 0.18, h * 0.66);
    path3.quadraticBezierTo(w * 0.52, h * 0.54, w * 0.86, h * 0.66);
    path3.lineTo(w * 0.86, h * 0.75);
    path3.quadraticBezierTo(w * 0.52, h * 0.63, w * 0.18, h * 0.75);
    path3.close();
    canvas.drawPath(path3, bookPaint2);

    // White book edges highlight
    final Paint pageEdge = Paint()
      ..color = const Color(0xFFBFDBFE)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset(w * 0.15, h * 0.85), Offset(w * 0.89, h * 0.85), pageEdge);
    canvas.drawLine(Offset(w * 0.19, h * 0.74), Offset(w * 0.85, h * 0.74), pageEdge);

    // 3. Mortarboard Skullcap / Base
    final Paint skullcapPaint = Paint()..color = const Color(0xFF0F172A);
    final Path skullcap = Path();
    skullcap.moveTo(w * 0.36, h * 0.44);
    skullcap.quadraticBezierTo(w * 0.52, h * 0.62, w * 0.68, h * 0.44);
    skullcap.lineTo(w * 0.68, h * 0.40);
    skullcap.quadraticBezierTo(w * 0.52, h * 0.56, w * 0.36, h * 0.40);
    skullcap.close();
    canvas.drawPath(skullcap, skullcapPaint);

    // 4. Mortarboard Diamond Top
    final Paint capDiamondPaint = Paint()..color = const Color(0xFF1E293B);
    final Path diamond = Path();
    diamond.moveTo(w * 0.52, h * 0.22); // Top apex
    diamond.lineTo(w * 0.88, h * 0.36); // Right apex
    diamond.lineTo(w * 0.52, h * 0.50); // Bottom apex
    diamond.lineTo(w * 0.16, h * 0.36); // Left apex
    diamond.close();

    // Subtle 3D top facet highlight
    final Paint capHighlight = Paint()..color = const Color(0xFF334155);
    final Path topFacet = Path();
    topFacet.moveTo(w * 0.52, h * 0.22);
    topFacet.lineTo(w * 0.88, h * 0.36);
    topFacet.lineTo(w * 0.52, h * 0.47);
    topFacet.close();

    canvas.drawPath(diamond, capDiamondPaint);
    canvas.drawPath(topFacet, capHighlight);

    // Center button on top of cap
    final Paint buttonPaint = Paint()..color = const Color(0xFF0F172A);
    canvas.drawCircle(Offset(w * 0.52, h * 0.36), 3.5, buttonPaint);

    // 5. Golden Tassel
    final Paint tasselPaint = Paint()
      ..color = const Color(0xFFF59E0B)
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Path tasselPath = Path();
    tasselPath.moveTo(w * 0.52, h * 0.36);
    tasselPath.quadraticBezierTo(w * 0.72, h * 0.38, w * 0.76, h * 0.52);
    tasselPath.lineTo(w * 0.78, h * 0.70);
    canvas.drawPath(tasselPath, tasselPaint);

    // Tassel fringe hanging down
    final Paint fringePaint = Paint()
      ..color = const Color(0xFFD97706)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.75, h * 0.64, 6, 12),
        const Radius.circular(3),
      ),
      fringePaint,
    );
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

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

