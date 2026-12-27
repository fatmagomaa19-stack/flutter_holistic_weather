import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/model/auth_model.dart';
import 'package:flutter_holistic_weather/service/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? auth;
  Future<bool>loginpro({required String email,required String password})async{
    final response=await AuthService.login(email: email, password: password);
    auth=response;
    return response.status;
  }
  Future<bool>registerpro({required String name,required String email,required String phone,required String password}) async{
    final response=await AuthService.register(name: name, email: email, phone: phone, password: password);
        auth=response;
    return response.status;
  }
}