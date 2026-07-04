import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/constant/utils.dart';
import 'package:weather_app/data/api/api_helper.dart';
import 'package:weather_app/model/weather_dart_model.dart';
import 'package:weather_app/screen/alert_Message_screen.dart';
import 'package:weather_app/screen/day_forecast_screen.dart';
import 'package:weather_app/screen/hourly_details_screen.dart';
import 'package:weather_app/widgets/my_astro_card.dart';
import 'package:weather_app/widgets/my_details_card.dart';
import 'package:weather_app/widgets/my_icon_button.dart';

class ForecastDetailsScreen extends StatefulWidget {
  /// here we create constructor
  dynamic location;
  dynamic date;
  dynamic avgtemp;
  dynamic minTemp;
  dynamic maxTemp;
  dynamic humidity;
  dynamic maxWind;
  dynamic visual;
  dynamic sunRiseTime;
  dynamic sunSetTime;
  dynamic moonRiseTime;
  dynamic moonSetTime;
  dynamic index;
  dynamic rainchance;
  dynamic snowchance;
  dynamic totalSnow;
  dynamic uvindex;
  dynamic avgVis;

  ForecastDetailsScreen({
    super.key,
    required this.location,
    required this.date,
    required this.avgtemp,
    required this.humidity,
    required this.maxTemp,
    required this.minTemp,
    required this.maxWind,
    required this.visual,
    required this.moonRiseTime,
    required this.moonSetTime,
    required this.sunRiseTime,
    required this.sunSetTime,
    required this.index,
    required this.rainchance,
    required this.snowchance,
    required this.totalSnow,
    required this.uvindex,
    required this.avgVis,
  });

  @override
  State<ForecastDetailsScreen> createState() => _ForecastDetailsScreenState();
}

class _ForecastDetailsScreenState extends State<ForecastDetailsScreen> {
  late Future<weatherData> _forcastWeather;

  @override
  void initState() {
    super.initState();
    _forcastWeather = ApiHelper.fetchWeatherForecast(location: widget.location);
  }

  MediaQueryData? mqData;
  @override
  Widget build(BuildContext context) {
    mqData = MediaQuery.of(context);
    return Scaffold(
      ///______________________________APPBAR__________________________///
      appBar: AppBar(
        toolbarHeight: mqData!.size.height * 0.08,
        centerTitle: true,
        title: Container(
          decoration: BoxDecoration(
            border: Border.all(width: 2, color: Colors.white60),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 6),
            child: Text(widget.date),
          ),
        ),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade200, Colors.blue.shade100],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8),
          child: MyIconButton(
            buttonIcon: Icons.backspace_outlined,
            buttonColor: Colors.orange.shade200,
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DayForecastScreen(location: widget.location),
                ),
              );
            },
          ),
        ),
        actions: [
          Image.asset("lib/assets/W.icon/cloudy.png"),
          SizedBox(width: 8),
        ],
      ),

      ///___________________________BODY___________________________///
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.orange.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: mqData!.size.width,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black87, blurRadius: 4),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 4,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "lib/assets/W.images/map.png",
                              height: 20,
                            ),
                            SizedBox(width: 6),
                            Text(widget.location),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            /// Avg temp
                            Text("${widget.avgtemp}°C", style: myTextStyle36()),
                            ElevatedButton(
                              /// when click to Alert Message button Navigator to Alert Message Screen
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AlertMessageScreen(
                                      location: widget.location,
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                side: BorderSide(
                                  width: 2,
                                  color: const Color.fromARGB(255, 32, 1, 87),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    "lib/assets/W.images/warning.png",
                                    height: 30,
                                  ),
                                  SizedBox(width: 6),
                                  Text("Alert Message", style: myTextStyle15()),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyDetailsCard(
                              imagepath: "lib/assets/W.images/minremp.png",
                              cardColor: Colors.blue.shade100,
                              title: "Min Temp",
                              value: "${widget.minTemp}°C",
                            ),
                            MyDetailsCard(
                              imagepath: "lib/assets/W.images/maxtemp.png",
                              cardColor: Colors.orange.shade100,
                              title: "Max Temp",
                              value: "${widget.minTemp}°C",
                            ),
                            MyDetailsCard(
                              imagepath: "lib/assets/W.images/humidity.png",
                              cardColor: Colors.greenAccent.shade100,
                              title: "Humidity",
                              value: "${widget.minTemp}%",
                            ),
                            MyDetailsCard(
                              imagepath: "lib/assets/W.images/wind.png",
                              cardColor: Colors.red.shade100,
                              title: "Max Wind",
                              value: "${widget.minTemp}Kph",
                            ),
                            MyDetailsCard(
                              imagepath: "lib/assets/W.images/eye.png",
                              cardColor: Colors.blue.shade100,
                              title: "Visual",
                              value: "${widget.minTemp}Km",
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),

              /// astro details show
              /// here  we call astro card
              /// Sun
              MyAstroCard(
                firstImage: "lib/assets/W.icon/sun.png",
                secondImage: "lib/assets/W.images/sunset-.png",
                startTitle: "Sunrise",
                endTitle: "Sunset",
                endTime: widget.sunSetTime,
                startTime: widget.sunRiseTime,
              ),
              SizedBox(height: 12),

              /// Moon
              MyAstroCard(
                startTitle: "Moonrise",
                endTitle: "Moonset",
                endTime: widget.moonSetTime,
                startTime: widget.moonRiseTime,
              ),
              SizedBox(height: 12),

              /// here we show some other data
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// Rain
                    MyDetailsCard(
                      imagepath: "lib/assets/W.icon/rainy-day.png",
                      title: "Rain",
                      value: "${widget.rainchance}%",
                      cardColor: Colors.blue.shade100,
                      borderColor: Colors.blue.shade100,
                    ),

                    /// Snow
                    MyDetailsCard(
                      imagepath: "lib/assets/W.icon/snow.png",
                      title: "Snow",
                      value: "${widget.snowchance}% ",
                      cardColor: Colors.blue.shade200,
                      borderColor: Colors.blue.shade200,
                    ),

                    /// Snow
                    MyDetailsCard(
                      imagepath: "lib/assets/W.icon/snow.png",
                      title: "Snow",
                      value:
                          "${widget.totalSnow.toString().split(".").take(1).join()}Cm ",
                      cardColor: Colors.blue.shade300,
                      borderColor: Colors.blue.shade300,
                    ),

                    /// uv index
                    MyDetailsCard(
                      imagepath: "lib/assets/W.icon/uv.png",
                      title: "Uv Index",
                      value: "${widget.uvindex}",
                      cardColor: Colors.blue.shade400,
                      borderColor: Colors.blue.shade400,
                    ),

                    /// avgvis
                    MyDetailsCard(
                      imagepath: "lib/assets/W.images/eye.png",
                      title: "Avg Vis",
                      value: "${widget.avgVis}km",
                      cardColor: Colors.blue.shade500,
                      borderColor: Colors.blue.shade500,
                    ),
                  ],
                ),
              ),

              /// here we show hourly data
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 8,
                ),
                child: Text(
                  "Hourly Forecast",
                  style: myTextStyle22(fontWeight: FontWeight.bold),
                ),
              ),

              FutureBuilder<weatherData>(
                future: _forcastWeather,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasData) {
                    final List<Hour> hourlyForecast =
                        snapshot
                            .data
                            ?.forecast
                            ?.forecastday?[widget.index]
                            .hour ??
                        [];
                    return SizedBox(
                      height: mqData!.size.height * 0.33,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: hourlyForecast.length,
                        itemBuilder: (context, index) {
                          final hourdata = hourlyForecast[index];
                          DateTime time = DateTime.parse(hourdata.time!);
                          String formattedTime = DateFormat(
                            "hh:mm a",
                          ).format(time);
                          return SizedBox(
                            width: mqData!.size.width * 0.5,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              child: Card(
                                color: Colors.blue.shade200,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: mqData!.size.width,
                                      height: mqData!.size.height * 0.05,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          width: 3,
                                          color: Colors.blue.shade800,
                                        ),
                                        color: Colors.white,
                                        borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(10),
                                          topLeft: Radius.circular(10),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(
                                          formattedTime,
                                          style: myTextStyle18(),
                                        ),
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 6,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "${hourdata.tempC}°",
                                                  style: myTextStyle25(
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Text(
                                                  "Feels like ${hourdata.feelslikeC}° ",
                                                  style: myTextStyle15(),
                                                ),
                                                Text(
                                                  "${hourdata.condition!.text}",
                                                  style: myTextStyle18(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Column(
                                            children: [
                                              Image.network(
                                                "https:${hourdata.condition!.icon}",
                                                fit: BoxFit.cover,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        /// humidity
                                        Column(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white38,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Image.asset(
                                                  "lib/assets/W.images/humidity.png",
                                                  height:
                                                      mqData!.size.height *
                                                      0.04,
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: Text(
                                                "${hourdata.humidity}%",
                                                style: myTextStyle15(),
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// pressure
                                        Column(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white38,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Image.asset(
                                                  "lib/assets/W.images/air.png",
                                                  height:
                                                      mqData!.size.height *
                                                      0.04,
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: Text(
                                                "${hourdata.pressureIn!.toString().split(".").take(1).join()} In",
                                                style: myTextStyle15(),
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// Chance of Rain
                                        Column(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white38,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Image.asset(
                                                  "lib/assets/W.icon/rainy-day.png",
                                                  height:
                                                      mqData!.size.height *
                                                      0.04,
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: Text(
                                                "${hourdata.chanceOfRain!}%",
                                                style: myTextStyle15(),
                                              ),
                                            ),
                                          ],
                                        ),

                                        /// chance of snow
                                        Column(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white38,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  4.0,
                                                ),
                                                child: Image.asset(
                                                  "lib/assets/W.icon/snow.png",
                                                  height:
                                                      mqData!.size.height *
                                                      0.04,
                                                ),
                                              ),
                                            ),

                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 4.0,
                                                  ),
                                              child: Text(
                                                "${hourdata.chanceOfSnow!}%",
                                                style: myTextStyle15(),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const Divider(
                                      height: 20,
                                      color: Colors.black45,
                                    ),

                                    /// view more button
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Text(
                                          "View Details",
                                          style: myTextStyle18(),
                                        ),
                                        SizedBox(
                                          height: mqData!.size.height * 0.05,
                                          width: mqData!.size.height * 0.05,
                                          child: MyIconButton(
                                            buttonColor: Colors.orange,
                                            iconColor: Colors.white,
                                            buttonIcon:
                                                Icons.navigate_next_rounded,
                                            onTap: () {
                                              /// Navigate to Hourly details screen
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      HourlyDetailsScreen(
                                                        temp: hourdata.tempC,
                                                        snowChance: hourdata
                                                            .chanceOfSnow,
                                                        snowCm: hourdata.snowCm,
                                                        cloud: hourdata.cloud,
                                                        windChill:
                                                            hourdata.windchillC,
                                                        feelLike:
                                                            hourdata.feelslikeC,
                                                        heatIndex:
                                                            hourdata.heatindexC,
                                                        visual: hourdata.visKm,
                                                        uv: hourdata.uv,
                                                        condition: hourdata
                                                            .condition!
                                                            .text,
                                                        wind: hourdata.windKph,
                                                        windDegree:
                                                            hourdata.windDegree,
                                                        rainChance: hourdata
                                                            .chanceOfRain,
                                                        humidity:
                                                            hourdata.humidity,
                                                        icon: hourdata
                                                            .condition!
                                                            .icon,
                                                        time: formattedTime,
                                                        location:
                                                            widget.location,
                                                        date: widget.date,
                                                      ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return Center(child: Text("No Data Found"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// this is my forecast details screen
