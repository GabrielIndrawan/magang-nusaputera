import 'package:flutter/material.dart';

class Denah extends StatelessWidget {
  const Denah({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          Image.asset(
            "assets/images/denah lantai 1.jpg",
            width: 300,
            height: 300,
          ),
          Center(
            child: Text(
              "Denah Lantai 1",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Image.asset(
            "assets/images/denah lantai 2.jpg",
            width: 300,
            height: 300,
          ),
          Center(
            child: Text(
              "Denah Lantai 2",
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}