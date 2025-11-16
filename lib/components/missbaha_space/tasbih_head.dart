import 'package:flutter/material.dart';
import 'package:tasbih_etekaf/ui/my_colors.dart';

class TasbihHead extends StatelessWidget {
  const TasbihHead({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(80, 110), // العرض × الارتفاع
      painter: _TasbihHeadPainter(
        fillColor: AppColors.cardColor(context).withValues(alpha: 0.5),
        strokeColor: AppColors.accentColor(context).withValues(alpha: 0.5),
        strokeWidth: 2,
      ),
    );
  }
}

class _TasbihHeadPainter extends CustomPainter {
  final Color fillColor;
  final Color strokeColor;
  final double strokeWidth;

  _TasbihHeadPainter({
    required this.fillColor,
    required this.strokeColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint fillPaint = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;

    final Paint strokePaint = Paint()
      ..color = strokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final Path path = Path();

    path.moveTo(size.width / 2, 0);

    path.cubicTo(
      size.width * 0.7,
      size.height * 0.3,
      size.width * 0.9,
      size.height * 0.7,
      size.width / 2,
      size.height,
    );

    path.cubicTo(
      size.width * 0.1,
      size.height * 0.7,
      size.width * 0.3,
      size.height * 0.3,
      size.width / 2,
      0,
    );

    path.close();

    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
