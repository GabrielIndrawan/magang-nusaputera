import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {

  const CustomAppBar({
    super.key
  });


  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.blue,
      title: Text("SMK Nusaputera 1", style: TextStyle(color: Colors.white),),
      centerTitle: true,
      leading: Builder(
        builder: (context) {
          return IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            }, 
            icon: Icon(Icons.menu, color: Colors.white,)
          );
        }
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(60);
}

class CustomDrawerButton extends StatelessWidget {

  // ignore: prefer_typing_uninitialized_variables
  final String text;
  final GestureTapCallback function;

  const CustomDrawerButton({
    super.key, this.text="", required this.function
  }); 

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: function,
      child: Container(
        width: double.infinity,
        height: 50,
        padding: EdgeInsets.only(left: 10, top: 15, bottom: 15),
        child: Text(text , style: TextStyle(color: Colors.blue),),
      )
    );
  }
}