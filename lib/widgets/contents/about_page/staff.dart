import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class StaffPage extends StatelessWidget {
  const StaffPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.heightOf(context)-200,
      child: SingleChildScrollView(
        child: Column(
          spacing: 25,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Text("Staff", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blue),),
            ),
            Center(child: ImageWithGreyBox(title: "Vincent Sam Yolando", imagePath: "assets/images/staff/Vincent Sam Yolando.jpg", imageWidth: 300,)),
            Center(child: ImageWithGreyBox(title: "Priskila Narulitasari", imagePath: "assets/images/staff/Priskila Narulitasari.jpg", imageWidth: 300,)),
          ],
        ),
      ),
    );
  }
}