import 'package:aplikasi_smk_nusaputera_1/widgets/contents/galeri/add_galeri.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/galeri/edit_galeri.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {

  final database = AppDatabase();
  bool isAddPage = false, isEditPage = false;
  dynamic selectedGalleryItem;
  late List<dynamic> galleryList;
  Future<void>? _future;

  Future<void> fetchNews() async {
    galleryList = await database.fetchGallery();
  }
  
  Widget getEditPage(dynamic newsItem) {
    return EditGalleryPage(title: newsItem["title"], imageUrl: newsItem["picture"], id: newsItem["id"]);
  }

  @override
  void initState() {
    super.initState();
    _future = fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    bool isAdmin = Provider.of<AppProviderNotifier>(context).getAdmin;
    return (isEditPage)? getEditPage(selectedGalleryItem) : (isAddPage)? AddGalleryPage() : Column(
      children: [
        (isAdmin)? ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
          ),
          onPressed: (){
            setState(() {
              isAddPage = true;
            });
          }, child: Text("Create Image", style: TextStyle(color: Colors.white))
        ): SizedBox(),
        SizedBox(height: 5),
        FutureBuilder(
          future: _future,
          builder: (context, asyncSnapshot) {
            return (asyncSnapshot.connectionState == ConnectionState.waiting)?
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: Center( 
                child: CircularProgressIndicator(),
              ),
            )
            :
            (asyncSnapshot.hasError)?
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: Center(
                child: Text("Error Loading News/no Internet", style: TextStyle(fontSize: 18, color: Colors.red),),
              ),
            )
            :
            (galleryList.isEmpty)?
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: Center(
                child: Text("No Gallery Available", style: TextStyle(fontSize: 18, color: Colors.grey),),
              ),
            )
            :
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: ListView(
                children: List.generate(galleryList.length, (index) {
                  return Card(
                    shadowColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                        color: Colors.blue,
                        width: 1,
                      ),
                    ),
                    elevation: 3,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.blue, width: 2),
                            ),
                            child: (galleryList[index]["picture"]==null)?
                              Center(
                                child: Image.asset("assets/images/blank-image.png", width: MediaQuery.widthOf(context)/1.2, height: MediaQuery.heightOf(context)/5, fit: BoxFit.fill,),
                              )
                              :
                              Image.network(galleryList[index]["picture"], width: MediaQuery.widthOf(context)/1.2, height: MediaQuery.heightOf(context)/3.5, fit: BoxFit.fill,)
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(galleryList[index]["title"], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
                        ),
                        (isAdmin)? Padding(
                          padding: EdgeInsets.only(
                            bottom: 10
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                ),
                                onPressed: (){
                                  setState(() {
                                    isEditPage = true;
                                    selectedGalleryItem = galleryList[index];
                                  });
                                }, child: Row(
                                  children: [
                                    Icon( Icons.edit, color: Colors.white,),
                                    SizedBox(width: 5,),
                                    Text("Edit", style: TextStyle(color: Colors.white)),
                                  ],
                                )
                              ),
                              SizedBox(width: 10,),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.red,
                                ),
                                onPressed: () async {
                                  try{
                                    await database.deleteGallery(galleryList[index]["id"], (galleryList[index]["picture"] != null)? galleryList[index]["picture"].split('/').last : null);
                                    setState(() {
                                      _future = fetchNews();
                                    });
                                    final bucket = 'gallery';
                                    final result = await Supabase.instance.client.storage.from(bucket).list();
                                    print(result.map((e) => e.name));
                                  }catch(error){
                                    print("Error: $error");
                                  }
                                }, child: Row(
                                  children: [
                                    Icon( Icons.delete, color: Colors.white,),
                                    SizedBox(width: 5,),
                                    Text("Delete", style: TextStyle(color: Colors.white)),
                                  ],
                                )
                              ),
                            ],
                          ),
                        )
                        : 
                        SizedBox()
                      ],
                    ),
                  );
                }),
              )
            );
          }
        ),
        SizedBox(height: 5,),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: (){},
              child: Text("Previous")
            ),
            SizedBox(width: 10,),
            Text("I"),
            SizedBox(width: 10,),
            ElevatedButton(
              onPressed: (){},
              child: Text("Next")
            ),
          ],
        )
      ],
    );
  }
}