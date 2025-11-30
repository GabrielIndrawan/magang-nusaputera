import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';

class FrestoPage extends StatelessWidget {
  const FrestoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Text("E-Learning Fresto", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text("E-Learning merupakan sebuah platform digital yang digunakan untuk mendukung proses pembelajaran di sekolah. SMK Nusaputera 1 menggunakan sistem e-Learning yang ditawarkan oleh Fresto dengan menggunakan link: ",textAlign: TextAlign.justify, style: TextStyle(fontSize: 16),),
        ),
        SizedBox(height: 10,),
        Link(
          uri: Uri.parse("https://main28.afresto.id/smk_nusaputera1/"),
          builder: (context, followLink) => GestureDetector(
            onTap: followLink,
            child: Text(
              "https://main28.afresto.id/smk_nusaputera1/",
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ),
      ],
    );
  }
}