import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notes_app/views/loginscreen.dart';
import 'package:notes_app/views/homescreen.dart';
import 'package:notes_app/views/splash_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
   WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://kkdsxfsiuiajetwfqmdh.supabase.co',
    anonKey: 'sb_publishable_52TiOOeCKmhfmWTIddOpRg_1Pp-gPDB',
  );
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
     debugShowCheckedModeBanner: false,
    title: 'Notes App',
    home: HomeScreen(),
    );
  }
}

