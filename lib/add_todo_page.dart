import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_exp_450/db_helper.dart';
import 'package:todo_exp_450/todo_provider.dart';

class AddTodoPage extends StatelessWidget {
  var titleController = TextEditingController();
  var descController = TextEditingController();
  DBHelper? dbHelper;

  @override
  Widget build(BuildContext context) {
    dbHelper = DBHelper.getInstance();
    return Scaffold(
      appBar: AppBar(title: Text('Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title",
                hintText: "Enter your title here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: descController,
              decoration: InputDecoration(
                labelText: "Description",
                hintText: "Enter your description here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                ),
              ),
            ),
            SizedBox(height: 11),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () {
                    /*dbHelper!.addTodo(
                      title: titleController.text,
                      desc: descController.text,
                    );*/
                    context.read<TodoProvider>().addTodo(
                      title: titleController.text,
                      desc: descController.text,
                    );
                    Navigator.pop(context);
                  },
                  child: Text('Save'),
                ),
                SizedBox(width: 11),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
