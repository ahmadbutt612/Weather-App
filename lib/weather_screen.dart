import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:weather_app/additional_info_card.dart';
import 'package:weather_app/hourly_card.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class WeatherScreen extends StatefulWidget {
  final String city;

  const WeatherScreen({
    super.key,
    required this.city,
  });

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  String country= "Pakistan";
  String cityName="Lahore";
  String currentTemperature="Loading Data";
  double humidity=0;
  double windSpeed=0;
  double pressure=0;
  String weather="Clear";
  bool day=true;
  bool loading=true;
  List<String> time=[];
  List<String> weatherForecast=[];
  List<String> forecastTemp=[];
  List<bool> dayz=[];

  
  
  @override
  void initState() {
    super.initState();
    cityName = widget.city;
    try
    {
      getCurrentWeather();
    }catch(e)
    {
      return;
    }
  }


  Future<Map<String, dynamic>> getCurrentWeather() async {
    try
    {
      loading=true;
      final key = dotenv.env['OPEN_WEATHER_MAP_API_KEY'];
      final res = await http.get(
        Uri.parse(
          'http://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$key',
        ),
      );
      final data=jsonDecode(res.body);
      if(data["cod"]!="200")
      {
        if(!mounted)
        {
          return <String, dynamic>{};
        }
        Navigator.pop(context);
      }
      setState(() {
        currentTemperature="${(data["list"][0]["main"]["temp"]-273.15).toStringAsFixed(2)} °C";
        humidity=data["list"][0]["main"]["humidity"].toDouble();
        windSpeed=data["list"][0]["wind"]["speed"].toDouble();
        pressure=data["list"][0]["main"]["pressure"].toDouble();
        weather=data["list"][0]["weather"][0]["main"];
        day=data["list"][0]["weather"][0]["icon"][2]!='n';
        time.clear();
        weatherForecast.clear();
        forecastTemp.clear();
        dayz.clear();
        for(int i=1;i<=8;i++)
        {
          time.add(data["list"][i]["dt_txt"]);
          weatherForecast.add(data["list"][i]["weather"][0]["main"]);
          forecastTemp.add("${(data["list"][i]["main"]["temp"]-273.15).toStringAsFixed(2)} °C");
          dayz.add(data["list"][i]["weather"][0]["icon"][2]!='n');
        }
        loading=false;
      },);
      return data;
    }catch(e)
    {
      throw e.toString();
    }
  }

  IconData setIcon(String w, bool d)
  {
    if(w=="Atmosphere")
    {
      return Icons.smoke_free;
    }
    else if(w=="Clear")
    {
      if(d)
      {
        return Icons.sunny;
      }
      else
      {
        return Icons.nightlight;
      }
    }
    else if(w=="Extreme" || w=="Thunderstorm")
    {
      return Icons.storm;
    }
    else if(w=="Rain")
    {
      return Icons.thunderstorm;
    }
    else if(w=="Snow")
    {
      return Icons.snowing;
    }
    else
    {
      return Icons.cloud;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orientation=MediaQuery.of(context).orientation;
    final size=MediaQuery.sizeOf(context);
    final double widthFactor=size.width/411.42857142857144;
    final double heightFactor=size.height/891.4285714285714;
    //final double diagonalLength = sqrt(pow(size.width, 2) + pow(size.height, 2));
    //final double widthFactor=diagonalLength/981.7934443389499;
    //double overallFactor=size.
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                try
                {
                  getCurrentWeather();
                }catch(e)
                {
                  return;
                }
              });
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: loading==true? Center(
        child: SizedBox(
          width: 30*widthFactor,
          height: 30*heightFactor,
          child: CircularProgressIndicator(
            color: const Color.fromARGB(199, 46, 45, 45),
          ),
        ),
      ) : Padding(
        padding: EdgeInsets.fromLTRB(12*widthFactor, 12*heightFactor, 12*widthFactor, 12*heightFactor),
        child: SingleChildScrollView(
          child: Column(
            children: [
              //City Name Text
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  cityName,
                  style: TextStyle(fontSize: 36*widthFactor, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 10*heightFactor),
              //Main Card
              SizedBox(
                width: double.infinity,
                child: Card(
                  color: const Color.fromARGB(199, 46, 45, 45),
                  elevation: 30,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20*widthFactor),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20*widthFactor),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10*widthFactor, sigmaY: 10*heightFactor),
                      child: Padding(
                        padding: EdgeInsets.all(20*widthFactor),
                        child: Column(
                          children: [
                            Text(
                              currentTemperature,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 32*widthFactor,
                              ),
                            ),
                            SizedBox(height: 12*heightFactor),
                            Icon(setIcon(weather, day), size: 64*widthFactor),
                            SizedBox(height: 16*heightFactor),
                            Text(weather, style: TextStyle(fontSize: 20*widthFactor)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 25*heightFactor),
              //Weather Forecast Text
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Weather Forecast",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24*widthFactor),
                ),
              ),
              SizedBox(height: 12*heightFactor),
              //Weather Foreacasts Cards
              ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: orientation==Orientation.portrait? 120*heightFactor:180*heightFactor,
                  maxHeight: orientation==Orientation.portrait? 120:180,
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: 8,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    return HourlyCard(
                      icon: setIcon(weatherForecast[index], dayz[index]),
                      str: time[index].substring(11, 16),
                      val: forecastTemp[index],
                    );
                  }
                ),
              ),
              // const SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     spacing: 5,
              //     children: [
              //       HourlyCard(
              //         str: "09:00",
              //         icon: Icons.cloud,
              //         val: "14.57 °C",
              //       ),
              //       HourlyCard(str: "10:00", icon: Icons.cloud, val: "13.2 °C"),
              //       HourlyCard(str: "11:00", icon: Icons.cloud, val: "13.0 °C"),
              //       HourlyCard(
              //         str: "12:00",
              //         icon: Icons.sunny,
              //         val: "15.52 °C",
              //       ),
              //       HourlyCard(str: "13:00", icon: Icons.sunny, val: "16.5 °C"),
              //       HourlyCard(str: "14:00", icon: Icons.sunny, val: "16.7 °C"),
              //     ],
              //   ),
              // ),
              SizedBox(height: 25*heightFactor),
              //Additional Information Text
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Additional Information",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24*widthFactor),
                ),
              ),
              SizedBox(height: 12*heightFactor),
              //Additional Information Cards
              SizedBox(
                width: double.infinity,
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AdditionalInfoCard(
                        icon: Icons.water_drop,
                        str: "Humidity",
                        val: humidity.toString(),
                      ),
                      AdditionalInfoCard(
                        icon: Icons.air,
                        str: "Wind Speed",
                        val: windSpeed.toString(),
                      ),
                      AdditionalInfoCard(
                        icon: Icons.beach_access,
                        str: "Pressure",
                        val: pressure.toString(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
