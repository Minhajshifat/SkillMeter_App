import 'package:flutter/material.dart';
import 'package:skillmeter/models/skill.dart';
import 'package:intl/intl.dart';

class Updateskill extends StatefulWidget {
  const Updateskill({
    super.key, 
    required this.item,
    required this.updateSkill,
  
  
  });
  final Skill item;
  final  Function updateSkill;
  //final date=DateFormat.yMMMEd().format(item.createdAt);
  @override
  State<Updateskill> createState() => _UpdateskillState();
}

class _UpdateskillState extends State<Updateskill> {
  late int goal = widget.item.goal;
  late int progress = widget.item.progress;
  late DateTime unformatdate = widget.item.createdAt;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Goal and Progress")),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          children: [
            Text("Skill name : ${widget.item.name}"),
            SizedBox(height: 20),
            Text("Category : ${widget.item.category.name}"),
            SizedBox(height: 20),

            Slider(
              value: goal.toDouble(),
              min: 1,
              max: 100,

              onChanged: (new_Value) {
                setState(() {
                  goal = new_Value.toInt();
                });
              },
            ),
            Text("Your goal is $goal"),
            SizedBox(height: 20),

            Slider(
              value: progress.toDouble(),
              min: 1,
              max: 100,

              onChanged: (new_Value) {
                setState(() {
                  progress = new_Value.toInt();
                });
              },
            ),
            Text("Your Progress is $progress"),
            SizedBox(height: 20),
            Text("Your Current label is : ${widget.item.level}"),
            SizedBox(height: 30),
            Text("Created At : ${DateFormat.yMMMEd().format(unformatdate)}"),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                if (goal >=progress) {
                  final newskill=Skill(id:widget.item.id,name:widget.item.name, category:widget.item.category, goal: goal, progress:progress,createdAt:widget.item.createdAt);
                  widget.updateSkill(newskill);
                 
                  Navigator.pop(context);
                } else {
                  showDialog(
                    context: context,
                    builder: (contxt) {
                      return AlertDialog(
                        title: Text("Invalid Data"),
                        content: Text(
                          "Goal should be bigger than progress",
                        ),
                        actions: [
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(contxt);
                            },
                            child: Text("Okay"),
                          ),
                        ],
                      );
                    },
                  );
                }
              },
              child: Text("Save Changes"),
            ),
          ],
        ),
      ),
    );
  }
}
