import 'package:flutter/cupertino.dart';
import 'package:mustafa_api/models/user.dart';

class UserTokenProvider extends ChangeNotifier{
  UserModel? _userModel;
  String? _token;

  //Set User
  void setUser(UserModel model){
    _userModel = model;
    notifyListeners();
  }
  //Set Token
  void setToken(String value){
    _token = value;
    notifyListeners();
  }
  ///Get User
  UserModel? getUser() => _userModel;
  ///Get Token
  String? getToken() => _token;

}