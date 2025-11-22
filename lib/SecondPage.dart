import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  final String name;
  SecondPage({super.key, 
  required this.name
  });
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("secondpage"),),
      body: Center(
        child: Text(name ,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: const Color.fromARGB(255, 128, 12, 173),
          backgroundColor: const Color.fromARGB(255, 234, 126, 248)),),
      ),
    );
  }
}