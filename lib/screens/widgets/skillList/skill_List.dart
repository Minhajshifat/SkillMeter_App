
import 'package:flutter/material.dart';
import 'package:skillmeter/models/skill.dart';
import 'package:skillmeter/screens/widgets/skillList/skill_Item.dart';
import 'package:skillmeter/screens/widgets/updateSkill.dart';

class SkillList extends StatelessWidget {
  const SkillList({
    super.key,
    required this.skillList,
    required this.updateSkill,
    required this.removeSkill,
  });

  final List<Skill> skillList;
  final void Function(Skill skill) updateSkill;
  final void Function(Skill skill) removeSkill;

  @override
  Widget build(BuildContext context) {
    if (skillList.isEmpty) {
      return const Center(child: Text("No skills added yet"));
    }

    return ListView.builder(
      itemCount: skillList.length,
      itemBuilder: (context, index) {
        final skill = skillList[index];

        return Dismissible(
          key: ValueKey(skill.id),
          direction: DismissDirection.endToStart,

          confirmDismiss: (direction) async {
            return await showDialog<bool>(
              context: context,
              builder: (dialogContext) {
                return AlertDialog(
                  title: const Text("Delete Skill"),
                  content: const Text("Are you sure you want to delete this skill?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, false);
                      },
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(dialogContext, true);
                      },
                      child: const Text("Delete"),
                    ),
                  ],
                );
              },
            );
          },

          onDismissed: (direction) {
            removeSkill(skillList[index]);
          },

          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 10),
            color: Colors.red,
            child: const Icon(Icons.delete, color: Colors.white),
          ),

          child: SkillItem(
            item: skill,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Updateskill(
                    item: skill,
                    updateSkill: updateSkill,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
