import 'package:flutter/material.dart';

class Roundedbutton extends StatelessWidget {
  final String btnName;
  final Color? backgroundColor;
  final TextStyle? textStyle;
  final VoidCallback? callback;

  Roundedbutton({
    required this.btnName,
    this.backgroundColor,
    this.textStyle,
    this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: callback,
      child: Text(btnName, style: textStyle),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 15,horizontal: 35),
        backgroundColor:  const Color.fromARGB(255, 149, 41, 249),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    );
    






  }
}

