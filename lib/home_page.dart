import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_exp_450/add_todo_page.dart';
import 'package:todo_exp_450/db_helper.dart';
import 'package:todo_exp_450/todo_provider.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> mTodos = [];
  DBHelper? dbHelper;

  @override
  void initState() {
    super.initState();
    dbHelper = DBHelper.getInstance();
    context.read<TodoProvider>().getInitialTodos();
    //getAllTodo();
  }

  /*getAllTodo() async {
    mTodos = await dbHelper!.fetchAllTodos();
    setState(() {});
  }*/

  @override
  Widget build(BuildContext context) {
    mTodos = context.watch<TodoProvider>().getTodoValue;

    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: mTodos.isNotEmpty
          ? ListView.builder(
              itemCount: mTodos.length,
              itemBuilder: (_, index) {
                return ListTile(
                  title: Text(
                    mTodos[index][DBHelper.columnTodoTitle],
                    style: TextStyle(
                      decoration:
                          mTodos[index][DBHelper.columnTodoIsCompleted] == 1
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  subtitle: Text(mTodos[index][DBHelper.columnTodoDesc],
                    style: TextStyle(
                    decoration:
                    mTodos[index][DBHelper.columnTodoIsCompleted] == 1
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),),
                  leading: Checkbox(
                    value: mTodos[index][DBHelper.columnTodoIsCompleted] == 1,
                    onChanged: (value) {
                      context.read<TodoProvider>().updateIsCompleted(
                        id: mTodos[index][DBHelper.columnTodoId],
                        value: value ?? false,
                      );
                    },
                  ),
                );
              },
            )
          : Center(child: Text('No Todos yet!!')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTodoPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
