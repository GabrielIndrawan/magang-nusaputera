import 'package:aplikasi_smk_nusaputera_1/widgets/contents/dashboard.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/database/supabase.dart';
import 'package:aplikasi_smk_nusaputera_1/widgets/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminLoginPage extends StatefulWidget {
  final VoidCallback? onLoginSuccess;
  const AdminLoginPage({super.key, this.onLoginSuccess});

  @override
  State<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends State<AdminLoginPage> {
  final AppDatabase database = AppDatabase();
  bool isLoading = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String warning = "";
  
  @override
  Widget build(BuildContext context) {
    bool isAdmin = Provider.of<AppProviderNotifier>(context, listen: false).isAdmin;
    return (isAdmin)? DashBoard():Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text("Admin Login Page", style: TextStyle(color: Colors.blue, fontSize: 20),),
          ),
          SizedBox(
            width: MediaQuery.widthOf(context)/1.25,
            child: TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelStyle: TextStyle(color: Colors.blue),
                labelText: "Admin Email",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0)
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 3)
                )
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: MediaQuery.widthOf(context)/1.25,
            child: TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelStyle: TextStyle(color: Colors.blue),
                labelText: "Admin Password",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2.0)
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 3.5)
                )
              ),
            ),  
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              try{
                setState(() {
                  isLoading = true;
                });
                await database.logInAsAdmin(emailController.text, passwordController.text);
                Provider.of<AppProviderNotifier>(context, listen: false).changeAdmin();
                widget.onLoginSuccess?.call();
              }catch(error){
                print("Error during admin login: $error");
                setState(() {
                  isLoading = false;
                  warning = "Password/Email Salah";
                });
              } 
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue
            ), 
            child: (isLoading)? Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: CircularProgressIndicator(color: Colors.white,),
            ) : Text("Log In", style: TextStyle(color: Colors.white),)
          ),
          SizedBox(height: 10,),
          Text(warning, style: TextStyle(color: Colors.red),),
        ],
      ),
    );
  }
}