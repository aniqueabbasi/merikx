import 'dart:convert';
import 'dart:io';
import 'package:my_app/widget/Roundedbutton.dart';
import 'package:my_app/widget/field.dart';
import 'package:otp_text_field_v2/otp_text_field_v2.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/models.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:flutter/material.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart' hide FieldStyle;

class Otp extends StatefulWidget {
  final String email; //getting previous email data to this variable
  const Otp({super.key, required this.email});

  @override
  State<Otp> createState() => _OtpState();
}

class _OtpState extends State<Otp> {
  final TextEditingController otpController = TextEditingController();
  // String Otpcode = ""; //globbaly acces krna ka liya
  // void verifyOTP() {         // we have created the function with the name of OTPcode so that we can access all the otp controllers to this one function
  //   Otpcode =
  //       OTP1controlelr.text +
  //       Otp2controlelr.text +
  //       Otp3controlelr.text +
  //       Otp4controlelr.text;
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 149, 41, 249),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 70),
              Container(
                width: 500,
                height: 900,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 110),
                    const Text(
                      'Klik Create',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      
                      ),
                    ),
                    const Text(
                      'Pitch to Patnership',
                      style: TextStyle(fontSize: 10),
                    ),
                    SizedBox(height: 10,),
                    const Text(
                      'Confirm Your Email',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'we have sent a 4-digit verification code to',
                      style: TextStyle(fontSize: 15),
                    ),
                    const Text(
                      ' testing @gmail.com',
                      style: TextStyle(
                        fontSize: 15,
                        // fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(height: 60),
                    Center(
                      child: CustomOtpWidget(
                        controller: otpController,
                        length: 4,
                        alignment: MainAxisAlignment. spaceEvenly,
                        boxWidth: 60,
                        boxHeight: 60,
                       
                      ),
                    ),
                    SizedBox(height: 60),
                    Roundedbutton(
                      btnName: '      Verify and Create Account        ',
                      textStyle: TextStyle(color: Colors.white),

                      callback: () async {
                        // verifyOTP();
                        //String otp=otpController.toString();
                        ModelName1 m3 = ModelName1();
                        final response = await m3.verifyOTP(
                          widget.email,
                           otpController.text, 
                        );
                        

                        /// we have call the above function verify otp here to get the details of otp

                        print("API Response Status: ${response.statusCode}");
                      },
                    ),
                    const Text(
                      '          Verify and Create Account         ',
                      style: TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 40),
                    const Text("Resend OTP in 0s"),
                    //////////////////////////////////////  Text button  /////////////////////////////////////////////////////////////
                    TextButton(
                      onPressed: () async {
                        ModelName1 m3 = ModelName1();

                        final response = await m3.resendotp(
                          widget.email,
                        ); // pass email here

                        print("API Response Status: ${response.statusCode}");
                        print("TextButton pressed!");
                      },
                      child: const Text(
                        "Resend OTP",
                        style: TextStyle(
                          color: Color.fromARGB(255, 151, 9, 176),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
