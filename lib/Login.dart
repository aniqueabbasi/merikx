import 'dart:convert';
  import 'globals.dart' as globals;


import 'package:flutter/material.dart';
import 'package:my_app/HomeScreen.dart';
import 'package:my_app/home_page.dart';
import 'package:my_app/models.dart';
import 'package:my_app/widget/Roundedbutton.dart';
import 'package:my_app/widget/textWidget.dart';
 

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool? isChecked = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 150),
              const Text(
                "Login",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                "Welcome back to the app",
                style: TextStyle(fontSize: 20, color: Colors.grey),
              ),
              const SizedBox(height: 30),
              const Text(
                'Email Address',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
              const SizedBox(height: 10),
              CustomTextField(
                controller: emailController,
                hintText: 'Enter your email Address',
                labelText: 'hello@example.com',
                icon: const Icon(Icons.email),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Password',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                  ),
                  TextButton(
                    onPressed: () {
                      print("Forgot Password clicked");
                    },
                    child: const Text(
                      'Forget password?',
                      textAlign: TextAlign.end,
                      style: TextStyle(fontSize: 16, color: Colors.orange),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              CustomTextField(
                controller: passwordController,
                hintText: 'Enter your Password',
                labelText: 'Password',
                icon: const Icon(Icons.remove_red_eye),
                obscureText: true,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Checkbox(
                    value: isChecked,
                    onChanged: (newBool) {
                      setState(() {
                        isChecked = newBool;
                      });
                    },
                  ),
                  const Text('Keep me Signed in'),
                ],
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: 350,
                height: 48,
                child: Roundedbutton(
                  btnName: 'Login',
                  textStyle: const TextStyle(color: Colors.white),
                  backgroundColor: const Color.fromARGB(255, 149, 41, 249),
                  callback: () async {

                    ModelName1 m4 =ModelName1(
                      username: emailController.text,
                      password: passwordController.text

                    );
                    final response = await m4.LoginAPi( m4.username!, m4.password!);
                             
                        print("API Response Status: ${response.statusCode}");
                         print("API Response Body: ${response.body}");

                         
                         if(response.statusCode==200){
                          final data = jsonDecode(response.body);
                          print(data); 
                                 globals.token = data['token'];
                                 print('Token saved: ${globals.token}');
                          

                         }



                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 25),
              const Center(
                child: Text(
                  '_________________  or Sign in with  _______________________',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: 350,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/Images/google.png',
                      height: 24,
                        width: 24,
                      ),
                      
                      const SizedBox(width: 10),
                      const Text(
                        'Continue with Google',
                        style: TextStyle(
                          color: Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>   const HomePage()),
                    );
                  },
                  child: const Text(
                    'Create an account',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.orange, fontSize: 25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
