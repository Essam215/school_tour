import 'dart:math';
import 'package:flutter/material.dart';
import '../data/school_data.dart';
import '../models/building.dart';

class Face {
  final Path path;
  final Color color;
  Face(this.path, this.color);
}

class Block {
  final Building building;
  final List<Face> faces;
  final Offset label;
  Block(this.building, this.faces, this.label);
}

/// Turns a ground point (x, y) at height z into a screen point.
Offset project(Offset p, double z, double angle, double scale, Size size) {
  final x = p.dx * cos(angle) - p.dy * sin(angle);
  final y = p.dx * sin(angle) + p.dy * cos(angle);
  return Offset(size.width / 2 + x * scale, size.height / 2 + (y * 0.55 - z) * scale);
}

Path polygon(List<Offset> points) => Path()..addPolygon(points, true);

/// Builds the blocks, ordered from back to front.
List<Block> buildScene(double angle, double scale, Size size) {
  double depth(Building b) => b.base.center.dx * sin(angle) + b.base.center.dy * cos(angle);
  final sorted = [...buildings]..sort((a, b) => depth(a).compareTo(depth(b)));

  return sorted.map((b) {
    final r = b.base;
    final corners = [r.topLeft, r.topRight, r.bottomRight, r.bottomLeft];
    Offset at(Offset p, double z) => project(p, z, angle, scale, size);
    final faces = <Face>[];
    for (var i = 0; i < 4; i++) {
      final a = corners[i], c = corners[(i + 1) % 4];
      final edge = c - a;
      final normal = Offset(edge.dy, -edge.dx) / edge.distance;
      // Only draw the walls that face the viewer
      if (normal.dx * sin(angle) + normal.dy * cos(angle) <= 0) continue;
      final light = (normal.dx * cos(angle) - normal.dy * sin(angle) + 1) / 2;
      faces.add(Face(
        polygon([at(a, 0), at(c, 0), at(c, b.height), at(a, b.height)]),
        Color.lerp(b.color, Colors.black, 0.15 + 0.25 * light)!,
      ));
    }
    faces.add(Face(polygon([for (final p in corners) at(p, b.height)]), b.color));
    return Block(b, faces, at(r.center, b.height));
  }).toList();
}
