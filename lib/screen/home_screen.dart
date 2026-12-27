import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/provider/weather_provider.dart';
import 'package:flutter_holistic_weather/widget/weather_item.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final providerobj=context.read<WeatherProvider>();
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: Text("Home Page"),
      ),
      body: Consumer<WeatherProvider>(builder: (context, value, child) {
        final data=providerobj.weather?.weather;
        if(data==null){
          value.getdatapro();
          return Center(child: CircularProgressIndicator());
        }
        else{
          return ListView.builder(itemBuilder: (context, index) {
            return WeatherItem(item: data[index]);
          },
          itemCount: data.length,
          );
        }
      },),
    );
  }
}