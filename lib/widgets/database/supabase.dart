
import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

class AppDatabase{
  
  SupabaseClient database = Supabase.instance.client;

  AppDatabase();

  Future<void> logInAsAdmin(String email, String password) async {
    try{
      await database.auth.signInWithPassword(
      email: email,
      password: password
    );
    print("Log In Successfull");
    }catch(error){
      print("Error logging in: $error");
      rethrow;
    }
  }

  Future<void> logOutAdmin() async {
    try{
      await database.auth.signOut();
      print("Log Out Successfull");
    }catch(error){
      print("Error logging out: $error");
      rethrow;
    }
  }

  Future<void> saveAndUploadNews(String title, String content, Uint8List data, String fileName) async {

    print(database.auth.currentUser?.id);
    try{
      
      await database.storage
        .from('news-images')
        .uploadBinary(
          fileName,
          data,
        );

      final imageUrl = database
        .storage
        .from('news-images')
        .getPublicUrl(fileName);

      await database
        .from('news')
        .insert({
          'title': title,
          'content': content,
          'image': imageUrl,
        });

      print("News saved and uploaded successfully");

    }catch(error){
      print("Error saving and uploading news: $error");
      rethrow;
    }
  }

  Future<void> saveAndUploadGaleri(String title, Uint8List data, String fileName) async {

    print(database.auth.currentUser?.id);
    try{
      
      await database.storage
        .from('gallery')
        .uploadBinary(
          fileName,
          data,
        );

      final imageUrl = database
        .storage
        .from('gallery')
        .getPublicUrl(fileName);

      await database
        .from('galleries')
        .insert({
          'title': title,
          'picture': imageUrl,
        });

      print("Galeri saved and uploaded successfully");

    }catch(error){
      print("Error saving and uploading galeri: $error");
      rethrow;
    }
  }

  Future<List<dynamic>> fetchNews() async {
    try{
      final newsList = await database
      .from('news')
      .select()
      .order('created_at', ascending: false);

      for (var news in newsList) {
        print('Title: ${news['title']}, Content: ${news['content']}, Image: ${news['image']}');
      }

      return newsList;

    }catch(error){
      print("Error fetching news: $error");
      rethrow;
    }
  }

  Future<List<dynamic>> fetchGallery() async {
    try{
      final galleryList = await database
      .from('galleries')
      .select()
      .order('created_at', ascending: false);

      for (var item in galleryList) {
        print('Title: ${item['title']}, Image: ${item['image']}');
      }

      return galleryList;

    }catch(error){
      print("Error fetching gallery: $error");
      rethrow;
    }
  }

  Future<void> deleteNews(int newsId, String? imageFileName) async {
    try{
      await database
        .from('news')
        .delete()
        .eq('id', newsId);

      if(imageFileName != null){
        await database.storage
        .from('news-images')
        .remove([imageFileName]);
      }
      
      print("News deleted successfully");

    }catch(error){
      print("Error deleting news: $error");
      rethrow;
    }
  }

  Future<void> deleteGallery(int galleryId, String? imageFileName) async {
    try{
      await database
        .from('galleries')
        .delete()
        .eq('id', galleryId);

      if(imageFileName != null){
        await database.storage
        .from('gallery')
        .remove([imageFileName]);
      }
      
      print("Gallery deleted successfully");

    }catch(error){
      print("Error deleting gallery: $error");
      rethrow;
    }
  }

  Future<void> editNews(int newsId, String title, String content) async {
    try{
      await database
        .from('news')
        .update({
          'title': title,
          'content': content,
        })
        .eq('id', newsId);

      print("News edited successfully");

    }catch(error){
      print("Error editing news: $error");
      rethrow;
    }
  }

  Future<void> editGallery(int galleryId, String title) async {
    try{
      await database
        .from('galleries')
        .update({
          'title': title,
        })
        .eq('id', galleryId);

      print("Gallery edited successfully");

    }catch(error){
      print("Error editing gallery: $error");
      rethrow;
    }
  }

  Future<void> updateImage({required String bucketName,required String? fileName,required Uint8List? newImageBytes}) async {

  try {
    if(fileName!=null && newImageBytes == null){
      await database.storage.from(bucketName).remove([fileName]);
      print('✅ Gambar telah dihilangkan!');  
    }

    if(newImageBytes != null && fileName != null){
      await database.storage
        .from(bucketName)
        .remove([fileName]);

      await database.storage
        .from(bucketName)
        .uploadBinary(
          fileName,
          newImageBytes,
        );
      print('✅ Gambar telah diganti!');
    }

    if(newImageBytes != null && fileName == null){
      String newFileName = DateTime.now().toIso8601String();

      await database.storage
        .from(bucketName)
        .uploadBinary(
          newFileName,
          newImageBytes,
        );
      print('✅ gambar telah ditambahkan!');
    }
    
  } catch (e) {
    print('❌ Error updating image: $e');
  }
  }
}