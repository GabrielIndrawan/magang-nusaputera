import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Text("Options" , style: TextStyle(color: Colors.blue, fontSize: 25),)
            ),
            CustomDrawerButton(text: "Description", function: (){
              Navigator.pushReplacementNamed(context, "dashboard");
            }),
            CustomDrawerButton(text: "Login admin", function: (){

            },),
            CustomDrawerButton(text: "About", function: (){
              Navigator.pushReplacementNamed(context, "about");
            },)
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Sambutan kepala sekolah",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ),
            Center(
              child: AnimatedOpacityWidget(
                keyName: "gambar sambutan",
                child: Image(
                  image: AssetImage("assets/images/Penyambutan kepala sekolah.png"),
                  height: 250,
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: AnimatedOpacityWidget(
                keyName: "teks sambutan",
                showHeight: 0.4,
                child: GreyBox(
                  child: Text(
                    """Selamat datang di official aplikasi SMK Nusaputera 1. Aplikasi baru dihadirkan untuk memberikan ruang yang lebih baik berkenaan dengan kegiatan, prestasi, dan berbagai informasi tentang SMK Nusaputera 1 Semarang.

Belajar multimedia di SMK berarti kita belajar bagaimana menyajikan data dalam bentuk suara, animasi, teks, gambar, maupun video. Website baru ini diharapkan menjadi symbol yang merefleksikan semangat civitas academic untuk mewujudkan cita-cita bersama yaitu menjadikan SMK Nusaputera 1 sebagai sekolah rujukan Teknologi Informasi (IT is Us).

Kehadiran website baru ini juga diharapkan bisa menjadi media sekolah dalam memberikan informasi yang efektif dan efisien kepada stake holders (pemangku kepentingan : siswa, orang tua, Dinas, IDUKA, dan masyarakat lebih luas).

Hal ini selaras dengan semangat era teknologi di mana ketersediaan informasi tidak boleh terbatas oleh ruang dan waktu Akhirnya, semoga hadirnya website baru ini bisa menjadi penjembatan yang baik antara SMK Nusaputera 1 dan seluruh lapisan masyarakat. Salam SMK Bisa SMK Hebat!
                    """,
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: "Roboto",
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10),
              child: AnimatedOpacityWidget(
                keyName: "Jurusan", 
                child: Text(
                  "Jurusan",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
                )
              ),
            ),
            AnimatedOpacityWidget(
              keyName: "tkj png",
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/images/tkj.png"),
                    width: 200,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: AnimatedOpacityWidget(
                keyName: "tkj paragraf", 
                child: GreyBox(
                  child: ParagrgaphWithTitle(
                    title: "Teknik Komputer dan Jaringan (TKJ)",
                    text: "TKJ Adalah singkatan dari Teknik Komputer Jaringan. TKJ merupakan sebuah kejuruan yang mempelajari tentang cara merakit komputer, mengenal dan mempelajari komponen hardware apa saja yang ada di dalam komputer, merakit komputer serta fokus mempelajari jaringan dasar."
                  ),
                )
              ),
            ),
            SizedBox(height: 10),
            AnimatedOpacityWidget(
              keyName: "multimedia png",
              child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image(
                    fit: BoxFit.cover,
                    image: AssetImage("assets/images/multimedia.png"),
                    width: 200,
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: AnimatedOpacityWidget(
                keyName: "multimedia paragraf", 
                child: GreyBox(
                  child: ParagrgaphWithTitle(
                    title: "Multimedia",
                    text: "Jurusan Multimedia adalah salah satu jurusan di SMK yang mempelajari tentang penggunaan komputer."
                  ),
                )
              ),
            ),
          ],
        ),
      ),
    );
  }
}
