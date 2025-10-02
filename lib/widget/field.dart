import 'package:flutter/material.dart';

class CustomOtpWidget extends StatefulWidget { //this is the widget class  it is un mutable
  final TextEditingController controller; 
  final int length;
  final double boxWidth;
  final double boxHeight;
  // final double spacing;
  final MainAxisAlignment alignment;

  const CustomOtpWidget({
    super.key,
    required this.controller,
    this.length = 4,
    this.boxWidth = 50,
    this.boxHeight = 50,
    // this.spacing = 0,
    this.alignment = MainAxisAlignment.center,
  });

  @override
  State<CustomOtpWidget> createState() => _CustomOtpWidgetState();
}

class _CustomOtpWidgetState extends State<CustomOtpWidget> { // this is the state class it is mutable
  final FocusNode _hiddenFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() { //when ever user typr somrthing in the boxes it will run 
      setState(() {}); // it creates the new otp boxes  when text changes
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(_hiddenFocusNode); // when the user press the boxes it open the key board and input goes into the hidden text field 
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Column(
            children: [
              SizedBox( // we have created hidden text field here 
                height: 0,
                width: 0,
                child: TextField(
                  controller: widget.controller, /// if we want  you to access any property of the StatefulWidget we will use ' widget.'
                  focusNode: _hiddenFocusNode,
                  keyboardType: TextInputType.number,
                  maxLength: widget.length,
                  style: const TextStyle(color: Colors.transparent),
                  cursorColor: Colors.transparent,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    //counterText: '', // this is used to display the text type in the field below the text field
                  ),
                ),
              ),
          
              
              Row(
                mainAxisAlignment: widget.alignment,
                children: List.generate(widget.length, (index) {
                  String digit = widget.controller.text.length > index
                      ? widget.controller.text[index]
                      : '';
                  return Container(
                    width: widget.boxWidth,
                    height: widget.boxHeight,
                    margin: EdgeInsets.symmetric(horizontal:8 ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color.fromARGB(123, 84, 83, 83), width: 2),
                      borderRadius: BorderRadius.circular(8),
                     
                    ),
                    child: Text(
                      digit,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
