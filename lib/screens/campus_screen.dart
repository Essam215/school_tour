import 'package:flutter/material.dart';
import '../campus/campus_painter.dart';
import '../campus/scene.dart';
import '../data/school_data.dart';
import '../models/building.dart';
import '../theme/colors.dart';
import 'building_screen.dart';

class CampusScreen extends StatefulWidget {
  const CampusScreen({super.key});

  @override
  State<CampusScreen> createState() => _CampusScreenState();
}

class _CampusScreenState extends State<CampusScreen> {
  double angle = 0.6, zoom = 1, startZoom = 1;

  void open(Building b) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => BuildingScreen(b)));

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: sky,
        appBar: AppBar(title: const Text('Our campus'), backgroundColor: sky),
        body: SafeArea(
          child: Column(children: [
            const Text('Drag to turn, pinch to zoom, tap a building to enter'),
            Expanded(
              child: LayoutBuilder(builder: (context, box) {
                final size = box.biggest;
                final scale = size.shortestSide / 420 * zoom;
                return GestureDetector(
                  onScaleStart: (_) => startZoom = zoom,
                  onScaleUpdate: (d) => setState(() {
                    angle += d.focalPointDelta.dx * 0.01;
                    zoom = (startZoom * d.scale).clamp(0.7, 2.5);
                  }),
                  onTapUp: (d) {
                    // Check the front building first
                    for (final block in buildScene(angle, scale, size).reversed) {
                      if (block.faces.any((f) => f.path.contains(d.localPosition))) {
                        open(block.building);
                        return;
                      }
                    }
                  },
                  child: ClipRect(
                    child: CustomPaint(size: size, painter: CampusPainter(angle, scale)),
                  ),
                );
              }),
            ),
            // Shortcut buttons for parents who prefer a list
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(12),
              child: Row(children: [
                for (final b in buildings)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ActionChip(
                      avatar: CircleAvatar(backgroundColor: b.color),
                      label: Text(b.name),
                      onPressed: () => open(b),
                    ),
                  ),
              ]),
            ),
          ]),
        ),
      );
}
