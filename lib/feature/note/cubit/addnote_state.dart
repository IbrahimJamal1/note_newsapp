part of 'addnote_cubit.dart';

@immutable
sealed class noteState {}

final class noteInitial extends noteState {}

final class noteLoading extends noteState {}

final class noteSuccess extends noteState {
  final String successMessage;
  final List<NoteModel> notes;

  noteSuccess({required this.successMessage, required this.notes});
}

final class noteFailure extends noteState {
  final String error;

  noteFailure({required this.error});
}
