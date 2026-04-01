import 'package:flutter/material.dart';
import 'dart:math';

class Timer extends StatefulWidget {
  @override
  createState() {
    return TimerState();
  }
}

class TimerState extends State<Timer> {
  Widget build(context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Container(
        height: MediaQuery.heightOf(context),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFBC87FB), Color(0xFFAC76E1), Color(0xFF774FCF)],
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
          ),
        ),
        child: CustomPaint(
          size: MediaQuery.sizeOf(context),
          painter: BubblePainter(),
        ),
      ),
    );
  }
}

class BubblePainter extends CustomPainter {
  final Random random = Random();
  @override
  void paint(Canvas canvas, Size size) {
    final paintBack = Paint()
      ..strokeWidth = 1
      ..color = Color(0xFFD9C1E4).withOpacity(0.15)
      ..style = PaintingStyle.fill;
    paintBack.maskFilter = MaskFilter.blur(BlurStyle.inner, 20);
    for (int i = 0; i < 200; i++) {
      final radius = random.nextDouble() * 40 + 10;
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      canvas.drawCircle(Offset(x, y), radius, paintBack);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
