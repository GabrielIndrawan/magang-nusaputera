import 'package:flutter/material.dart';

class AboutText extends StatelessWidget {
  const AboutText({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 7),
            child: Text("Tentang Kami", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blue),),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7, bottom: 7),
            child: Text("Pendiri : Yayasan Perguruan Nasional Nusaputera"),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7, bottom: 7),
            child: Text("Tanggal Berdiri : 6 Desember 2006"),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7, bottom: 7),
            child: Text("Jurusan : TKJ (Teknik Komputer dan Jaringan), Multimedia (DKV)"),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Text("""Proses : SMK Nusaputera 1 Semarang merupakan sekolah nasional yang mengedepankan 4(empat) pilar, 
      yaitu Teknologi Informasi, Bahasa Inggris, Bahasa Mandarin, dan Matematika. Dengan landasan berkarater dan 
      memliki atap kewirausahaan dalam perkembangannya SMK Nusaputera 1 cukup baik dimana saat sekolah pertama kali 
      berdiri hanya ada satu jurusan (TKJ) dan saat ini sekolah sudah memiliki dua jurusan (TKJ dan Multimedia). 
      Selain mengalami penambahan pada jurusan, sekolah juga mengalami kenaikan murid dari tahun ketahun.""".replaceAll("\n", ""),
              style: TextStyle(fontSize: 15, height: 1.5),
              overflow: TextOverflow.visible,
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}