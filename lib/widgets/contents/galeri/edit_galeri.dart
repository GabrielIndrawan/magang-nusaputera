import 'dart:io';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/galeri/galeri.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class EditGalleryPage extends StatefulWidget {
  const EditGalleryPage({super.key, required this.title, this.imageUrl,required this.id});

  final String title;
  final int id;
  final String? imageUrl;

  @override
  State<EditGalleryPage> createState() => _EditGalleryPageState();
}

class _EditGalleryPageState extends State<EditGalleryPage> {
  final database = AppDatabase();
  File? _selectedImage;
  final _imagePicker = ImagePicker();
  bool isEditPage = true, onLoading = false;

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController = TextEditingController(text: widget.title);
    return (!isEditPage)? GalleryPage() : Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Text("Edit Image", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),),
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
                      isEditPage = false;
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
                      await database.editGallery(
                        widget.id,
                        titleController.text,
                      );
                      await database.updateImage(
                        bucketName: "gallery",
                        fileName: (widget.imageUrl != null)? widget.imageUrl!.split('/').last : null,
                        newImageBytes: (_selectedImage != null)? _selectedImage!.readAsBytesSync() : null,
                      );
                      setState(() {
                        isEditPage = false;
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