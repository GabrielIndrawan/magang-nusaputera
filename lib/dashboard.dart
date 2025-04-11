import 'package:aplikasi_smk_nusaputera_1/widgets/widgets.dart';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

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
              
            }),
            CustomDrawerButton(text: "Login admin", function: (){

            },),
            CustomDrawerButton(text: "About", function: (){
              Navigator.pushReplacementNamed(context, "about");
            },)
          ],
        ),
      ),
      body: ListView(),
    );
  }
}
