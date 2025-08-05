import 'package:flutter/material.dart';

class ScorePage extends StatefulWidget{
  final List<String> users;
  ScorePage ({required this.users});
@override
_ScorePageState createState() => _ScorePageState();
}
class _ScorePageState extends State<ScorePage>{
  late Map<String,int> Scores;
@override
void initState(){
 super.initState();
 Scores = {for (var user in widget.users) user: 0};

}
void _increment(String users){
  setState(() {
    Scores[users]= Scores[users]! +1;
  });
}
  void _decrement(String users){
    setState(() {
      Scores[users]= Scores[users]! -1;
    });
  }
  void _finishGame(){
  if(Scores.isEmpty)return;
  var winnerEntry = Scores.entries.reduce((a, b) => a.value > b.value ? a : b);
  String winner = winnerEntry.key;
  int topScore = winnerEntry.value;
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: Colors.black,
      title: Text("The winner is 😅",style: TextStyle(color: Colors.white),),
      content: Text("🎉 $winner\ score: $topScore",style: TextStyle(color: Colors.white),),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context,),
          child: Text("Back",style: TextStyle(color: Colors.white),),
        ),
      ],
    ),
  );
  }
  @override
  Widget build (BuildContext context){
  return Scaffold(
    backgroundColor: Colors.white60,
    appBar: AppBar(backgroundColor:Colors.black ,title:Text( "The game",style: TextStyle(color: Colors.white,),),
    ),
    body: ListView(
      padding: EdgeInsets.all(20),
      children:[
    ...Scores.entries.map((entry) {
  String name = entry.key;
  int score = entry.value;
  return Card(
    color: Colors.black,
  child: ListTile(
  title: Text(name,style: TextStyle(color: Colors.white),),
  subtitle: Text("Score: $Scores",style: TextStyle(color: Colors.white),),
  trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
  IconButton(
  onPressed: ()=> _decrement(name),
  icon: Icon(Icons.remove,color: Colors.white,),
  ),
  IconButton(
  onPressed: ()=> _increment(name),
  icon: Icon(Icons.add,color: Colors.white,),
  ),

  ],
  ),
  ),
  );
  }),
        SizedBox(height: 20,),
        ElevatedButton(
            style:ElevatedButton.styleFrom(backgroundColor: Colors.black)
            ,onPressed: _finishGame,
         child: Text("finish game",style: TextStyle(color: Colors.white),)

        ),
      ],
    ),
  );
  }
}
