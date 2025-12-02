import 'package:flutter/cupertino.dart';

class AuthProvider extends ChangeNotifier {
  bool loggdIn = false;
  void login(String email , String password){
    if(email== 'admin' && password =="12345"){
      loggdIn =true;
      notifyListeners();
    }
  }
}