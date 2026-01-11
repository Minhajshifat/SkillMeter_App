import 'package:uuid/uuid.dart';

 final uuid= Uuid();

enum Category { tech, personal, fitness, language }

class Skill {
   Skill({
    String?id,
    required this.name,
    required this.category,
    required this.goal,
    required this.progress,
    required this.createdAt,
  }):id=id??uuid.v4();

  final String id;
  final String name;
  final Category category;
  final int progress;
 final int goal;
 final DateTime createdAt;
   String get level {
    if (progress >= 0 && progress <= 30) {
      return "Beginner";
    } else if (progress >= 31 && progress <= 70) {
      return "Intermediate";
    } else {
      return "Advanced";
    }
  }
}
