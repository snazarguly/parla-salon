import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class TimeGridPainter extends CustomPainter {
  final bool isToday;
  final double currentTimeY;
  final double pulseValue;
  final bool isFirstColumn;

  TimeGridPainter({
    required this.isToday,
    required this.currentTimeY,
    required this.pulseValue,
    required this.isFirstColumn,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double hourHeight = 64.0;
    const int totalHours = 12; // 08:00 to 20:00 is 12 hours (768px height)

    final double workingStart = 1 * hourHeight; // 09:00 is 1 hour from 08:00 (64px)
    final double workingEnd = 11 * hourHeight; // 19:00 is 11 hours from 08:00 (704px)

    // 1. Draw Working Zone positive background (white)
    final positiveBgPaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(0, workingStart, size.width, workingEnd - workingStart),
      positiveBgPaint,
    );

    // 2. Draw Negative Zone (08:00 - 09:00)
    _drawHatchedRect(canvas, Rect.fromLTWH(0, 0, size.width, workingStart));

    // 3. Draw Negative Zone (19:00 - 20:00)
    _drawHatchedRect(canvas, Rect.fromLTWH(0, workingEnd, size.width, size.height - workingEnd));

    // Paint for solid lines
    final linePaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke;

    // 4. Draw Hour lines (horizontal dividers at each hour boundary)
    for (int i = 0; i <= totalHours; i++) {
      final double y = i * hourHeight;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // 5. Vertical divider between hour labels and grid: 1px line at x = 0
    final verticalDividerPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(0, 0), Offset(0, size.height), verticalDividerPaint);

    // 6. Current Time Indicator Line (only if within 09:00 - 19:00 range)
    if (isToday && currentTimeY >= workingStart && currentTimeY <= workingEnd) {
      final indicatorPaint = Paint()
        ..color = AppColors.primary.withOpacity(0.6)
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke;

      canvas.drawLine(
        Offset(0, currentTimeY),
        Offset(size.width, currentTimeY),
        indicatorPaint,
      );

      // Draw Left 8px circle dot (color: primary)
      if (isFirstColumn) {
        final dotPaint = Paint()
          ..color = AppColors.primary
          ..style = PaintingStyle.fill;

        final glowPaint = Paint()
          ..color = AppColors.primary.withOpacity(0.3 * (1.0 - pulseValue))
          ..style = PaintingStyle.fill;

        // Pulsating outer circle
        canvas.drawCircle(
          Offset(0, currentTimeY),
          4.0 + (pulseValue * 5.0),
          glowPaint,
        );

        // Solid 8px diameter circle dot (radius 4)
        canvas.drawCircle(
          Offset(0, currentTimeY),
          4.0,
          dotPaint,
        );
      }
    }
  }

  void _drawHatchedRect(Canvas canvas, Rect rect) {
    // Fill background solid grey (Color(0xFFF0F0F0))
    final bgPaint = Paint()
      ..color = AppColors.negativeZoneBg
      ..style = PaintingStyle.fill;
    canvas.drawRect(rect, bgPaint);

    // Draw diagonal hatch lines inside the clipped rect
    canvas.save();
    canvas.clipRect(rect);

    final hatchPaint = Paint()
      ..color = AppColors.negativeZoneHatch
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    const double spacing = 8.0;
    // Draw diagonal lines at 45 degrees
    for (double offset = -rect.height; offset < rect.width + rect.height; offset += spacing) {
      canvas.drawLine(
        Offset(offset, rect.top),
        Offset(offset + rect.height, rect.bottom),
        hatchPaint,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant TimeGridPainter oldDelegate) {
    return oldDelegate.isToday != isToday ||
        oldDelegate.currentTimeY != currentTimeY ||
        oldDelegate.pulseValue != pulseValue ||
        oldDelegate.isFirstColumn != isFirstColumn;
  }
}
