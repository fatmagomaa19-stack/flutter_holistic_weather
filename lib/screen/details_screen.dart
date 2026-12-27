import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/model/weather_model.dart';

class DetailsScreen extends StatelessWidget {
  WeatherModel details;
  DetailsScreen({super.key,required this.details});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        centerTitle: true,
        title: Text("Details Page"),
      ),
      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: .circular(30)),
          child: Container(
            width: 400,
            height: 300,
            child: Column(
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                CircleAvatar(child: Image.network(details.weatherImageUrl,errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),)),
                SizedBox(height: 5,),
                Text(details.name,style: TextStyle(fontWeight: .bold,color: Colors.black),),
                 SizedBox(height: 5,),
                 Text("Weather : ${details.weatherCondition}",style: TextStyle(color: Colors.grey.shade700),),
                 SizedBox(height: 5,),
                 Text("Temperature : ${details.tempreature}C",style: TextStyle(color: Colors.grey.shade700),)
              ],
            ),
          ),
        ),
      ),
    );
  }
}