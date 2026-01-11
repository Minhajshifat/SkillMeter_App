import 'package:flutter/material.dart';

import 'package:skillmeter/models/skill.dart';
import 'package:skillmeter/screens/widgets/newskill.dart';
import 'package:skillmeter/screens/widgets/skillList/skill_List.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Skill> skillList = [
    Skill(
      name: "Flutter",category: Category.tech, goal: 99,progress:  30, createdAt: DateTime.now()
      ),
    Skill(name: "Improve English", category:Category.language, goal:70, progress:20, createdAt:DateTime.now()),
  ];
void addnewskill(Skill newskill)
{
  setState(() {
    skillList.add(newskill);
  });
  Navigator.pop(context);
}

void removeskill(Skill removskill){
  setState(() {
    skillList.remove(removskill);
  });

}


  void showAddSkillSheet() {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Newskill(addnewskill: addnewskill,),
      );
    },
  );
 
}
 void upDateProgress(Skill upskill)
  {
    final index=skillList.indexWhere((skill)=>skill.id==upskill.id);
    setState(() {
      skillList[index]=upskill;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SkillMeter")),
      body: Column(
        children: [Expanded(child: SkillList(skillList: skillList,updateSkill:upDateProgress,removeSkill:removeskill,),)],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:showAddSkillSheet,
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigoAccent,
        child: Icon(Icons.add),
      ),
    );
  }
}
