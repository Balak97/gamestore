import 'package:flutter/material.dart';

class SearchSection extends StatelessWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Stack(
        children: [
          TextField(
            decoration:  InputDecoration(
              fillColor: Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),

              ),
              prefixIcon: Icon(
                size: 25,
                Icons.search_rounded),
                hintText: "Rechercher..."
            ),
          ),
          Positioned(
            right: 12,
            bottom: 5,
            child: Container(
              padding: EdgeInsets.all(10),
               decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.blue
              ),
              child: Icon(
                size: 25,
                Icons.mic_outlined,
                color: Colors.white,
                ),
              )
              
              
              )
        ],
      ),
    );
  }
}