import 'package:flutter/material.dart';
import 'package:skillmeter/models/skill.dart';
class SkillItem extends StatelessWidget {
  const SkillItem({
    super.key,
    required this.item,
    required this.onTap,
    });

  final Skill item;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GestureDetector(
        onTap:onTap,
        child:Card(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 6),
              child: Text(item.name),
            ),
            Row(
              children: [
                Text("Goal is :${item.goal.toString()}%"),

                Spacer(),
                Text("Level Is: ${item.level}"),
                Spacer(),
                Text("Progress :${item.progress}%")
              ],
            )
          ],
        ),
      ), 
      )
      
      
      
    );
  }
}