import 'package:flutter/material.dart';

class CustomImages extends StatelessWidget {
 final String ImagePath;
 final String text;

  CustomImages({
  required this.ImagePath,
  required this.text,
});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          ImagePath,
         width: 60,
          height: 60,
        ),
         Text(
          text,
          style: const TextStyle(        
            fontSize:20,
),

         )
      ],
    );
  }
}