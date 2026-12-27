import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/model/weather_model.dart';
import 'package:flutter_holistic_weather/service/weather_service.dart';

class WeatherProvider extends ChangeNotifier{
  Weathers? weather;
  Future<void>getdatapro()async{
    weather=await WeatherService.getdata();
    notifyListeners();
  }
}