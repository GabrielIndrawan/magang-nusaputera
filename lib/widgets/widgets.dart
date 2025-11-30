import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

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

class AnimatedOpacityWidget extends StatefulWidget {
  const AnimatedOpacityWidget({
    super.key,
    required this.keyName,
    required this.child,
    this.showHeight
  });

  final String keyName;
  final Widget child;
  final double? showHeight;

  @override
  State<AnimatedOpacityWidget> createState() => _AnimatedOpacityWidgetState();
}

class _AnimatedOpacityWidgetState extends State<AnimatedOpacityWidget> {

  bool _isVisible = false;

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: Key(widget.keyName),
      onVisibilityChanged: (info) {
        if(info.visibleFraction > (widget.showHeight ?? 0.5)){
          setState(() {
            _isVisible = true;
          });
        }
      },
      child: AnimatedOpacity(
        opacity: (_isVisible)? 1 : 0,
        duration: Duration(milliseconds: 400),
        curve: Curves.easeOut,
        child: AnimatedSlide(
          offset: (_isVisible)? Offset.zero : Offset(0, 0.1),
          duration: Duration(milliseconds: 400),
          child: widget.child
        ),
      ),
    );
  }
}

class ParagrgaphWithTitle extends StatelessWidget {
  const ParagrgaphWithTitle({
    super.key,
    required this.title,
    this.text,
  });

  final String title;
  final String? text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
          ),
          SizedBox(height: 10),
          Text(text ?? ""),
        ],
      ),
    );
  }
}

class GreyBox extends StatelessWidget {

  final Widget? child;

  const GreyBox({
    super.key, this.child
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey[400],
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(
          color: Colors.black26,
          blurRadius: 6,
          offset: Offset(0, 2),
        )],
      ),
      child: child
    );
  }
}

class ImageWithGreyBox extends StatelessWidget {
  const ImageWithGreyBox({
    super.key,
    required this.title,
    this.imagePath,
    this.imageWidth,
    this.imageHeight
  });

  final String title;
  final String? imagePath;
  final double? imageWidth, imageHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image(
            image: AssetImage(imagePath ?? "assets/images/guru/unavailable.png"),
            width: imageWidth ?? 200,
            height: imageHeight ?? 125,
          ),
        ),
        SizedBox(height: 10),
        GreyBox(
          child: Text(
            title,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        )
      ],
    );
  }
}