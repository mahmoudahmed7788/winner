import 'package:flutter/material.dart';
import 'second_screen.dart';
class PlayerCountPage extends StatefulWidget {
  @override
  _PlayerCountPageState createState() => _PlayerCountPageState();
}

class _PlayerCountPageState extends State<PlayerCountPage> {
  final TextEditingController _controller = TextEditingController();

  void _goToNamesPage() {
    int? count = int.tryParse(_controller.text);
    if (count !=null && count > 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EnterNamesPage(userCount: count),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white60,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Number of players",style: TextStyle(color: Colors.white),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
        Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade400,
              blurRadius: 4,
              offset: Offset(2, 2),
            )
          ],
        ),
        child: TextField(
              style: TextStyle(color: Colors.white,),
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter player number" , labelStyle:TextStyle(color: Colors.white) ),
            ),
        ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
              onPressed: _goToNamesPage,
              child: Text("Next",style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
      ),
    );
  }
}
