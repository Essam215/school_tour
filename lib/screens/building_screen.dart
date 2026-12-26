import 'package:flutter/material.dart';
import '../models/building.dart';
import '../theme/colors.dart';
import 'room_screen.dart';

class BuildingScreen extends StatefulWidget {
  final Building building;
  const BuildingScreen(this.building, {super.key});

  @override
  State<BuildingScreen> createState() => _BuildingScreenState();
}

class _BuildingScreenState extends State<BuildingScreen> {
  int floor = 0;

  String floorName(int i) => i == 0 ? 'Ground floor' : 'Floor $i';

  @override
  Widget build(BuildContext context) {
    final b = widget.building;
    return Scaffold(
      appBar: AppBar(title: Text(b.name), backgroundColor: b.color, foregroundColor: Colors.white),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(b.about, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 16),
        // Tappable floors, top floor first
        for (var i = b.floors.length - 1; i >= 0; i--)
          GestureDetector(
            onTap: () => setState(() => floor = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 48,
              margin: EdgeInsets.symmetric(vertical: 3, horizontal: floor == i ? 12 : 40),
              alignment: Alignment.center,
              color: floor == i ? b.color : b.color.withAlpha(60),
              child: Text(floorName(i),
                  style: TextStyle(
                      color: floor == i ? Colors.white : navy, fontWeight: FontWeight.bold)),
            ),
          ),
        const SizedBox(height: 24),
        Text('Rooms on the ${floorName(floor).toLowerCase()}',
            style: Theme.of(context).textTheme.titleLarge),
        for (final room in b.floors[floor])
          Card(
            child: ListTile(
              leading: Icon(room.icon, color: b.color),
              title: Text(room.name),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => RoomScreen(room, b.color))),
            ),
          ),
      ]),
    );
  }
}
