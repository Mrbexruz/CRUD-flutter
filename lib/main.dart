import 'package:crud_api/screens/todo_list.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(), // Yorug‘ rejim
      darkTheme: ThemeData.dark(), // Qorong‘u rejim
      themeMode: ThemeMode.system, // Tizimga qarab avtomatik o‘zgaradi
      debugShowCheckedModeBanner: false,
      home: TodoList(),
    );
  }
}
