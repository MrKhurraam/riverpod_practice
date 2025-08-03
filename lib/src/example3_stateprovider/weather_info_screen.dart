import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum _City {
  Lahore,
  Gujrat,
  Rawalpindi,
  Islamabad,
}

Future<String> _getWeatherByCity(_City city) {
  return Future.delayed(
    const Duration(seconds: 1),
    () {
      return {
        _City.Lahore: "☀️",
        _City.Gujrat: "🌧️",
        _City.Rawalpindi: "⛈️",
        _City.Islamabad: "🌫️",
      }[city]!;
    },
  );
}

final AutoDisposeStateProvider<_City?> _selectedCityProvider =
    StateProvider.autoDispose<_City?>((ref) {
  return null;
});

final _selectedCityWeatherProvider = FutureProvider((ref) {
  final _City? selectedCity = ref.watch(_selectedCityProvider);
  if (selectedCity == null) {
    return 'Unknown weather';
  } else {
    return _getWeatherByCity(selectedCity);
  }
});

class WeatherInfoScreen extends ConsumerWidget {
  const WeatherInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCityWeather = ref.watch(_selectedCityWeatherProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Weathetr'),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 200,
            child: selectedCityWeather.when(
              data: (data) {
                return Center(
                  child: Text(
                    data.toString(),
                    style: TextStyle(fontSize: 50),
                  ),
                );
              },
              error: (error, stackTrace) {
                return Text('Error');
              },
              loading: () {
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),
          Divider(),
          Expanded(
              child: ListView.builder(
            itemCount: _City.values.length,
            itemBuilder: (context, index) {
              _City city = _City.values[index];

              final _City? selectedCity = ref.watch(_selectedCityProvider.notifier).state;
              bool isSelected = city == selectedCity;

              return ListTile(
                title: Text(city.name),
                trailing: isSelected ? Icon(Icons.check) : null,
                onTap: () {
                  ref.read(_selectedCityProvider.notifier).state = city;
                },
              );
            },
          ))
        ],
      ),
    );
  }
}
