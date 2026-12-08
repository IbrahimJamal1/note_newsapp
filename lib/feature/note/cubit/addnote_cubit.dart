import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:note_newsapp/feature/note/model/notemodel.dart';
import 'package:note_newsapp/feature/note/repository/reposnote.dart';
part 'addnote_state.dart';

class noteCubit extends Cubit<noteState> {
  noteCubit(this.repository) : super(noteInitial());

  final NoteRepository repository;

  Future<void> addNote({
    required String title,
    required String content,
    String? image,
    DateTime ? datetime,
  }) async {
    emit(noteLoading());

    try {
      await repository.addNote(title: title, content: content, image: image, datetime: datetime);

      final notes = await repository.fetchNotes();

      emit(
        noteSuccess(successMessage: 'Note added successfully', notes: notes),
      );
    } catch (e) {
      emit(noteFailure(error: e.toString()));
    }
  }

  Future<void> fetchNotes() async {
    emit(noteLoading());

    try {
      final notes = await repository.fetchNotes();

      emit(
        noteSuccess(successMessage: 'Notes fetched successfully', notes: notes),
      );
    } catch (e) {
      emit(noteFailure(error: e.toString()));
    }
  }

  Future<void> deleteNote(String noteId) async {
    emit(noteLoading());

    try {
      await repository.deleteNote(noteId);

      final notes = await repository.fetchNotes();

      emit(
        noteSuccess(successMessage: 'Note deleted successfully', notes: notes),
      );
    } catch (e) {
      emit(noteFailure(error: e.toString()));
    }
  }
}
