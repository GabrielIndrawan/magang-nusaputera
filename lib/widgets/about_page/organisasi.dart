import 'package:flutter/material.dart';

class Organisasi extends StatelessWidget {
  const Organisasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          Image.asset(
            "assets/images/organisasi.jpg",
            width: 300,
          ),
        ],
      ),
    );
  }
}