import 'package:flutter/material.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo APP",style: TextStyle(color:Colors.white),),backgroundColor:Colors.deepPurple,
      ),
      body:Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(labelText: "Title",hintText: "Enter Title"),),
              ),
              IconButton(onPressed: () {},icon:Icon(Icons.add)),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context , index) => Text('hi $index'),
              itemCount:10
              )
              )

        ],
      ),
    );
  }
}