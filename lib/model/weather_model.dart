class Weathers{
  final List<WeatherModel> weather;

  Weathers({required this.weather});
   factory Weathers.fromJsone(Map json){
    final templist=json["country"].map<WeatherModel>(
      (item){
        return WeatherModel(id: item["id"], name: item["name"], tempreature: item["tempreature"], weatherImageUrl: item["weatherImageUrl"], countryImageUrl: item["countryImageUrl"], weatherCondition: item["weatherCondition"]);
      }
    ).toList();
    return Weathers(weather: templist);
   }
}
class WeatherModel {
  final int id;
  final String name;
  final String tempreature;
  final String weatherImageUrl;
  final String countryImageUrl;
  final String weatherCondition;

  WeatherModel({required this.id, required this.name, required this.tempreature, required this.weatherImageUrl, required this.countryImageUrl, required this.weatherCondition});
}