import 'package:flutter/material.dart';

class AppProviderNotifier extends ChangeNotifier{

    bool isAdmin = false;

    bool get getAdmin => isAdmin;

    void changeAdmin(){
        isAdmin = !isAdmin;
    }
}