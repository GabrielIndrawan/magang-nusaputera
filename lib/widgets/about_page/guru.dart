import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class GuruPage extends StatelessWidget {
  const GuruPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        padding: const EdgeInsets.all(10),
        children: [
          ImageWithGreyBox(title: "Adinda Erdiana, S.Pd"),
          ImageWithGreyBox(title: "Amanda Geraldine M., B.Ed", imagePath: "assets/images/guru/Amanda Geraldine M., B.Ed.jpg"),
          ImageWithGreyBox(title: "Ana Elisabet Dumauli Pasaribu, S.Psi"),
          ImageWithGreyBox(title: "Annis Analekta Tyarsavira, S.Ds"),
          ImageWithGreyBox(title: "Arrad Agung Fadli"),
          ImageWithGreyBox(title: "Chrisma Purwa Mahendra, S.Ds.", imagePath: "assets/images/guru/Chrisma Purwa Mahendra.jpg"),
          ImageWithGreyBox(title: "Cucu Tri Eka Yuliana, S.Kom", imagePath: "assets/images/guru/Cucu Tri Eka Yuliana.jpg"),
          ImageWithGreyBox(title: "Drs. Ariawan Sudagijono, M.Kom.", imagePath: "assets/images/guru/Ariawan.jpg"),
          ImageWithGreyBox(title: "Ester Try Lestari Silalahi, S.Pd", imagePath: "assets/images/guru/Ester Try Lestari Silalahi.png"),
          ImageWithGreyBox(title: "Joko Riyanto, S.Kom., M.M.", imagePath: "assets/images/guru/Joko Riyanto.png"),
          ImageWithGreyBox(title: "Maha Lashmi CH., S.Pd.", imagePath: "assets/images/guru/Maha Lashmi.png"),
          ImageWithGreyBox(title: "Marlina Nur Indriani", imagePath: "assets/images/guru/MArlina Nur Indriani.jpg"),
          ImageWithGreyBox(title: "Cucu Tri Eka Yuliana, S.Kom", imagePath: "assets/images/guru/Cucu Tri Eka Yuliana.jpg"),
          ImageWithGreyBox(title: "Drs. Ariawan Sudagijono, M.Kom.", imagePath: "assets/images/guru/Ariawan.jpg"),
          ImageWithGreyBox(title: "Ester Try Lestari Silalahi, S.Pd", imagePath: "assets/images/guru/Ester Try Lestari Silalahi.png"),
          ImageWithGreyBox(title: "Joko Riyanto, S.Kom., M.M.", imagePath: "assets/images/guru/Joko Riyanto.png"),
          ImageWithGreyBox(title: "Maha Lashmi CH., S.Pd.", imagePath: "assets/images/guru/Maha Lashmi.jpg"),
          ImageWithGreyBox(title: "Melinda Safitri S.Kom", imagePath: "assets/images/guru/Melinda Safitri.jpg"),
          ImageWithGreyBox(title: "Nining Tri Palupi, S.Pd., M.Pd.", imagePath: "assets/images/guru/Nining Tri Palupi.jpg"),
          ImageWithGreyBox(title: "Robertus Panca Aditya, S.Kom.", imagePath: "assets/images/guru/Aditya.jpg"),
          ImageWithGreyBox(title: "Salsabila Zahra, S.Pd.", imagePath: "assets/images/guru/Salsabila Zahra.jpg"),
          ImageWithGreyBox(title: "Sesilia Anggi Ivanandewi, S.Ds"),
          ImageWithGreyBox(title: "Sholeh M.Pd", imagePath: "assets/images/guru/Sholeh.png"),
          ImageWithGreyBox(title: "Sisillia Viantika"),
          ImageWithGreyBox(title: "Sugi Yulianto", imagePath: "assets/images/guru/Sugi Yulianto.jpg"),
          ImageWithGreyBox(title: "Syaiful Anas, M.Pd.", imagePath: "assets/images/guru/Syaiful Anas.jpg"),
          ImageWithGreyBox(title: "Timmy Gondo Atmodjo, S.T., M.Kom.", imagePath: "assets/images/guru/Timmy Gondo Admojo.jpg"),
          ImageWithGreyBox(title: "Tripitoyo, S.Pd.", imagePath: "assets/images/guru/Tripitoyo.jpg"),
        ],
      ),
    );
  }
}