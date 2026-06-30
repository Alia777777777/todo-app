import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_task/models/task-model.dart';
import 'package:uuid/uuid.dart';
part 'task-state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  final Uuid uuid = const Uuid();

  void addTask(String title) {
    final model = TaskModel(id: uuid.v4(), title: title, isCompleted: false);
    emit(UpdateTask([...state.tasksList, model]));
  }

  void removeTask(String id) {
    final List<TaskModel> newList = state.tasksList
        .where((task) => task.id != id)
        .toList();
    emit(UpdateTask(newList));
  }

  void editTask(String id, String newTitle) {
    final List<TaskModel> newList = state.tasksList.map((task) {
      return task.id == id ? task.copyWith(title: newTitle) : task;
    }).toList();

    emit(UpdateTask(newList));
  }

  void toggleTask(String id) {
    final List<TaskModel> newList = state.tasksList.map((task) {
      return task.id == id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();
    emit(UpdateTask(newList));
  }

  void clearAllTasks() {
    emit(TaskInitial());
  }
}
