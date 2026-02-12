// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:notes_app/services/supabase_service.dart';


// final supabaseServiceProvider=Provider<SupabaseService>((ref){
//   return SupabaseService();
// });
// final notesProvider =
//     StateNotifierProvider<NotesNotifier, AsyncValue<List<NoteModel>>>(
//         (ref) => NotesNotifier(ref.read));

// class NotesNotifier extends StateNotifier<AsyncValue<List<NoteModel>>> {
//   final Reader _read;

//   NotesNotifier(this._read) : super(const AsyncValue.loading()) {
//     fetchNotes(); // load notes when provider is created
//   }