import 'package:flutter/material.dart';
import 'package:flutter_holistic_weather/model/weather_model.dart';
import 'package:flutter_holistic_weather/screen/details_screen.dart';

class WeatherItem extends StatelessWidget {
  WeatherModel item;
  WeatherItem({super.key,required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: .circular(20)),
      child: GestureDetector(
        onTap: (){
          Navigator.push(context,MaterialPageRoute(builder: (context)=>DetailsScreen(details: item,)));
        },
        child: ListTile(
          leading: CircleAvatar(child: Image.network(item.countryImageUrl,errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),),),
          title:Text(item.name,style: TextStyle(color: Colors.black),) ,
          subtitle: Text("${item.tempreature} C"),
        ),
      ),
    );
  }
}