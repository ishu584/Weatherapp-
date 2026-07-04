class Urls {
  /// this is my API KEY
  static String API_KEY = "fd5c586c9f8a4fc4b05101453262701";
  static String BASE_URL = "http://api.weatherapi.com/v1";

  /// get weather location
  static String getWeatherUrl(String location) {
    return "$BASE_URL/current.json?key=$API_KEY&q=$location";
  }

  /// get current location by latitude and longitude
  static String getWeatherByLatLong(String latitude, String longitude) {
    return "$BASE_URL/current.json?key=$API_KEY&q=$latitude,$longitude";
  }

  /// get forecast for a location
  static String getForecast(String location) {
    return "$BASE_URL/forecast.json?key=$API_KEY&q=$location&days=15";
  }

  /// Get forecast by latitude and longitude
  static String getForecastByLatLong(String latitude, String longitude) {
    return "$BASE_URL/forecast.json?key=$API_KEY&q=$latitude,$longitude&days=15";
  }

  /// Search or autocomplete for a location
  static String searchLocation(String query) {
    return "$BASE_URL/search.json?key=$API_KEY&q=$query";
  }

  /// Get Historical Weather data
  static String getHistoryWeather(String location, String data) {
    return "$BASE_URL/history.json?key=$API_KEY&q=$location&dt=$data";
  }

  /// Get Weather alert for a location
  static String getWeatherAlert(String location) {
    return "$BASE_URL/alerts.json?key=$API_KEY&q=$location";
  }

  /// Get Marine Weather data
  static String getMarineData(String location, String data) {
    return "$BASE_URL/marine.json?key=$API_KEY&q=$location&dt=$data";
  }

  /// Get astronomy data for a location
  static String getAstronomyData(String location, String data) {
    return "$BASE_URL/astronomy.json?key=$API_KEY&q=$location&dt=$data";
  }
}

/// URL part complete
