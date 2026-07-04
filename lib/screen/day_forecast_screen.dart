import 'package:action_slider/action_slider.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:core';
import 'package:weather_app/constant/utils.dart';
import 'package:weather_app/data/api/api_helper.dart';
import 'package:weather_app/model/weather_dart_model.dart';
import 'package:weather_app/screen/forecast_details_screen.dart';
import 'package:weather_app/widgets/my_icon_button.dart';

class DayForecastScreen extends StatefulWidget {
  final String location;

  DayForecastScreen({super.key, required this.location});

  @override
  State<DayForecastScreen> createState() => _DayForecastScreenState();
}

class _DayForecastScreenState extends State<DayForecastScreen> {
  late Future<weatherData> _forecastData;
  @override
  void initState() {
    super.initState();
    _forecastData = ApiHelper.fetchWeatherForecast(location: widget.location);
  }

  MediaQueryData? mqData;
  @override
  Widget build(BuildContext context) {
    mqData = MediaQuery.of(context);
    return Scaffold(
      ///-------------------App Bar----------------------///
      backgroundColor: Colors.white,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade300, Colors.orange.shade200],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
        toolbarHeight: 80,
        leading: Padding(
          padding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 6),
          child: MyIconButton(
            buttonIcon: Icons.backspace_outlined,
            buttonColor: Colors.blue.shade200,
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Image.asset("lib/assets/W.icon/cloud weather.png"),
          ),
        ],
      ),

      ///-----------------Body------------------///
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade200, Colors.blue.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder<weatherData>(
          future: _forecastData,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (snapshot.hasData) {
              List<Forecastday> ForecastDays =
                  snapshot.data!.forecast!.forecastday!;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8,
                      ),
                      child: Text("3 Day's Forecast", style: myTextStyle25()),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: ForecastDays.length,
                      itemBuilder: (context, index) {
                        /// here we write code to format data, like ,today , Tomorrow-----
                        var day = ForecastDays[index];
                        DateTime parsedDate = DateTime.parse(day.date ?? "");
                        DateTime now = DateTime.now();
                        DateTime tomorrow = now.add(const Duration(days: 1));
                        String formattedDate;
                        if (parsedDate.year == now.year &&
                            parsedDate.month == now.month &&
                            parsedDate.day == now.day) {
                          formattedDate = "Today";
                        } else if (parsedDate.year == tomorrow.year &&
                            parsedDate.month == tomorrow.month &&
                            parsedDate.day == tomorrow.day) {
                          formattedDate = "Tomorrow";
                        } else {
                          formattedDate = DateFormat(
                            "d MMM",
                          ).format(parsedDate);
                        }

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Container(
                            decoration: BoxDecoration(color: Colors.white38),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                                horizontal: 12,
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      /// Date
                                      SizedBox(
                                        width: 90,
                                        child: Text(
                                          formattedDate,
                                          style: myTextStyle18(
                                            fontColor: Colors.black87,
                                          ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Image.network(
                                              "https:${day.day?.condition?.icon}",
                                              height: 50,
                                            ),
                                            Text(
                                              day!.day!.condition!.text!
                                                  .split("")
                                                  .take(20)
                                                  .join(""),
                                              style: myTextStyle18(),
                                            ),
                                          ],
                                        ),
                                      ),

                                      /// Avg temp---
                                      Container(
                                        height: mqData!.size.width * 0.16,
                                        width: mqData!.size.width * .19,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            bottomRight: Radius.circular(5),
                                            topLeft: Radius.circular(5),
                                            bottomLeft: Radius.circular(21),
                                            topRight: Radius.circular(21),
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${day.day!.avgtempC}°",
                                            style: myTextStyle32(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      /// min temp---
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            width: 2,
                                            color: Colors.orange,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.lightBlue.shade200,
                                              Colors.white,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0,
                                            vertical: 8,
                                          ),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/minremp.png",
                                                height: 40,
                                              ),
                                              Text(
                                                "Min Temp",
                                                style: myTextStyle12(),
                                              ),
                                              Text(
                                                "${day.day!.mintempC}°C",
                                                style: myTextStyle15(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      /// max temp---
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            width: 2,
                                            color: Colors.blue,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.orange.shade200,
                                              Colors.white,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0,
                                            vertical: 8,
                                          ),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/maxtemp.png",
                                                height: 40,
                                              ),
                                              Text(
                                                "Max Temp",
                                                style: myTextStyle12(),
                                              ),
                                              Text(
                                                "${day.day!.maxtempC}°C",
                                                style: myTextStyle15(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      /// humidity---
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            width: 2,
                                            color: Colors.black,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.greenAccent.shade200,
                                              Colors.white,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0,
                                            vertical: 8,
                                          ),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/humidity.png",
                                                height: 40,
                                              ),
                                              Text(
                                                "Humidity",
                                                style: myTextStyle12(),
                                              ),
                                              Text(
                                                "${day.day!.avghumidity}%",
                                                style: myTextStyle15(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),

                                      /// wind---
                                      Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            width: 2,
                                            color: Colors.indigoAccent,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.redAccent.shade100,
                                              Colors.white,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 4.0,
                                            vertical: 8,
                                          ),
                                          child: Column(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/wind.png",
                                                height: 40,
                                              ),
                                              Text(
                                                "Max Wind",
                                                style: myTextStyle12(),
                                              ),
                                              Text(
                                                "${day.day!.maxwindKph}Kph",
                                                style: myTextStyle15(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),

                                  /// here we show rain possible %
                                  Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        width: 2,
                                        color: const Color.fromARGB(
                                          255,
                                          118,
                                          96,
                                          96,
                                        ),
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: ListTile(
                                      title: Text(
                                        "Rain",
                                        style: myTextStyle18(),
                                      ),
                                      leading: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white60,
                                          borderRadius: BorderRadius.circular(
                                            100,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset(
                                            "lib/assets/W.icon/rainy-day.png",
                                          ),
                                        ),
                                      ),
                                      subtitle: Text(
                                        "Daily chance of rain",
                                        style: myTextStyle15(),
                                      ),
                                      trailing: Text(
                                        "${day.day!.dailyChanceOfRain}%",
                                        style: myTextStyle18(),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 8),

                                  /// view All Button
                                  ActionSlider.standard(
                                    width: mqData!.size.width * 0.9,
                                    height: mqData!.size.height * 0.06,
                                    rolling: true,
                                    icon: Icon(
                                      Icons.navigate_next_rounded,
                                      size: 40,
                                      color: Colors.white70,
                                    ),
                                    toggleColor: Colors.blue.shade800,

                                    backgroundColor: const Color.fromARGB(
                                      255,
                                      196,
                                      255,
                                      249,
                                    ),
                                    successIcon: Icon(Icons.verified_user),
                                    child: Text(
                                      'Slide to View Details',
                                      style: myTextStyle15(),
                                    ),
                                    action: (controller) async {
                                      controller.loading();
                                      await Future.delayed(
                                        const Duration(seconds: 1),
                                      );
                                      controller.success();

                                      /// After Navigation Show Forrecast Details Screen

                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ForecastDetailsScreen(
                                                location: widget.location,
                                                date: formattedDate,
                                                avgtemp: day.day!.avgtempC
                                                    .toString(),
                                                humidity: day.day!.avghumidity,
                                                maxTemp: day.day!.maxtempC,
                                                minTemp: day.day!.mintempC,
                                                maxWind: day.day!.maxwindKph,
                                                visual: day.day!.avgvisKm,
                                                moonRiseTime:
                                                    day.astro!.moonrise,
                                                moonSetTime: day.astro!.moonset,
                                                sunSetTime: day.astro!.sunset,
                                                sunRiseTime: day.astro!.sunrise,
                                                index: index,
                                                rainchance:
                                                    day.day!.dailyChanceOfRain,
                                                snowchance:
                                                    day.day!.dailyChanceOfSnow,
                                                totalSnow: day.day!.totalsnowCm,
                                                uvindex: day.day!.uv,
                                                avgVis: day.day!.avgvisKm,
                                              ),
                                        ),
                                      );

                                      setState(() {
                                        /// only this line add
                                        controller.reset();
                                      });
                                    },
                                  ),
                                  SizedBox(height: 8),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            } else {
              return Center(
                child: Text("No Data available", style: myTextStyle22()),
              );
            }
          },
        ),
      ),
    );
  }
}
