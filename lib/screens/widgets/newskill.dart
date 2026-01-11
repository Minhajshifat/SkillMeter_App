import 'package:flutter/material.dart';
import 'package:skillmeter/models/skill.dart';

class Newskill extends StatefulWidget {
  const Newskill({super.key, required this.addnewskill});
  final Function addnewskill;
  @override
  State<Newskill> createState() => _NewskillState();
}

class _NewskillState extends State<Newskill> {
  int goal = 10;
  int progres = 1;

  Category _selected_Category = Category.personal;
  final namecontroler = TextEditingController();
  @override
  void dispose() {
    namecontroler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          TextField(
            controller: namecontroler,
            decoration: InputDecoration(label: Text("Name of skill:")),
          ),
          // SizedBox(height: 20,),
          Row(
            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Slider(
                      
                      value: goal.toDouble(),
                      onChanged: (value) {
                        setState(() {
                          goal = value.toInt();
                        });
                      },
                      min: 0,
                      max: 100,
                    ),
                    Text("Your goal is $goal"),
                  ],
                ),
              ),

              Column(
                children: [
                  Slider(
                    value: progres.toDouble(),
                    onChanged: (value) {
                      setState(() {
                        progres = value.toInt();
                      });
                    },
                    min: 0,
                    max: 100,
                  ),
                  Text("Your progres is $progres"),
                ],
              ),
            ],
          ),

          //  SizedBox(height: 20,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Select Category: "),
              //SizedBox(height: 8,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: DropdownButton(
                  value: _selected_Category,
                  items: Category.values
                      .map(
                        (category) => DropdownMenuItem(
                          value: category,
                          child: Text(category.name.toUpperCase()),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    setState(() {
                      _selected_Category = value;
                    });
                  },
                ),
              ),
              //Spacer(),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (namecontroler.text.trim() != "" && goal >= progres) {
                    Skill newskill = Skill(
                     name:  namecontroler.text,
                     category:  _selected_Category,
                     goal:  goal,
                     progress:  progres,
                     createdAt:  DateTime.now(),
                    );
                    widget.addnewskill(newskill);
                  } else {
                    showDialog(context:context, builder:(contxt){
                        return AlertDialog(
                          title: Text("Invalid Data"),
                          content: Text("Name should not be empty and Goal should be bigger than progress"),
                          actions: [
                           
                            ElevatedButton(onPressed: (){
                              Navigator.pop(contxt);
                            }, child:Text("Okay"))
                          ],
                        );
                        
                    });
                  }
                },
                child: Text("Save Skill"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
