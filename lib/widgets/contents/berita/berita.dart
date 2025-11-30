import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/add_berita.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/edit_berita.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/contents/berita/isi_berita.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {

  final database = AppDatabase();
  bool isAddPage = false, isEditPage = false;
  dynamic selectedNewsItem = null;
  late List<dynamic> newsList;
  Future<void>? _future;

  Future<void> fetchNews() async {
    newsList = await database.fetchNews();
  }

  Widget getContent(dynamic newsItem) {
    return NewsContentPage(title: newsItem["title"], content: newsItem["content"], imageUrl: newsItem["image"],);
  }
  
  Widget getEditPage(dynamic newsItem) {
    return NewsEditPage(title: newsItem["title"], content: newsItem["content"], imageUrl: newsItem["image"], id: newsItem["id"]);
  }

  @override
  void initState() {
    super.initState();
    _future = fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    bool isAdmin = Provider.of<AppProviderNotifier>(context).getAdmin;
    print(selectedNewsItem);
    return (isEditPage)? getEditPage(selectedNewsItem) : (selectedNewsItem != null)? getContent(selectedNewsItem) : (isAddPage)? AddNewsPage() : Column(
      children: [
        (isAdmin)? ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
          ),
          onPressed: (){
            setState(() {
              isAddPage = true;
            });
          }, child: Text("Create News", style: TextStyle(color: Colors.white))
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
            : (asyncSnapshot.hasError)?
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: Center(
                child: Text("Error Loading News/no Internet", style: TextStyle(fontSize: 18, color: Colors.red),),
              ),
            )
            :
            (newsList.isEmpty)?
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: Center(
                child: Text("No News Available", style: TextStyle(fontSize: 18, color: Colors.grey),),
              ),
            )
            :
            SizedBox(
              height: (isAdmin)? MediaQuery.heightOf(context)/1.4 : MediaQuery.heightOf(context)/1.3,
              child: ListView(
                children: List.generate(newsList.length, (index) {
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
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  selectedNewsItem = newsList[index];
                                });
                              },
                              child: (newsList[index]["image"]==null)?
                                Center(
                                  child: Image.asset("assets/images/blank-image.png", width: MediaQuery.widthOf(context)/1.2, height: MediaQuery.heightOf(context)/5, fit: BoxFit.fill,),
                                )
                                :
                                Image.network(newsList[index]["image"], width: MediaQuery.widthOf(context)/1.2, height: MediaQuery.heightOf(context)/5, fit: BoxFit.fill,)
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(newsList[index]["title"], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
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
                                    selectedNewsItem = newsList[index];
                                  });
                                }, child: Row(
                                  children: [
                                    Icon(Icons.edit, color: Colors.white,),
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
                                    print(newsList[index]["image"].split('/').last );
                                    await database.deleteNews(newsList[index]["id"], (newsList[index]["image"] != null)? newsList[index]["image"].split('/').last : null);
                                    setState(() {
                                      _future = fetchNews();
                                    });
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