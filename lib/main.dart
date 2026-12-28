import 'package:flutter/material.dart';
import 'package:holistic_library/provider/auth_provider.dart';
import 'package:holistic_library/provider/book_provider.dart';
import 'package:holistic_library/screen/signup_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => BookProvider(),)
      ],
      child: MaterialApp(
      
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: SignupScreen()
      ),
    );
  }
}