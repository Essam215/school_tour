import 'package:flutter/material.dart';
import '../models/building.dart';
import '../models/room.dart';

const buildings = [
  Building('Classrooms', 'Where students have their daily lessons.',
      Rect.fromLTWH(-140, -130, 120, 80), 90, Color(0xFFE8A33D), [
    [Room('Grade 1', 'A bright room near the entrance.', Icons.edit),
     Room('Grade 2', 'Group tables and a reading corner.', Icons.groups)],
    [Room('Grade 3', 'Equipped with a smart board.', Icons.tv),
     Room('Grade 4', 'Overlooks the playground.', Icons.park)],
    [Room('Science lab', 'Safe, supervised experiments.', Icons.science),
     Room('Computer lab', 'One computer per student.', Icons.computer)],
  ]),
  Building('Administration', 'Registration and parent meetings.',
      Rect.fromLTWH(10, -140, 100, 70), 60, Color(0xFFC8574B), [
    [Room('Reception', 'Start here when you visit.', Icons.support_agent),
     Room('Nurse', 'First aid during school hours.', Icons.medical_services)],
    [Room('Principal', 'Meetings by appointment.', Icons.person)],
  ]),
  Building('Library', 'A quiet place to read and study.',
      Rect.fromLTWH(50, -30, 80, 80), 70, Color(0xFF6C63A8), [
    [Room('Reading hall', 'Books for every age.', Icons.menu_book)],
    [Room('Study room', 'Small group work.', Icons.lightbulb)],
  ]),
  Building('Sports hall', 'Indoor games and assemblies.',
      Rect.fromLTWH(-150, 30, 110, 90), 50, Color(0xFF3D86C6), [
    [Room('Gym', 'Basketball and volleyball court.', Icons.sports_basketball),
     Room('Changing rooms', 'Separate, with lockers.', Icons.checkroom)],
  ]),
  Building('Cafeteria', 'Meals and snack breaks.',
      Rect.fromLTWH(10, 80, 100, 60), 40, Color(0xFF3E9C8F), [
    [Room('Dining area', 'Fresh meals served daily.', Icons.restaurant)],
  ]),
];
