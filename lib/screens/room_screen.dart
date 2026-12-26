import 'package:flutter/material.dart';
import '../models/room.dart';

class RoomScreen extends StatelessWidget {
  final Room room;
  final Color color;
  const RoomScreen(this.room, this.color, {super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(room.name)),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          // Replace this box with a real photo or 360° view later
          Container(
            height: 240,
            color: color.withAlpha(50),
            child: Icon(room.icon, size: 96, color: color),
          ),
          const SizedBox(height: 16),
          Text(room.info, style: const TextStyle(fontSize: 18)),
        ]),
      );
}
