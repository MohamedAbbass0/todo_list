class TodoModel {
  final String taskName;
  final bool isCompleted;

  TodoModel({
    required this.taskName,
    required this.isCompleted,
  });

  TodoModel copyWith({
    String? taskName,
    bool? isCompleted,
  }) {
    return TodoModel(
      taskName: taskName ?? this.taskName,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}