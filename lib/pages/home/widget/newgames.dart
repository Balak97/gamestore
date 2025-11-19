import 'package:flutter/material.dart';
import 'package:gamestore/pages/models/games.dart';

class Newgames extends StatelessWidget {
  Newgames({super.key});
  final List<Game> games=Game.games();
  @override
  Widget build(BuildContext context) {
    return Container(
    height: 200,
      child: Column(
        children: games.map((game) => Container(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                game.icon,
                width:60,
              ),
            ),
            SizedBox( width: 20),
            
            Expanded(child: Column
            
            (
              crossAxisAlignment:CrossAxisAlignment.start,
              children: [Text
            (game.name,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold 
            ),),
            Row(
              children: [

                Column(
                  children: [
                    Text("Aventure"),
                    Row(
                      children: [
                        Icon(Icons.star_rate, color: Colors.amber,),
                        Icon(Icons.star_rate, color: Colors.amber,),
                        Icon(Icons.star_rate, color: Colors.amber,),
                        Icon(Icons.star_rate, color: Colors.amber,)
                      ],
                    )
                  ],
                ),

               Container(
                padding: EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(5)
                  
                ),
                child:  Text("Install",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold
                
                ),),
               )
              ],
            )
              ],)
              
              ,)
            
            ],
          ),
        )).toList()
        ),
      );
  }
}