import 'package:flutter/material.dart';
import 'package:textfild/SecondPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  void _login() {
    setState(() {
      _controller2.text = _controller1.text;
    });
  }

  void _navigator() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (comtext) => SecondPage(name: _controller1.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("home")),
      body: Column(
        children: [
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: 'Enter the name',
              hintText: 'mona',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            controller: _controller1,
          ),
          SizedBox(height: 20),
          TextField(
            decoration: InputDecoration(
              labelText: ' the name',
              //hintText: 'mona',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            controller: _controller2,
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              MaterialButton(
                onPressed: _login,
                child: Text("submet"),
                color: Colors.purple,
                textColor: Colors.white,
              ),
              MaterialButton(
                onPressed: _navigator,
                child: Text("navigat"),
                color: Colors.purple,
                textColor: Colors.white,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
