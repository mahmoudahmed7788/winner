import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:untitled2/Constans/Custom_Text_Feild.dart';

class PlayerCountPage extends StatefulWidget {
  const PlayerCountPage({super.key});

  @override
  State<PlayerCountPage> createState() => _PlayerCountPageState();
}

class _PlayerCountPageState extends State<PlayerCountPage> {
  final TextEditingController numberOfPlayersController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Number of Players")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Enter number of Players',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            CustomTextField(
              controller: numberOfPlayersController,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final count =
                    int.tryParse(numberOfPlayersController.text);

                if (count == null || count < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Enter a valid number"),
                    ),
                  );
                  return;
                }

                context.push("/screenthree", extra: count);
              },
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
