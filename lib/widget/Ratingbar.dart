import 'package:flutter/material.dart';

class Ratingbar extends StatelessWidget {
final int value;
final double percentage;


 Ratingbar({

  required this.percentage,
  required this.value,
 });


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
          Text(value.toString(),style: TextStyle(
          fontSize: 16,
        ),),
        SizedBox(
          width: 200,
          child: LinearProgressIndicator(
            value: percentage,
            color: Colors.amber,
            backgroundColor: Colors.grey[300],
            minHeight: 6,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}