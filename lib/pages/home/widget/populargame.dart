import 'package:flutter/material.dart';
import 'package:gamestore/pages/models/games.dart';

class Populargame extends StatelessWidget {
  Populargame({super.key});

  final List<Game> games=Game.games();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
        itemBuilder: ((context, index)=> GestureDetector(
          onTap: (()=> print("oops tu m'as tapé")),
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
           child: Container(
            padding: EdgeInsets.all(5),
            child: ClipRect(
              //borderRadius: BorderRadius.circular(15),
              child: Hero(tag: games[index].name, 
              child: Image.asset(games[index].bgImage)
              
              ,)
            ),
           )
          ),
        )),
        separatorBuilder: ((context, index) => SizedBox(width: 1,)), 
        itemCount: games.length),
    );
  }
}