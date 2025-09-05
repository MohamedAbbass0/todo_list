import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../components/dialog_box.dart';
import '../components/todo_tile.dart';
import '../cubits/todo_cubit.dart';
import '../models/todo_model.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final TextEditingController controller = TextEditingController();

  void createNewTask(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: controller,
          onSave: () => onSave(context),
          onCancel: () => onCancel(context),
        );
      },
    );
  }

  void onSave(BuildContext context) {
    if (controller.text.isNotEmpty) {
      context.read<TodoCubit>().addTodo(controller.text);
      controller.clear();
      Navigator.of(context).pop();
    }
  }

  void onCancel(BuildContext context) {
    controller.clear();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
          'Todo App',
          style: TextStyle(color: Colors.white),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        onPressed: () => createNewTask(context),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      body: BlocBuilder<TodoCubit, List<TodoModel>>(
        builder: (context, todoList) {
          return ListView.builder(
            itemCount: todoList.length,
            itemBuilder: (context, index) {
              return TodoTile(
                taskName: todoList[index].taskName,
                isCompleted: todoList[index].isCompleted,
                onChanged: (value) {
                  context.read<TodoCubit>().toggleComplete(index);
                },
              );
            },
          );
        },
      ),
    );
  }
}