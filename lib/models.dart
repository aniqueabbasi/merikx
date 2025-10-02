import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ModelName1 {
  String? firstname;
  String? lastname;
  String? username;
  String? password;
  String? phoneNumber;
  String? email;
  List<String>? roles; 
    String? otp;


  

  ModelName1({
     this.firstname,
     this.lastname,
     this.username,
     this.password,
     this.phoneNumber,
     this.email,
     this.roles,
   
  });

  Map<String, dynamic> toJson() {
       return {
      'firstname': firstname,
      'lastname': lastname,
      'username': username,
      'password': password,
      'phoneNumber': phoneNumber,
      'email': email,
      'roles': roles,    
    };
  }

   //////////////////////// craete user account api calling ////////////////////////////////

  Future<http.Response> postDataToApi( ) async {
    
    final Uri uri = Uri.parse('http://52.146.11.231:5000/api/Users');
    
  
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(toJson()),
    );

    print('API Response: ${response.body}');
    return response;

    
  }








  //////////////////////////////////////////////////////   otp model          ///////////////////////////////////////  
  Future<http.Response> verifyOTP(String email,String otp ) async {
    final Uri uri = Uri.parse('http://52.146.11.231:5000/api/Users/verify-otp');
  
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(toJsonOtp(email,otp)),
    );

    print('API Response: ${response.body}');
    return response;
  }
    Map<String, dynamic> toJsonOtp(String email, String otp) {
    return {
      'otp': otp,
      'email': email,
    };
  }
//////////////verify ////////////////////////////
Future<http.Response> resendotp(String email) async {
  final body = jsonEncode({'Email': email});
 final queryparm ={                 ///we  have added queryparam bcz of the APi body 
   'email' : email,                 //////////'key. : value,
 };
  final uri = Uri.parse('http://52.146.11.231:5000/api/Users/resend-otp');
  final newUri = uri.replace(queryParameters:queryparm);



  var response = await http.post(
    newUri,
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
  );
  print('API Response: ${response.body}');
  return response;
}




//////////////////////////////////////////////////////Login Api/////////////////////////////

Future<http.Response> LoginAPi( String username, String password) async {
    
    final Uri uri = Uri.parse('http://52.146.11.231:5000/api/AuthForward/login');
    
  
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode({
      'username':username,
         'password': password

      }),
    );
    print('API Response: ${response.body}');
    return response;
  }
}

