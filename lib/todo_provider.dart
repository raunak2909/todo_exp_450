import 'package:flutter/material.dart';
import 'package:todo_exp_450/db_helper.dart';

class TodoProvider extends ChangeNotifier {
  DBHelper dbHelper;

  TodoProvider({required this.dbHelper});

  List<Map<String, dynamic>> _mTodo = [];

  List<Map<String, dynamic>> get getTodoValue => _mTodo;

  ///events
  void addTodo({required String title, required String desc}) async {
    bool isAdded = await dbHelper.addTodo(
        title: title,
        desc: desc
    );

    if(isAdded){
      _mTodo = await dbHelper.fetchAllTodos();
      notifyListeners();
    }
  }

  void getInitialTodos({int filter = 2}) async{
    _mTodo = await dbHelper.fetchAllTodos(filter: filter);
    notifyListeners();
  }

  void updateIsCompleted({required int id, required bool value}) async{
    bool isUpdated = await dbHelper.updateIsCompleted(id: id, value: value);

    if(isUpdated){
      _mTodo = await dbHelper.fetchAllTodos();
      notifyListeners();
    }
  }
}
