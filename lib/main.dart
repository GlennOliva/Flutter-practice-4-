import 'package:flutter/material.dart';
import 'package:flutter_supabase/pages/login.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://lwvacbapygjbbvkvlvbz.supabase.co', // paste here
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx3dmFjYmFweWdqYmJ2a3ZsdmJ6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTc2MDU1NzIsImV4cCI6MjA3MzE4MTU3Mn0.ku66CgS_-zs2dyFy8RV-mLyrx6dP_AVS36HzGrntjQQ', // paste here
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}
