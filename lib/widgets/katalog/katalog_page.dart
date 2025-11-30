import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';
import 'package:webview_flutter/webview_flutter.dart';

class KatalogPage extends StatefulWidget {
  const KatalogPage({super.key});

  @override
  State<KatalogPage> createState() => _KatalogPageState();
}

class _KatalogPageState extends State<KatalogPage> {

  late WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadHtmlString('''
        <html>
          <body style="margin:0;padding:0;">
            <iframe src="https://online.fliphtml5.com/tjnwg/uvnh/" style="width:100%; height:100%;" frameborder="0"></iframe>
          </body>
        </html>''');
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text("Katalog Produk", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
        ),
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Text("Katalog Produk berisi contoh portofolio kumpulan hasil produk yang pernah dihasilkan dan dipesan dari SMK Nusaputera 1 lengkap dengan harga serta cara pemesanan karya. Mengusung Techno-Art, kami dapat memberikan pelayanan berupa gambar mulai dari ilustrasi manual hingga digital. Semi realis berdasar foto untuk menjadi cinderamata, maupun karakter untuk kepentingan ilustrasi buku, konsep animasi hingga game. Selengkapnya dapat dilihat pada katalog berikut atau ikuti tautan:",textAlign: TextAlign.justify, style: TextStyle(fontSize: 16),),
        ),
        SizedBox(height: 15,),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Link(
            uri: Uri.parse("https://linktr.ee/skanusaproduct"), 
            builder: (context, followLink) => GestureDetector(
              onTap: followLink,
              child: Text(
                "https://linktr.ee/skanusaproduct",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20,),
        Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 15.0, bottom: 20),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
            ),
            height: 500,
            child: WebViewWidget(controller: controller)
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Link(
            uri: Uri.parse("https://play.google.com/store/apps/details?id=id.aiyo.mynusaputera"), 
            builder: (context, followLink) => GestureDetector(
              onTap: followLink,
              child: Center(
                child: Text(
                  "Klik Disini Untuk Download Aplikasi MyNusaputera",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: 20,),
      ],
    );
  }
}