import 'package:flutter/material.dart';
import 'room.dart';

class Building {
  final String name, about;
  final Rect base; // position on the campus, from -200 to 200
  final double height;
  final Color color;
  final List<List<Room>> floors; // floor 0 is the ground floor
  const Building(this.name, this.about, this.base, this.height, this.color, this.floors);
}
