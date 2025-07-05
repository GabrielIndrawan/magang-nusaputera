import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Image(
        image: const AssetImage("assets/images/Arti.jpg"),
        width: 300,
        height: 300,
        fit: BoxFit.fill,
      ),
    );
  }
}