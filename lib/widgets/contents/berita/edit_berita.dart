import 'dart:io';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/berita.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class NewsEditPage extends StatefulWidget {
  const NewsEditPage({super.key, required this.title, required this.content, this.imageUrl,required this.id});

  final String title;
  final String content;
  final int id;
  final String? imageUrl;

  @override
  State<NewsEditPage> createState() => _NewsEditPageState();
}

class _NewsEditPageState extends State<NewsEditPage> {
  final database = AppDatabase();
  File? _selectedImage;
  final _imagePicker = ImagePicker();
  bool isAddPage = true, onLoading = false;

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController = TextEditingController(text: widget.title), contentController = TextEditingController(text: widget.content);
    return (!isAddPage)? NewsPage() : Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text("Edit News", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),),
            ),
            SizedBox(
              width: MediaQuery.widthOf(context)/1.1,
              child: TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.blue),
                  labelText: "Title",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0)
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 3.5)
                  )
                ),
              ),
            ),
            SizedBox(height: 20,),  
            SizedBox (
              width: MediaQuery.widthOf(context)/1.1,
              height: MediaQuery.heightOf(context)/4,
              child: TextField(
                expands: true,
                minLines: null,
                maxLines: null,
                controller: contentController,
                decoration: InputDecoration(
                  labelStyle: TextStyle(color: Colors.blue),
                  labelText: "Content",
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2.0)
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 3.5)
                  ),
                  alignLabelWithHint: true
                ),
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              onPressed: () async {
                final pickedImage = await _imagePicker.pickImage(source: ImageSource.gallery);
                if(pickedImage != null){
                  setState(() {
                    _selectedImage = File(pickedImage.path);
                  });
                }
              }, 
              child: Text("Change Image", style: TextStyle(color: Colors.white),)
            ),
            (_selectedImage != null) ? Padding(
              padding: const EdgeInsets.only(top: 1),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.file(
                  _selectedImage!,
                  width: MediaQuery.widthOf(context)/1.5,
                  height: MediaQuery.heightOf(context)/4,
                  fit: BoxFit.cover,
                ),
              ),
            ) :
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  widget.imageUrl!,
                  width: MediaQuery.widthOf(context)/1.5,
                  height: MediaQuery.heightOf(context)/4,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  onPressed: (){
                    setState(() {
                      isAddPage = false;
                    });
                  }, 
                  child: Text("Cancel", style: TextStyle(color: Colors.white),)
                ),
                SizedBox(width: 20,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                  ),
                  onPressed: () async {
                    setState(() {
                      onLoading = true;
                    });
                    try{ 
                      await database.editNews(
                        widget.id,
                        titleController.text,
                        contentController.text,
                      );
                      await database.updateImage(
                        bucketName: "news-images",
                        fileName: (widget.imageUrl != null)? widget.imageUrl!.split('/').last : null,
                        newImageBytes: (_selectedImage != null)? _selectedImage!.readAsBytesSync() : null,
                      );
                      setState(() {
                        isAddPage = false;
                    } );
                    }catch(error){
                      print("Error saving news: $error");
                      setState(() {
                        onLoading = false;
                      });
                    }
                  }, 
                  child: (onLoading)? CircularProgressIndicator() : Text("Save", style: TextStyle(color: Colors.white),)
                ),
              ],
            ),
            SizedBox(height: 20,),
          ],
        ),
      ),
    );
  }
}