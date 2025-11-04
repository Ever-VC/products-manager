import 'package:flutter/material.dart';
import 'package:producs_manager/presentation/widgets/main_nav.dart';

class ContentBox extends StatefulWidget {
  const ContentBox({super.key});

  @override
  State<ContentBox> createState() => _ContentBoxState();
}

class _ContentBoxState extends State<ContentBox> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: MainNavigation(),
    );
  }
}
