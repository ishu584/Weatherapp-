import 'package:action_slider/action_slider.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weather_app/constant/utils.dart';
import 'package:weather_app/data/api/api_helper.dart';
import 'package:weather_app/model/weather_dart_model.dart';
import 'package:weather_app/screen/alert_Message_screen.dart';
import 'package:weather_app/screen/day_forecast_screen.dart';
import 'package:weather_app/screen/forecast_details_screen.dart';
import 'package:weather_app/widgets/my_details_card.dart';
import 'package:weather_app/widgets/my_icon_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController locationController = TextEditingController();

  Future<weatherData>? _currentWeather;
  String currentlocation = "";
  PermissionStatus? locationPermission;
  bool searchShow = false;

  @override
  void initState() {
    super.initState();
    _checkPermission();
    _getCurrentLocation();
  }

  /// here we create function for greating
  String getGreeting() {
    int hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return "Good Morning";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon";
    } else if (hour >= 17 && hour < 20) {
      return "Good Evening";
    } else {
      return "Good Night";
    }
  }

  /// here we create function for fetch user current location
  Future<void> _checkPermission() async {
    locationPermission = await Permission.location.request();
    if (locationPermission!.isGranted) {
      await _getCurrentLocation();
    } else if (locationPermission!.isPermanentlyDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Permission is permanently denied"),
          action: SnackBarAction(
            label: "Setting",
            onPressed: () async {
              await openAppSettings();
            },
          ),
        ),
      );
    } else if (locationPermission!.isDenied) {
      locationPermission = await Permission.location.request();
    }
  }

  /// here we fetch current location

  Future<void> _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      List<Placemark> placeMark = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      Placemark place = placeMark[0];

      String location = "${place.locality}";
      currentlocation = location;
      setState(() {
        _currentWeather = ApiHelper.fetchWeatherForecast(
          location: currentlocation,
        );
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Faield to get Locarion: $e")));
    }
  }

  MediaQueryData? mqData;

  @override
  Widget build(BuildContext context) {
    mqData = MediaQuery.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black12,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade100, Colors.blue.shade100],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset("lib/assets/W.images/map.png", height: 30),
                SizedBox(width: 10),
                Text(
                  currentlocation,
                  style: myTextStyle22(fontColor: Colors.black54),
                ),
              ],
            ),
            SizedBox(height: 4),

            /// here we show day status current we showing Good Morning
            Text(
              getGreeting(),
              style: myTextStyle28(
                fontFamily: "secondary",
                fontColor: Colors.black,
              ),
            ),
          ],
        ),
        toolbarHeight: mqData!.size.height * 0.1,
        actions: [
          searchShow
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 8,
                  ),
                  child: SizedBox(
                    height: 50,
                    width: 50,
                    child: MyIconButton(
                      buttonIcon: Icons.close_rounded,
                      buttonColor: Colors.blue.shade200,
                      iconSize: 35,
                      onTap: () {
                        setState(() {
                          searchShow = false;
                        });
                      },
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8.0,
                    horizontal: 8,
                  ),
                  child: SizedBox(
                    height: 50,
                    width: 50,
                    child: MyIconButton(
                      buttonIcon: Icons.search_outlined,
                      buttonColor: Colors.blue.shade300,
                      iconSize: 35,
                      onTap: () {
                        setState(() {
                          searchShow = true;
                        });
                      },
                    ),
                  ),
                ),
        ],
      ),
      backgroundColor: Colors.black12,

      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade100, Colors.blue.shade100],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                searchShow
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: locationController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.blue.shade200,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                            hintText: "Search Location",
                            hintStyle: myTextStyle18(fontColor: Colors.black45),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.orange,
                                  borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(16),
                                    topLeft: Radius.circular(8),
                                    bottomLeft: Radius.circular(16),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                                child: IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.search_outlined,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.blueAccent),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      )
                    : SizedBox(),
                _currentWeather == null
                    ? Center(child: CircularProgressIndicator())
                    : FutureBuilder<weatherData>(
                        future: _currentWeather,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return Center(child: CircularProgressIndicator());
                          } else if (snapshot.hasError) {
                            return Center(
                              child: Text("Error: ${snapshot.error}"),
                            );
                          } else if (snapshot.hasData) {
                            final currentWeatherData = snapshot.data;
                            final currentHourlyData =
                                snapshot.data!.forecast!.forecastday?[0].hour ??
                                [];
                            List<Forecastday> daysForecastData =
                                snapshot.data!.forecast!.forecastday ?? [];
                            return Column(
                              children: [
                                /// main card
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Container(
                                    width: mqData!.size.width,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue,
                                          Colors.orange.shade200,
                                        ],
                                        begin: Alignment.topCenter,
                                      ),
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black,
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        Image.asset(
                                          "lib/assets/W.icon/cloud weather.png",
                                          height: mqData!.size.height * 0.4,
                                          fit: BoxFit.cover,
                                        ),
                                        Text(
                                          "${currentWeatherData!.current!.tempC}°",
                                          style: myTextStyle72(),
                                        ),
                                        Text(
                                          "${currentWeatherData?.current?.condition?.text}",
                                          style: myTextStyle28(),
                                        ),

                                        /// update date show
                                        Text(
                                          DateFormat(
                                            "dd MMM yyyy, hh:mm a",
                                          ).format(
                                            DateTime.parse(
                                              currentWeatherData
                                                  .current!
                                                  .lastUpdated!
                                                  .toString(),
                                            ),
                                          ),
                                          style: myTextStyle18(),
                                        ),
                                        SizedBox(height: 6),

                                        ///--------------Action Slider----------------------///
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
                                          successIcon: Icon(
                                            Icons.verified_user,
                                          ),
                                          child: Text(
                                            'Slide to Next Day\'s',
                                            style: myTextStyle15(),
                                          ),
                                          action: (controller) async {
                                            controller.loading();
                                            await Future.delayed(
                                              const Duration(seconds: 1),
                                            );
                                            controller.success();
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    DayForecastScreen(
                                                      location: currentlocation,
                                                    ),
                                              ),
                                            );
                                            setState(() {
                                              /// only this line add
                                              controller.reset();
                                            });
                                          },
                                        ),
                                        SizedBox(height: 6),

                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                            horizontal: 8,
                                          ),
                                          child: Row(
                                            children: [
                                              /// feel like
                                              Expanded(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white38,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4.0,
                                                        ),
                                                    child: Column(
                                                      children: [
                                                        Image.asset(
                                                          "lib/assets/W.images/temprature.png",
                                                          height: 40,
                                                          fit: BoxFit.cover,
                                                        ),
                                                        Text(
                                                          "${currentWeatherData.current!.feelslikeC}°C",
                                                          style:
                                                              myTextStyle25(),
                                                        ),
                                                        Text(
                                                          "Feel Like",
                                                          style:
                                                              myTextStyle18(),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 6),

                                              /// humidity
                                              Expanded(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white38,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4.0,
                                                        ),
                                                    child: Column(
                                                      children: [
                                                        Image.asset(
                                                          "lib/assets/W.images/humidity.png",
                                                          height: 40,
                                                          fit: BoxFit.cover,
                                                        ),
                                                        Text(
                                                          "${currentWeatherData.current!.humidity}%",
                                                          style:
                                                              myTextStyle25(),
                                                        ),
                                                        Text(
                                                          "Humidity",
                                                          style:
                                                              myTextStyle18(),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(width: 6),

                                              /// wind
                                              Expanded(
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white38,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          4.0,
                                                        ),
                                                    child: Column(
                                                      children: [
                                                        Image.asset(
                                                          "lib/assets/W.images/wind.png",
                                                          height: 40,
                                                          fit: BoxFit.cover,
                                                        ),
                                                        Text(
                                                          "${currentWeatherData.current!.windKph} kph",
                                                          style:
                                                              myTextStyle25(),
                                                        ),
                                                        Text(
                                                          "Wind",
                                                          style:
                                                              myTextStyle18(),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),

                                /// ------------------Sun--------------///
                                /// here we show sunset and sunrise status
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black26,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    width: mqData!.size!.width,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8.0,
                                        horizontal: 4,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.icon/sun.png",
                                                height: 50,
                                              ),
                                              SizedBox(width: 4),
                                              Column(
                                                children: [
                                                  Text(
                                                    "Sunrise",
                                                    style: myTextStyle15(
                                                      fontColor: Colors.white70,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${currentWeatherData.forecast!.forecastday![0].astro!.sunrise}",
                                                    style: myTextStyle18(
                                                      fontColor: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/sunset-.png",
                                                height: 50,
                                              ),
                                              SizedBox(width: 4),
                                              Column(
                                                children: [
                                                  Text(
                                                    "Sunset",
                                                    style: myTextStyle15(
                                                      fontColor: Colors.white70,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${currentWeatherData.forecast!.forecastday![0].astro!.sunset}",
                                                    style: myTextStyle18(
                                                      fontColor: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 8),

                                ///____________________Moon------------///
                                ///here we show moonsetand moonrise
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12.0,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black26,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    width: mqData!.size!.width,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8.0,
                                        horizontal: 4,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/moonrise.png",
                                                height: 50,
                                              ),
                                              SizedBox(width: 4),
                                              Column(
                                                children: [
                                                  Text(
                                                    "Moonrise",
                                                    style: myTextStyle15(
                                                      fontColor: Colors.white70,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${currentWeatherData.forecast!.forecastday![0].astro!.moonrise}",
                                                    style: myTextStyle18(
                                                      fontColor: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              Image.asset(
                                                "lib/assets/W.images/moonset.png",
                                                height: 50,
                                              ),
                                              SizedBox(width: 4),
                                              Column(
                                                children: [
                                                  Text(
                                                    "Moonset",
                                                    style: myTextStyle15(
                                                      fontColor: Colors.white70,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${currentWeatherData.forecast!.forecastday![0].astro!.moonset}",
                                                    style: myTextStyle18(
                                                      fontColor: Colors.white,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                /// other details part 3
                                /// here we call my my detail crad
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                    vertical: 12,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      MyDetailsCard(
                                        imagepath: "lib/assets/W.icon/uv.png",
                                        value: currentWeatherData.current!.uv
                                            .toString(),
                                        title: "Uv Index",
                                        cardColor: Colors.yellow.shade100,
                                      ),
                                      MyDetailsCard(
                                        imagepath:
                                            "lib/assets/W.icon/hurricane.png",
                                        value:
                                            "${currentWeatherData.current!.gustKph}Kph",
                                        title: "Gust",
                                        cardColor: Color(0xfffc5951),
                                      ),
                                      MyDetailsCard(
                                        imagepath:
                                            "lib/assets/W.icon/windchill.png",
                                        value:
                                            "${currentWeatherData.current!.windchillC}°",
                                        title: "Windchill",
                                        cardColor: Color(0xff3281f8),
                                      ),
                                      MyDetailsCard(
                                        imagepath:
                                            "lib/assets/W.icon/windDir.png",
                                        value:
                                            "${currentWeatherData.current!.windDir}°",
                                        title: "Direction",
                                        cardColor: Colors.greenAccent,
                                      ),
                                      MyDetailsCard(
                                        imagepath:
                                            "lib/assets/W.icon/water.png",
                                        value:
                                            "${currentWeatherData.current!.dewpointC}°",
                                        title: "Dew point",
                                        cardColor: Colors.teal,
                                      ),
                                    ],
                                  ),
                                ),

                                /// other details show
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: SizedBox(
                                    height: mqData!.size.height * 0.2,
                                    child: Row(
                                      children: [
                                        /// pressure
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              width: 2,
                                              color: Colors.white,
                                            ),
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(22),
                                              topLeft: Radius.circular(22),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                              vertical: 4,
                                            ),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                  "lib/assets/W.images/air.png",
                                                  height: 80,
                                                ),
                                                Text(
                                                  "${currentWeatherData.current!.heatindexC} Mb",
                                                  style: myTextStyle22(
                                                    fontColor: Colors.black87,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                                Text(
                                                  "Pressure",
                                                  style: myTextStyle18(
                                                    fontColor: Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),

                                        /// Visibility
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.black12,
                                                  Colors.black87,
                                                ],
                                              ),
                                              borderRadius: BorderRadius.only(
                                                bottomRight: Radius.circular(
                                                  22,
                                                ),
                                                topLeft: Radius.circular(22),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8.0,
                                                    vertical: 4,
                                                  ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "${currentWeatherData.current!.visKm} Km",
                                                        style: myTextStyle28(
                                                          fontColor:
                                                              Colors.white,
                                                          fontWeight:
                                                              FontWeight.w900,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Visibility",
                                                        style: myTextStyle22(
                                                          fontColor:
                                                              Colors.white70,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Image.asset(
                                                    "lib/assets/W.images/eye.png",
                                                    height: 90,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                /// other details part 2
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: SizedBox(
                                    height: mqData!.size.height * 0.2,
                                    child: Row(
                                      children: [
                                        /// Cloud Cover
                                        Expanded(
                                          child: Container(
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  Colors.black12,
                                                  Colors.black87,
                                                ],
                                              ),
                                              borderRadius: BorderRadius.only(
                                                bottomRight: Radius.circular(
                                                  22,
                                                ),
                                                topLeft: Radius.circular(22),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8.0,
                                                    vertical: 4,
                                                  ),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "${currentWeatherData.current!.cloud} %",
                                                        style: myTextStyle28(
                                                          fontColor:
                                                              Colors.white,
                                                          fontWeight:
                                                              FontWeight.w900,
                                                        ),
                                                      ),
                                                      Text(
                                                        "Cloud Cover",
                                                        style: myTextStyle22(
                                                          fontColor:
                                                              Colors.white70,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  Image.asset(
                                                    "lib/assets/W.icon/cloud.png",
                                                    height: 90,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 12),

                                        /// Heat index
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              width: 3,
                                              color: Colors.white,
                                            ),
                                            borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(22),
                                              topLeft: Radius.circular(22),
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8.0,
                                              vertical: 4,
                                            ),
                                            child: Column(
                                              children: [
                                                Image.asset(
                                                  "lib/assets/W.icon/temperature.png",
                                                  height: 80,
                                                ),
                                                Text(
                                                  "${currentWeatherData.current!.heatindexC}° C",
                                                  style: myTextStyle22(
                                                    fontColor: Colors.black87,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                                Text(
                                                  "Heat index",
                                                  style: myTextStyle18(
                                                    fontColor: Colors.black54,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),

                                /// here we show forecast data
                                ///------------------hourly forecast--------///
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          "Hourly Forecast",
                                          style: myTextStyle22(),
                                        ),
                                      ),
                                      SizedBox(
                                        height: mqData!.size.height * 0.18,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: currentHourlyData.length,
                                          itemBuilder: (context, index) {
                                            final hourData =
                                                currentHourlyData[index];
                                            DateTime time = DateTime.parse(
                                              hourData.time!,
                                            );
                                            String formatTime = DateFormat(
                                              "hh  mm a",
                                            ).format(time);
                                            return Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  gradient: RadialGradient(
                                                    colors: [
                                                      Colors.white,
                                                      Colors.blue.shade100,
                                                    ],
                                                    tileMode: TileMode.repeated,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8.0,
                                                      ),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        "${formatTime}",
                                                        style: myTextStyle12(
                                                          fontColor:
                                                              Colors.black,
                                                        ),
                                                      ),
                                                      Image.network(
                                                        "https:${hourData.condition!.icon}",
                                                      ),
                                                      Text(
                                                        "${hourData.tempC.toString().split(".").take(1).join()}°",
                                                        style: myTextStyle22(
                                                          fontColor:
                                                              Colors.black,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      Divider(),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8.0,
                                        ),
                                        child: Center(
                                          child: ActionSlider.standard(
                                            width: mqData!.size.width * 0.9,
                                            height: mqData!.size.height * 0.06,
                                            rolling: true,
                                            icon: Icon(
                                              Icons.navigate_next_rounded,
                                              size: 40,
                                              color: Colors.white70,
                                            ),
                                            toggleColor: Colors.orange.shade800,

                                            backgroundColor:
                                                Colors.orange.shade300,
                                            successIcon: Icon(
                                              Icons.verified_user,
                                            ),
                                            child: Text(
                                              "Slide to More Detail\'s",
                                              style: myTextStyle18(
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                            action: (controller) async {
                                              controller.loading();
                                              await Future.delayed(
                                                const Duration(seconds: 1),
                                              );

                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      ForecastDetailsScreen(
                                                        location:
                                                            currentlocation,
                                                        date: "Today",
                                                        avgtemp:
                                                            daysForecastData[0]
                                                                .day!
                                                                .avgtempC,
                                                        humidity:
                                                            daysForecastData[0]
                                                                .day!
                                                                .avghumidity,
                                                        maxTemp:
                                                            daysForecastData[0]
                                                                .day!
                                                                .maxtempC,
                                                        minTemp:
                                                            daysForecastData[0]
                                                                .day!
                                                                .mintempC,
                                                        maxWind:
                                                            daysForecastData[0]
                                                                .day!
                                                                .maxtempC,
                                                        visual:
                                                            daysForecastData[0]
                                                                .day!
                                                                .avgvisKm,
                                                        moonRiseTime:
                                                            daysForecastData[0]
                                                                .astro!
                                                                .moonrise,
                                                        moonSetTime:
                                                            daysForecastData[0]
                                                                .astro!
                                                                .moonset,
                                                        sunRiseTime:
                                                            daysForecastData[0]
                                                                .astro!
                                                                .sunrise,
                                                        sunSetTime:
                                                            daysForecastData[0]
                                                                .astro!
                                                                .sunset,
                                                        index: 0,
                                                        rainchance:
                                                            daysForecastData[0]
                                                                .day!
                                                                .dailyChanceOfRain,
                                                        snowchance:
                                                            daysForecastData[0]
                                                                .day!
                                                                .dailyChanceOfSnow,
                                                        totalSnow:
                                                            daysForecastData[0]
                                                                .day!
                                                                .totalsnowCm,
                                                        uvindex:
                                                            daysForecastData[0]
                                                                .day!
                                                                .uv,
                                                        avgVis:
                                                            daysForecastData[0]
                                                                .day!
                                                                .avgvisKm,
                                                      ),
                                                ),
                                              );
                                              setState(() {
                                                /// only this line add
                                                controller.reset();
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(height: 20),

                                /// here we show days forecast data
                                /// --------------days Forecast-----------///
                                /// -----------15 days forecast-----------///
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Text(
                                          "3 day\'s Forecast",
                                          style: myTextStyle22(),
                                        ),
                                      ),
                                      SizedBox(
                                        height: mqData!.size.height * 0.18,
                                        child: ListView.builder(
                                          scrollDirection: Axis.horizontal,
                                          itemCount: daysForecastData.length,
                                          itemBuilder: (context, index) {
                                            /// here we write code to format data, like ,today , Tomorrow-----
                                            var dayDate =
                                                daysForecastData[index];
                                            DateTime parsedDate =
                                                DateTime.parse(
                                                  dayDate.date ?? "",
                                                );
                                            DateTime now = DateTime.now();
                                            DateTime tomorrow = now.add(
                                              const Duration(days: 1),
                                            );
                                            String formattedDate;
                                            if (parsedDate.year == now.year &&
                                                parsedDate.month == now.month &&
                                                parsedDate.day == now.day) {
                                              formattedDate = "Today";
                                            } else if (parsedDate.year ==
                                                    tomorrow.year &&
                                                parsedDate.month ==
                                                    tomorrow.month &&
                                                parsedDate.day ==
                                                    tomorrow.day) {
                                              formattedDate = "Tomorrow";
                                            } else {
                                              formattedDate = DateFormat(
                                                "d MMM",
                                              ).format(parsedDate);
                                            }

                                            return Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  gradient: RadialGradient(
                                                    colors: [
                                                      Colors.white,
                                                      Colors.orange.shade100,
                                                    ],
                                                    tileMode: TileMode.repeated,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(30),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 8.0,
                                                      ),
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Text(
                                                        formattedDate,
                                                        style: myTextStyle12(
                                                          fontColor:
                                                              Colors.black,
                                                        ),
                                                      ),
                                                      Image.network(
                                                        "https:${dayDate.day!.condition!.icon}",
                                                      ),
                                                      Text(
                                                        "${dayDate.day!.avgtempC.toString().split(".").take(1).join()}°",
                                                        style: myTextStyle22(
                                                          fontColor:
                                                              Colors.black,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      Divider(),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8.0,
                                        ),
                                        child: Center(
                                          child: ActionSlider.standard(
                                            width: mqData!.size.width * 0.9,
                                            height: mqData!.size.height * 0.06,
                                            rolling: true,
                                            icon: Icon(
                                              Icons.navigate_next_rounded,
                                              size: 40,
                                              color: Colors.white70,
                                            ),
                                            toggleColor: Colors.blue.shade800,

                                            backgroundColor:
                                                Colors.blue.shade300,
                                            successIcon: Icon(
                                              Icons.verified_user,
                                            ),
                                            child: Text(
                                              "Slide to More Detail\'s",
                                              style: myTextStyle18(
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                            action: (controller) async {
                                              controller.loading();
                                              await Future.delayed(
                                                const Duration(seconds: 1),
                                              );
                                              controller.success();
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      DayForecastScreen(
                                                        location:
                                                            currentlocation,
                                                      ),
                                                ),
                                              );
                                              setState(() {
                                                /// only this line add
                                                controller.reset();
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          } else {
                            return Center(child: Text("No data available"));
                          }
                        },
                      ),
                SizedBox(height: 25),
                SizedBox(
                  width: mqData!.size.width * 0.9,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AlertMessageScreen(location: currentlocation),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade100,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                        side: BorderSide(width: 2, color: Colors.red),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "lib/assets/W.images/warning.png",
                          height: mqData!.size.height * 0.05,
                        ),
                        SizedBox(width: 6),
                        Text(
                          "Alert",
                          style: myTextStyle25(fontFamily: "Secondary"),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
