import 'package:flutter/material.dart';
import 'third_screen.dart';


class EnterNamesPage extends StatefulWidget {
  final int userCount;
  EnterNamesPage({super.key, required this.userCount});

  @override
  _EnterNamesPageState createState() => _EnterNamesPageState();
}

class _EnterNamesPageState extends State<EnterNamesPage> {
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers =
        List.generate(widget.userCount, (_) => TextEditingController());
  }

  void _goToScorePage() {
    List<String> names = _controllers
        .map((controller) => controller.text.trim())
        .where((name) => name.isNotEmpty)
        .toList();

    if (names.length == widget.userCount) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ScorePage(users: names),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("please enter all players names")),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white60,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Enter players names",style: TextStyle(color: Colors.white),),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
          children: [
           for( int i=0 ; i< widget.userCount; i++)
        Container(
    margin: EdgeInsets.symmetric(vertical: 8),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
    color: Colors.black,
    borderRadius: BorderRadius.circular(16),
    ),
    child:TextField(
               style: TextStyle(color: Colors.white),
controller: _controllers[i],
decoration: InputDecoration(labelText: 'player number ${i+1}',labelStyle: TextStyle(color: Colors.white)),
    ),
        ),

            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: _goToScorePage,
              child: Text("Start",style: TextStyle(color: Colors.white),),
            ),
          ],

      ),
    );
  }
}
