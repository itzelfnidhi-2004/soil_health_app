import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


import 'auth/login_screen.dart';
import 'auth/signup_screen.dart';
import 'home/home_screen.dart';
import 'home/history_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // firebase init
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Soil Health App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      // Auth check
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            return const HomeScreen();
          }
          return const LoginScreen();
        },
      ),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) => const HomeScreen(),
        '/history': (context) => const HistoryScreen(),
      },
    );
  }
}

// HomeScreen wrapper with optional test button
class HomeScreenWithTestButton extends StatelessWidget {
  const HomeScreenWithTestButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Soil Health App"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: "Add Test Reading",
            onPressed: () async {
              await FirebaseFirestore.instance.collection("readings").add({
                "temperature": 25,
                "moisture": 60,
                "timestamp": DateTime.now(),
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Sample reading added!")),
              );
            },
          ),
        ],
      ),
      body: const HomeScreen(),
    );
  }
}

