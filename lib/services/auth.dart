import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mustafa_api/models/login.dart';
import 'package:mustafa_api/models/register.dart';
import 'package:mustafa_api/models/user.dart';

class AuthService{
  String baseUrl = "https://todo-nu-plum-19.vercel.app/";
  ///Register User
  Future<RegisterModel> registerUser({
    required String name,
    required String email,
    required String password,
})async{
    try{
      http.Response res = await http.post(
        Uri.parse('$baseUrl/users/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
        }),
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return RegisterModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to register user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Login User
  Future<LoginModel> loginUser({
    required String email,
    required String password,
  })async{
    try{
      http.Response res = await http.post(
        Uri.parse('$baseUrl/users/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return LoginModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to login user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Get Profile
  Future<UserModel> getProfile({
    required String token
  })async{
    try{
      http.Response res = await http.get(
        Uri.parse('$baseUrl/users/profile'),
        headers: {'Authorization':  token},
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return UserModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to get user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
  ///Update Profile
  Future<UserModel> updateProfile({
    required String token,
    required String name,
  })async{
    try{
      http.Response res = await http.put(
        Uri.parse('$baseUrl/users/profile'),
        headers: {'Authorization':  token,'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
        }),
      );
      if(res.statusCode == 200 || res.statusCode == 201){
        return UserModel.fromJson(jsonDecode(res.body));
      }
      else{
        throw Exception('Failed to update user');
      }

    }catch(e){
      throw Exception(e.toString());
    }
  }
}