import 'package:flutter/material.dart';

class Message extends StatelessWidget {
  const Message({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: const Center(
        child: Text(
          'Message Screen',
          style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

