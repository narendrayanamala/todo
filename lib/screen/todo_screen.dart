import 'package:flutter/material.dart';
import 'package:todo/models/tasks.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  bool isDone = false;
  TextEditingController txtTitle = TextEditingController();
  List<Task> tasks = [];
  int selIndx = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TodoApp', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller:txtTitle,
                  decoration: InputDecoration(
                    hintText: "Enter title",
                    labelText: "Title",
                  ),
                ),
              ),
              IconButton(onPressed: () {
                if(txtTitle.text.isNotEmpty){
                print(txtTitle.text);
               
               if(selIndx==-1) {tasks.add(Task(txtTitle.text,false));}
               else{
                tasks[selIndx].title = txtTitle.text;
                selIndx = -1;
               }
                txtTitle.text = "";
                setState(() {
                  
                });}
              }, icon: Icon(Icons.add)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) =>
                  ListTile(
                    leading: 
                    Checkbox(
                      value: tasks[index].isCompleted, 
                      onChanged: (v){
                        tasks[index].isCompleted = v!;
                        setState(() {
                          
                        });
                      }),
                    title: Text(tasks[index].title),
                  trailing: SizedBox(
                    width: 100,
                    child: Row(
                      children: [
                        IconButton(onPressed: (){
                          txtTitle.text = tasks[index].title;
                          selIndx = index;
                          setState(() {
                            
                          });
                        }, icon: Icon(Icons.edit)),
                        IconButton(onPressed: (){
                          tasks.removeAt(index);
                          setState(() {
                            
                          });
                        }, icon: Icon(Icons.delete)),
                      ],
                    ),
                  ),),
              itemCount: tasks.length,
            ),
          ),
        ],
      ),
    );
  }
}

