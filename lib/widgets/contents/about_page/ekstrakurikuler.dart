import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class EkstrakurikulerPage extends StatelessWidget {
  const EkstrakurikulerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          spacing: 25,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text("Ekstrakurikuler", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blue),),
            ),
            ImageWithGreyBox(title: "Band", imagePath: "assets/images/band.jpg"),
            ImageWithGreyBox(title: "Basket", imagePath: "assets/images/basket.jpg"),
            ImageWithGreyBox(title: "Futsal", imagePath: "assets/images/futsal.jpg"),
            ImageWithGreyBox(title: "Dance", imagePath: "assets/images/dance.jpg"),
            ImageWithGreyBox(title: "Event Organize", imagePath: "assets/images/event organize.jpg"),
            ImageWithGreyBox(title: "Ilustrasi", imagePath: "assets/images/ilustrasi.jpg"),
            ImageWithGreyBox(title: "Fotografi", imagePath: "assets/images/fotografi.jpg"),
            ImageWithGreyBox(title: "Videografi", imagePath: "assets/images/videografi.jpg"),
            ImageWithGreyBox(title: "E-Sport", imagePath: "assets/images/e-sport.jpg"),
            ImageWithGreyBox(title: "Menyanyi", imagePath: "assets/images/menyanyi.jpg")
          ],
        ),
      ),
    );
  }
}