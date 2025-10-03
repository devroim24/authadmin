import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:get/get.dart';
import 'screens/agent_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp을 사용하여 GetX 라우팅을 활성화
    return GetMaterialApp(
      title: 'Agent Management',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AgentListScreen(),
    );
  }
}
