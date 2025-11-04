import 'package:flutter/material.dart';
import 'package:producs_manager/presentation/widgets/content.dart';

void main() {
  runApp(const ContentBox());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
