import 'package:flutter/material.dart';
import 'package:real_project/Core/Resources/App_Field.dart';
class CustomPass extends StatefulWidget {
  const CustomPass({super.key , required this.hintText });
  final String hintText;

  @override
  State<CustomPass> createState() => _CustomPassState();
}

class _CustomPassState extends State<CustomPass> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return AppField(
      obsecureText: isHidden,
      hintText: widget.hintText,
      endIcon: InkWell(
        onTap: (){
          setState(() {
            isHidden =! isHidden;
          });
        },
          child: isHidden?
          Icon(Icons.visibility_off):Icon(Icons.visibility)),

    );
  }
}
