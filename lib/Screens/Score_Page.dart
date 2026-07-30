import 'package:flutter/material.dart';

class ScorePage extends StatefulWidget {
  const ScorePage({super.key, required this.names});

  final List<String> names;

  @override
  State<ScorePage> createState() => _ScorePageState();
}

class _ScorePageState extends State<ScorePage> {
  late List<int> scores;

  @override
  void initState() {
    super.initState();
    scores = List.filled(widget.names.length, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Score")),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: widget.names.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(widget.names[index]),
                  subtitle: Text("${scores[index]}"),
                  trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.remove),
      onPressed: () {
        setState(() {
          if (scores[index] > 0) {
            scores[index]--;
          }
        });
      },
    ),
    IconButton(
      icon: const Icon(Icons.add),
      onPressed: () {
        setState(() {
          scores[index]++;
        });
      },
    ),
  ],
),
                  
                );
              },
            ),
          ),

          ElevatedButton(
            onPressed: showWinner,
            child: const Text("Finish"),
          ),
        ],
      ),
    );
  }

  void showWinner() {
    int maxScore = scores[0];
    int winnerIndex = 0;

    for (int i = 1; i < scores.length; i++) {
      if (scores[i] > maxScore) {
        maxScore = scores[i];
        winnerIndex = i;
      }
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Winner"),
        content: Text(
          "${widget.names[winnerIndex]} won with $maxScore points",
        ),
      ),
    );
  }
}