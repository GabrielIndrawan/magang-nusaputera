import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';

class PpdPage extends StatelessWidget {
  const PpdPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TransformationController controller = TransformationController(), controller2 = TransformationController();
    return ListView(
      children: [
        Padding(padding:  const EdgeInsets.all(15.0),
          child: Text("PPD", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: InteractiveViewer(
            transformationController: controller,
            minScale: 1,
            maxScale: 4,
            onInteractionEnd: (details) {
              controller.value = Matrix4.identity();
            },
            child: Image.asset("assets/images/informasi_ppd.png")
          ),
        ),
        SizedBox(height: 10,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
          child: InteractiveViewer(
            transformationController: controller2,
            minScale: 1,
            maxScale: 4,
            onInteractionEnd: (details) {
              controller2.value = Matrix4.identity();
            },
            child: Image.asset( "assets/images/gambar_ppd_nusaputera.jpg")),
        ),
        SizedBox(height: 10,),
        Center(
          child: Column(
            children: [
              Text("Klik tombol di bawah untuk Daftar Peserta Didik Baru", textAlign: TextAlign.center,style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
              SizedBox(height: 5,),
              Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 10),
                child: Link(uri: Uri.parse("https://ppdb.nusaputera.sch.id/"),
                  builder: (context, followLink) => GestureDetector(
                    onTap: followLink,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.blue,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        child: Text("Daftar Sekarang", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                      )
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ]
    );
  }
}