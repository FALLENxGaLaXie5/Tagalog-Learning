// lib/main.dart
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:tagalog_learning/shared/widgets/monkey_animation.dart';
import 'package:tagalog_learning/shared/widgets/navigation_button.dart';
import 'features/home/screens/user_list_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //url/anonKey/Keys go here, but took them until I figure out how to set up env variables for flutter project
  //await Supabase.initialize(
  //  
  //);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tagalog Learning',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tagalog Learning'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to Tagalog Learning App!'),
            const SizedBox(height: 30),
            const MonkeyAnimation(),
            NavigationButton(
              text: 'View All Users',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UserListScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}