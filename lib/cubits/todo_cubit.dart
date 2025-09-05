
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/todo_model.dart';

class TodoCubit extends Cubit<List<TodoModel>> {
  final List<TodoModel> _todoList = [];

  TodoCubit() : super([]) {
    loadTodos();
  }

  void loadTodos() {
    if (_todoList.isNotEmpty) {
      emit(_todoList);
    }
  }

  void addTodo(String title) {
    final newTask = TodoModel(taskName: title, isCompleted: false);
    _todoList.add(newTask);
    emit([..._todoList]);
  }

  void toggleComplete(int index) {
    final updatedList = List<TodoModel>.from(_todoList);
    updatedList[index] = updatedList[index].copyWith(
      isCompleted: !updatedList[index].isCompleted,
    );
    _todoList[index] = updatedList[index];
    emit([..._todoList]);
  }

  void deleteTodo(int index) {
    _todoList.removeAt(index);
    emit([..._todoList]);
  }
}