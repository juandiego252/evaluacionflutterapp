import 'package:flutter/material.dart';
import 'package:gualotuna_juan_7a_app/database/database_helper.dart';
import 'package:gualotuna_juan_7a_app/pages/student_list.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentList(),
    );
  }
}
