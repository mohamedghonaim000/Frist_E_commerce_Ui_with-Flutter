import 'package:flutter/material.dart';

class MySwitch extends StatefulWidget {
  const MySwitch({super.key});

  @override
  State<MySwitch> createState() => _MySwitchState();
}

class _MySwitchState extends State<MySwitch> {
  bool isClicked = true;

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isClicked,
      onChanged: (value) {
        setState(() {
          isClicked = value;
        });
      },
      activeColor: Colors.white,
      activeTrackColor: Color(0xffFF5E00),
      inactiveThumbColor: Colors.white,
      inactiveTrackColor: Colors.grey,
    );
  }
}
