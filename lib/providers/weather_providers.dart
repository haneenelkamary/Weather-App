
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../models/city.dart';
import '../models/weather.dart';
import '../repo/weather_repo.dart';

// Dio Provider
final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

// Weather Repository Provider
final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepo(dio);
});

// Available Cities
const cities = [
  City(
    name: 'Cairo',
    latitude: 30.04,
    longitude: 31.24,
  ),
  City(
    name: 'Amman',
    latitude: 31.95,
    longitude: 35.93,
  ),
  City(
    name: 'Riyadh',
    latitude: 24.71,
    longitude: 46.68,
  ),
  City(
    name: 'Dubai',
    latitude: 25.20,
    longitude: 55.27,
  ),
  City(
    name: 'London',
    latitude: 51.51,
    longitude: -0.13,
  ),
];

// City Notifier
class CityNotifier extends Notifier<City> {
  @override
  City build() {
    return cities[0];
  }

  void selectCity(City city) {
    state = city;
  }
}

// Selected City Provider
final selectedCityProvider =
    NotifierProvider<CityNotifier, City>(() {
  return CityNotifier();
});

// Weather Future Provider
final weatherProvider = FutureProvider<Weather>((ref) async {
  final selectedCity = ref.watch(selectedCityProvider);

  final repo = ref.watch(weatherRepoProvider);

  return repo.getWeather(
    selectedCity.latitude,
    selectedCity.longitude,
  );
});
