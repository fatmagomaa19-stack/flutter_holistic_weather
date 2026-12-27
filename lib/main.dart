import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/provider/auth_provider.dart';
import 'package:flutter_holistic_weather/provider/weather_provider.dart';
import 'package:flutter_holistic_weather/screen/signup_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => WeatherProvider(),)
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home:SignupScreen()
      ),
    );
  }
}

