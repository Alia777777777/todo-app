part of 'task-cubit.dart';

sealed class TaskState extends Equatable {
  final List<TaskModel> tasksList;

  const TaskState(this.tasksList);

  @override
  List<Object?> get props => [tasksList];
}

final class TaskInitial extends TaskState {
  TaskInitial() : super([]);
} // remove const

final class UpdateTask extends TaskState {
  const UpdateTask(super.tasksList);
}
