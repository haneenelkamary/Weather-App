
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/weather_providers.dart';
import '../models/city.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              ref.invalidate(weatherProvider);
            },
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Text(
                  'Choose a City',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: cities.map((City city) {
                    final isSelected =
                        selectedCity.name == city.name;

                    return ElevatedButton(
                      onPressed: () {
                        ref
                            .read(selectedCityProvider.notifier)
                            .selectCity(city);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isSelected
                            ? Colors.blue
                            : Colors.grey,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(city.name),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 40),

                Text(
                  selectedCity.name,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                weatherAsync.when(

                  // Loading State
                  loading: () {
                    return const CircularProgressIndicator();
                  },

                  // Data State
                  data: (weather) {
                    IconData weatherIcon;

                    if (weather.temperature >= 30) {
                      weatherIcon = Icons.wb_sunny;
                    } else if (weather.temperature >= 15) {
                      weatherIcon = Icons.cloud;
                    } else {
                      weatherIcon = Icons.ac_unit;
                    }

                    return Column(
                      children: [

                        Icon(
                          weatherIcon,
                          size: 90,
                          color: Colors.orange,
                        ),

                        const SizedBox(height: 20),

                        Text(
                          '${weather.temperature.toStringAsFixed(1)} °C',
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          'Wind Speed: ${weather.windSpeed} km/h',
                          style: const TextStyle(
                            fontSize: 20,
                          ),
                        ),

                      ],
                    );
                  },

                  // Error State
                  error: (error, stackTrace) {
                    return Column(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 60,
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          'Oops! Something went wrong.',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 18,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 15),

                        ElevatedButton(
                          onPressed: () {
                            ref.invalidate(weatherProvider);
                          },
                          child: const Text('Try Again'),
                        ),
                      ],
                    );
                  },
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
