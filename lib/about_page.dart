import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/about_text.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/denah.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/ekstrakurikuler.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/fasilitas.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/guru.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/logo.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/organisasi.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/about_page/staff.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';

class DescriptionPage extends StatefulWidget {
  const DescriptionPage({super.key});

  @override
  State<DescriptionPage> createState() => _DescriptionPageState();
}

class _DescriptionPageState extends State<DescriptionPage> {

  String selectedValue = "Tentang kami";

  List options = ['Tentang kami','Organisasi','Denah','Logo','Visi Misi','Ekstrakurikuler','Staff','Guru','Fasilitas'];

  Widget getSelectedWidget(String selectedValue) {
    switch (selectedValue) {
      case "Tentang kami":
        return AboutText();
      case "Organisasi":
        return Organisasi();
      case "Denah":
        return Denah();
      case "Logo":
        return Logo();
      case "Fasilitas":
        return FasilitasPage();
      case "Guru":
        return GuruPage();
      case "Staff":
        return StaffPage();
      case "Ekstrakurikuler":
        return EkstrakurikulerPage();
      default:
        return AboutText();
    }
  }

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
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: DropdownButton2(
                underline: Container(),
                hint: Padding(
                  padding: const EdgeInsets.only( top: 10, bottom: 10),
                  child: Text(selectedValue, style: TextStyle(color: Colors.blue),),
                ),
                buttonStyleData: ButtonStyleData(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.blue, width: 1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                dropdownStyleData: DropdownStyleData(
                  offset: Offset(0,0),
                  maxHeight: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                  ),
                ),
                items: options.map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item, style: TextStyle(color: Colors.blue),),
                  );
                }).toList(),
                onChanged: (context) {
                  setState(() {
                    selectedValue = context.toString();
                  });
                },
              )
            ),
            getSelectedWidget(selectedValue)
          ],
        ),
      ),
    );
  }
}