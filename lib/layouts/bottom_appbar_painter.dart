import 'package:flutter/material.dart';
import 'package:mima_flutter/constants/colors.dart';

class BottomAppBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = AppColor.black
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;

    Path path = Path();
    CircularNotchedRectangle notchedShape = const CircularNotchedRectangle();

    Rect notchBounds = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: 72,
      height: 72,
    );

    path.addPath(
      notchedShape.getOuterPath(
        Rect.fromLTWH(
          0,
          0,
          size.width,
          size.height,
        ),
        notchBounds,
      ),
      Offset.zero,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
