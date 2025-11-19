import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        left: 20,
        right: 25,
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Bonjour ", style: TextStyle(
                fontSize: 22,
                color: const Color.fromARGB(255, 232, 231, 229),
                fontWeight: FontWeight.bold,
              ),),
              SizedBox(height: 2,),
              Text("Que voulez vous? ", style: TextStyle(
                fontSize: 18,
                color: const Color.fromARGB(255, 232, 231, 229),
                fontWeight: FontWeight.bold,
     

              ),)
              
            ],
          ),
          CircleAvatar(
            child: Image.asset("assets/images/avatar.png"),
          ),
        ],
      ),
    );
  }
}