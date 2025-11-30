import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/berita.dart';
import 'package:flutter/material.dart';

class NewsContentPage extends StatefulWidget {
  const NewsContentPage({super.key, required this.title, required this.content, this.imageUrl});

  final String title;
  final String content;
  final String? imageUrl;

  @override
  State<NewsContentPage> createState() => _NewsContentPageState();
}

class _NewsContentPageState extends State<NewsContentPage> {
  bool isContent = true;
  @override
  Widget build(BuildContext context) {
    return (!isContent)? NewsPage() : Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Text(widget.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),),
            SizedBox(height: 10),
            Image.network(widget.imageUrl!, width: MediaQuery.widthOf(context)/1.1, height: MediaQuery.heightOf(context)/5, fit: BoxFit.cover,),
            SizedBox(height: 10),
            Text('       ${widget.content}', style: TextStyle(fontSize: 16),),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: (){
                setState(() {
                  isContent = false;
                });
              }, child: Text("Back", style: TextStyle(color: Colors.white))
            ),
          ],
        ),
      ),
    );
  }
}