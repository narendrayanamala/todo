import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  TextEditingController txtTitle = TextEditingController();
  List<String> tasks = [];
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
                tasks.add(txtTitle.text);
                txtTitle.text = "";
                setState(() {
                  
                });}
              }, icon: Icon(Icons.add)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) =>
                  ListTile(title: Text(tasks[index]),
                  trailing: IconButton(onPressed: (){
                    tasks.removeAt(index);
                    setState(() {
                      
                    });
                  }, icon: Icon(Icons.delete)),),
              itemCount: tasks.length,
            ),
          ),
        ],
      ),
    );
  }
}