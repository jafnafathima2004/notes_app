import 'package:notes_app/models/notes_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final supabase=Supabase.instance.client;
  Future<void>addNotes(NoteModel note) async {
await supabase.from("notes").insert(note.toJson());
  }
  Future<List<NoteModel>>getNotes() async {
    final response=await supabase.from("notes").select().order("created_at",ascending: false);
    return response
      .map<NoteModel>((data) => NoteModel.fromJson(data))
      .toList();
  }
  Future<void>updateNotes(NoteModel note) async {
    await supabase.from("notes").update(note.toJson()).eq("id", note.id);
  }
  Future<void>deleteNotes(String id) async {
await supabase.from("notes").delete().eq("id", id);
  }
}