import 'package:dio/dio.dart';
import 'package:flutter_holistic_weather/model/weather_model.dart';

class WeatherService {
  static Dio dio=Dio();
  static Future<Weathers>getdata()async{
    try{
      Response response=await dio.get("https://iats.runasp.net/api/Country/GetCountries");
      return Weathers.fromJsone(response.data);
    }
   on DioException catch(dioerror){
    throw Exception(dioerror.message);
   }
   catch(othererror){
    throw Exception(othererror.toString());
   }
  }
}