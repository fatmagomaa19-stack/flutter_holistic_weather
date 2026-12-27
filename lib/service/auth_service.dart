import 'package:dio/dio.dart';
import 'package:flutter_holistic_weather/model/auth_model.dart';

class AuthService {
  static Dio dio=Dio();
  static Future<AuthModel>login({required String email,required String password})async{
    try{
      Response response=await dio.post("https://elsewedyteam.runasp.net/api/Login/CheckUser",data: {
    "email":email,
    "password":password
      });
      return AuthModel.fromJsone(response.data);
    }
    on DioException catch(dioerror){
      throw Exception(dioerror.message);
    }
    catch(othererror){
      throw Exception(othererror.toString());
    }
  }
  static Future<AuthModel>register({required String name,required String email,required String phone,required String password}) async{
    try{
      Response response =await dio.post("https://elsewedyteam.runasp.net/api/Register/AddUser",data:{
        "name":name,
            "email":email,
            "phone":phone,
    "password":password
      });
      return AuthModel.fromJsone(response.data);
    }
      on DioException catch(dioerror){
      throw Exception(dioerror.message);
    }
    catch(othererror){
      throw Exception(othererror.toString());
    }
  }
}