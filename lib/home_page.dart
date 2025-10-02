import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:my_app/models.dart';
import 'package:my_app/otp.dart';
import 'package:my_app/widget/Roundedbutton.dart';
import 'package:my_app/widget/textWidget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController usernamecontroller = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phonenoController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? _selectedRoles;
  final List<String> roles = ['digital creator', 'Bussiness', ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     const Center(
                      child: Column(
                        children: [
                          SizedBox(height: 20,),
                          Text(
                            'Klik Creates',
                            style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w700,

                            ),
                          ),
                          Text(
                            'Create an account',
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Create account for exploring news',
                            style: TextStyle(color: Colors.black54),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                     const Text('User Name',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    CustomTextField(
                      controller: usernamecontroller,
                        hintText: 'Enter your User name',
                        labelText: 'Username',
                        icon: const Icon(Icons.person_outline),
                       
                      ),
                    
                    const SizedBox(height: 16),

                     const Text('First Name',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                     CustomTextField(
                      controller: firstNameController,
                        hintText: 'Enter your First name',
                        labelText: 'First',
                        icon: const Icon(Icons.person_outline),
                       
                      ),
                    const SizedBox(height: 16),

                     const Text('Last Name',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    CustomTextField(
                      controller: lastNameController,
                        hintText: 'Enter your Lsst name',
                        labelText: 'Last Name',
                        icon: const Icon(Icons.person_outline),
                       
                      ),
                    const SizedBox(height: 16),

                     const Text('Email Address',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                     CustomTextField(
                      controller: emailController,
                        hintText: 'Enter your email Address',
                        labelText: 'Email',
                        icon: const Icon(Icons.email),
                       
                      ),
                    const SizedBox(height: 16),

                     const Text('Phone Number',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                     CustomTextField(
                      controller: phonenoController,
                        hintText: 'Enter your Phone Number',
                        labelText: 'Phone Number',
                        icon: const Icon(Icons.person_outline),
                       
                      ),
                    const SizedBox(height: 16),

                     const Text('Password',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                     CustomTextField(
                      controller: passwordController,
                        hintText: 'Enter your Password',
                        labelText: 'Password',
                        icon: const Icon(Icons.person_outline),
                       
                      ),
                    const SizedBox(height: 16),

                    const Text('Select Role',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    //////////////
                    DropdownButtonFormField<String>(
                      value: _selectedRoles,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      hint: const Text('Select Role'),
                      items: roles.map((role) {
                        return DropdownMenuItem(
                          value: role,
                          child: Text(role),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedRoles = value;
                        });
                      },
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: Roundedbutton(
                        btnName: 'Sign Up',

                      textStyle: TextStyle(color: Colors.white),
                        callback: () async{



                        
                       ModelName1 m1= ModelName1(
                            firstname: firstNameController.text,
                            username: usernamecontroller.text,
                            lastname: lastNameController.text,
                            password: passwordController.text,
                            phoneNumber: phonenoController.text,
                            email: emailController.text,
                            roles: [_selectedRoles!], );
                        final response = await m1.postDataToApi();      //////////api calling 
                        print("API Response Status: ${response.statusCode}");
                         print("API Response Body: ${response.body}");
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>  Otp(email:emailController.text)),
                          );
                        },
                        
                       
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
