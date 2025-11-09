import 'package:flutter/material.dart';
// 1. Import the Firebase core package
import 'package:firebase_core/firebase_core.dart';
// 2. Import the auto-generated Firebase options file
import 'firebase_options.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';

// 3. Import the cart provider and Provider package
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  // Make the 'main' function asynchronous
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Wrap the app in ChangeNotifierProvider for CartProvider
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      // Keep AuthWrapper as the home
      home: const AuthWrapper(),
    );
  }
}
