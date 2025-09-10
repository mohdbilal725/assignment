import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screens/home/main_scrren.dart';
import 'package:flutter_application_1/presentation/screens/home/routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// 🔹 Corrected import


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavigationCubit(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MainScreen(),
      ),
    );
  }
}


