import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EnterNamesPage extends StatefulWidget {
  const EnterNamesPage({super.key, required this.count});

  final int count;

  @override
  State<EnterNamesPage> createState() => _EnterNamesPageState();
}

class _EnterNamesPageState extends State<EnterNamesPage> {
  late List<TextEditingController> controllers;

  @override
  void initState() {
    super.initState();

    controllers = List.generate(widget.count, (_) => TextEditingController());
  }

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Enter Players Names"),
      ),
      body: Padding(

        padding: const EdgeInsets.all(16),
        
        child: Column(
          
          children: [
            
            Expanded(
              
              child: ListView.builder(
                
                itemCount: widget.count,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: TextField(
                      controller: controllers[index],
                      decoration: InputDecoration(
                        labelText: "Player ${index + 1}",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16))
                      ),
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: () {
                List<String> playerNames =
                    controllers.map((c) => c.text).toList();

                print(playerNames);
                List<String> names = controllers.map((e) => e.text).toList();

                context.push('/screenFour', extra: names);
              },
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
