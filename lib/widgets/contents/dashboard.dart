import 'package:aplikasi_smk_nusaputera_1/about_page.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/admin_page/admin_login.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/berita.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/fresto/fresto_page.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/galeri/galeri.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/ppd/ppd_page.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/katalog/katalog_page.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/provider/app_provider.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {

  String selectedContent = "Dashboard";
  final AppDatabase database = AppDatabase();
  Widget getSelectedContent(String selectedContent){
    switch(selectedContent){
      case "Dashboard":
        return DashBoard();
      case "About us":
        return DescriptionPage();
      case "Login Admin":
        return AdminLoginPage(
          onLoginSuccess: () {
            setState(() {
              selectedContent = "Dashboard";
            });
          },
        );
      case "News":
        return NewsPage();
      case "Gallery":
        return GalleryPage();
      case "Fresto Nusaputera":
        return FrestoPage();
      case "PPD":
        return PpdPage();
      case "Katalog":
        return KatalogPage();
      default:
        return DashBoard();
    }
  }

  @override
  Widget build(BuildContext context) {

    void changeAndPop(){
      Provider.of<AppProviderNotifier>(context, listen: false).changeAdmin();
      Navigator.of(context).pop();
    }

    bool isAdmin = context.watch<AppProviderNotifier>().getAdmin;
    return Scaffold(
      appBar: CustomAppBar(),
      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.heightOf(context)/20,),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Text("Options" , style: TextStyle(color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold),)
            ),
            CustomDrawerButton(text: "Description", function: (){
              setState(() {
                selectedContent = "Dashboard";
              });
              Navigator.of(context).pop();
            }),
            CustomDrawerButton(text:(!isAdmin)? "Login admin" : "Logout Admin", function: (){
              if(isAdmin){
                database.logOutAdmin();
                changeAndPop();
                setState(() {
                  selectedContent = "Dashboard";
                });
              }
              else{
                Navigator.of(context).pop();
                setState(() {
                  selectedContent = "Login Admin";
                });
              }
            },),
            CustomDrawerButton(text: "About", function: (){
              setState(() {
                selectedContent = "About us";
              });
              Navigator.of(context).pop();
            },),
            CustomDrawerButton(text: "News", function: (){
              setState(() {
                selectedContent = "News";
              });
              Navigator.of(context).pop();
            },),
            CustomDrawerButton(text: "Gallery", function: (){
              setState(() {
                selectedContent = "Gallery";
              });
              Navigator.of(context).pop();
            },),
            CustomDrawerButton(text: "Fresto Nusaputera", function: (){
              setState(() {
                selectedContent = "Fresto Nusaputera";
              });
              Navigator.of(context).pop();
            },),
            CustomDrawerButton(text: "PPD", function: (){
              setState(() {
                selectedContent = "PPD";
              });
              Navigator.of(context).pop();
            },)
            ,
            CustomDrawerButton(text: "Katalog", function: (){
              setState(() {
                selectedContent = "Katalog";
              });
              Navigator.of(context).pop();
            },)
          ],
        ),
      ),
      body: getSelectedContent(selectedContent),
    );
  }
}

class DashBoard extends StatelessWidget {
  const DashBoard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
    );
  }
}
