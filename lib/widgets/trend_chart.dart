import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/lab_result.dart';

class TrendChart extends StatelessWidget {
  const TrendChart({super.key, required this.results});

  final List<LabResult> results;

  @override
  Widget build(BuildContext context) {
    final points =
        results.where((result) => result.numericValue != null).toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    if (points.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 38),
        child: Center(
          child: Text(
            'No numeric results for this test yet.',
            style: TextStyle(color: Color(0xFF788780)),
          ),
        ),
      );
    }

    return SizedBox(
      height: 224,
      width: double.infinity,
      child: CustomPaint(
        painter: _TrendPainter(
          points: points,
          lineColor: Theme.of(context).colorScheme.primary,
          gridColor: const Color(0xFFE9EEEA),
          labelColor: const Color(0xFF788780),
        ),
      ),
    );
  }
}

class _TrendPainter extends CustomPainter {
  const _TrendPainter({
    required this.points,
    required this.lineColor,
    required this.gridColor,
    required this.labelColor,
  });

  final List<LabResult> points;
  final Color lineColor;
  final Color gridColor;
  final Color labelColor;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 44.0;
    const right = 12.0;
    const top = 14.0;
    const bottom = 32.0;
    final chartWidth = math.max(1.0, size.width - left - right);
    final chartHeight = math.max(1.0, size.height - top - bottom);
    final values = points.map((point) => point.numericValue!).toList();
    var minValue = values.reduce(math.min);
    var maxValue = values.reduce(math.max);
    var spread = maxValue - minValue;
    if (spread == 0) spread = math.max(minValue.abs() * 0.2, 1);
    minValue -= spread * 0.15;
    maxValue += spread * 0.15;

    double xFor(int index) => points.length == 1
        ? left + chartWidth / 2
        : left + index * chartWidth / (points.length - 1);
    double yFor(double value) =>
        top + (maxValue - value) * chartHeight / (maxValue - minValue);

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (var index = 0; index <= 3; index++) {
      final y = top + index * chartHeight / 3;
      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );
      final value = maxValue - index * (maxValue - minValue) / 3;
      _drawText(
        canvas,
        _shortNumber(value),
        Offset(0, y - 7),
        maxWidth: left - 8,
        align: TextAlign.right,
        color: labelColor,
      );
    }

    final line = Path();
    for (var index = 0; index < points.length; index++) {
      final position = Offset(xFor(index), yFor(values[index]));
      if (index == 0) {
        line.moveTo(position.dx, position.dy);
      } else {
        line.lineTo(position.dx, position.dy);
      }
    }

    final fill = Path.from(line)
      ..lineTo(xFor(points.length - 1), size.height - bottom)
      ..lineTo(xFor(0), size.height - bottom)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..color = lineColor.withValues(alpha: 0.10)
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    for (var index = 0; index < points.length; index++) {
      final center = Offset(xFor(index), yFor(values[index]));
      canvas.drawCircle(center, 4.5, Paint()..color = Colors.white);
      canvas.drawCircle(
        center,
        4.5,
        Paint()
          ..color = lineColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }

    _drawText(
      canvas,
      _shortDate(points.first.date),
      Offset(left, size.height - bottom + 9),
      maxWidth: chartWidth / 2,
      color: labelColor,
    );
    if (points.length > 1) {
      _drawText(
        canvas,
        _shortDate(points.last.date),
        Offset(size.width - right - chartWidth / 2, size.height - bottom + 9),
        maxWidth: chartWidth / 2,
        align: TextAlign.right,
        color: labelColor,
      );
    }
  }

  void _drawText(
    Canvas canvas,
    String text,
    Offset offset, {
    required double maxWidth,
    TextAlign align = TextAlign.left,
    required Color color,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(color: color, fontSize: 10),
      ),
      textDirection: TextDirection.ltr,
      textAlign: align,
      maxLines: 1,
    )..layout(maxWidth: maxWidth);
    painter.paint(canvas, offset);
  }

  String _shortDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.year}';
  }

  String _shortNumber(double value) {
    if (value.abs() >= 1000 || (value != 0 && value.abs() < 0.01)) {
      return value.toStringAsPrecision(2);
    }
    return value.toStringAsPrecision(3).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  @override
  bool shouldRepaint(covariant _TrendPainter oldDelegate) =>
      oldDelegate.points != points ||
      oldDelegate.lineColor != lineColor ||
      oldDelegate.gridColor != gridColor ||
      oldDelegate.labelColor != labelColor;
}
