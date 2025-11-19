import 'package:flutter/material.dart';
import 'package:gamestore/pages/home/widget/newgames.dart';
import 'package:gamestore/pages/home/widget/populargame.dart';

class CategorieSection extends StatelessWidget {
CategorieSection({super.key});

  final categories=[
    {
      'icon': Icons.ac_unit,
      'color':const Color.fromARGB(255, 87, 13, 207),
      'titre': 'Course'
    },
    {
      'icon': Icons.telegram,
      'color':const Color.fromARGB(255, 189, 40, 72),
      'titre': 'Guerre'
    },
    {
      'icon': Icons.wallet,
      'color':const Color.fromARGB(255, 117, 31, 149),
      'titre': 'Foot ball'
    },
    {
      'icon': Icons.wallet,
      'color':const Color.fromARGB(255, 116, 141, 24),
      'titre': 'Autres '
    },
     
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 700,
      
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 239, 235, 235),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        )
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150,

            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 25),
              scrollDirection: Axis.horizontal,
              itemBuilder: ((context, index)=>Column(
                children: [
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                            color:  categories[index]['color'] as Color,
                            borderRadius: BorderRadius.circular(20)
                    ),
                    child: Icon(categories[index]['icon'] as IconData, size: 40, color: Colors.white,),
           
                  ),
                      SizedBox(height: 20),
                      Text(categories[index]['titre'] as String,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black.withOpacity(0.7),
                        fontWeight: FontWeight.bold
                      ),),
                  
                ],
                
              )
              ), 
              separatorBuilder: ((context, index) => SizedBox(width: 12,)), 
              itemCount: categories.length),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 18),
             child: Text("Les jeux populaires",
           style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
         
           ),
           ),
          ),
          Populargame(),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 18),
             child: Text("Les nouveatés",
           style: TextStyle(
            color: Colors.blueAccent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
         
           ),
           ),
          ),
          Newgames()
        ],
      ),
    
    );
  }
}