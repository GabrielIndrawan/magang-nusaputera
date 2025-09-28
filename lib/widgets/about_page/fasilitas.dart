import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class FasilitasPage extends StatelessWidget {
  const FasilitasPage({super.key});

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
              child: Text("Fasilitas", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blue),),
            ),
            ImageWithGreyBox(title: "Kegiatan Wisuda", imagePath: "assets/images/wisuda.jpg"),
            ImageWithGreyBox(title: "Lab Drawing Design Digital", imagePath: "assets/images/lab digital drawing.jpg"),
            ImageWithGreyBox(title: "Lab Desain Podcast", imagePath: "assets/images/lab podcast.jpg"),
            ImageWithGreyBox(title: "Lab Foto Multimedia", imagePath: "assets/images/lab foto multimedia.jpg"),
            ImageWithGreyBox(title: "Lab Foto Streaming", imagePath: "assets/images/lab foto streaming.jpg"),
            ImageWithGreyBox(title: "Lab Jaringan", imagePath: "assets/images/lab jaringan.jpg"),
            ImageWithGreyBox(title: "Lab PKKWU CCTV", imagePath: "assets/images/lab PPKWU.jpg"),
            ImageWithGreyBox(title: "Lapangan Paskibra", imagePath: "assets/images/lapangan paskibra.jpg")
          ],
        ),
      ),
    );
  }
}