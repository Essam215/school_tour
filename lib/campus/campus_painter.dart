import 'package:flutter/material.dart';
import '../theme/colors.dart';
import 'scene.dart';

class CampusPainter extends CustomPainter {
  final double angle, scale;
  CampusPainter(this.angle, this.scale);

  @override
  void paint(Canvas canvas, Size size) {
    final ground = [
      const Offset(-180, -170), const Offset(170, -170),
      const Offset(170, 170), const Offset(-180, 170),
    ];
    canvas.drawPath(
      polygon([for (final p in ground) project(p, 0, angle, scale, size)]),
      Paint()..color = grass,
    );

    final scene = buildScene(angle, scale, size);
    for (final block in scene) {
      for (final face in block.faces) {
        canvas.drawPath(face.path, Paint()..color = face.color);
      }
    }
    // Labels go last so buildings never hide them
    for (final block in scene) {
      final text = TextPainter(
        text: TextSpan(
          text: ' ${block.building.name} ',
          style: const TextStyle(
              color: navy, backgroundColor: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      text.paint(canvas, block.label - Offset(text.width / 2, text.height / 2));
    }
  }

  @override
  bool shouldRepaint(CampusPainter old) => old.angle != angle || old.scale != scale;
}
