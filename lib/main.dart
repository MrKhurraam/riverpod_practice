import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_practices/src/example2_state_notifier/example2.dart';
import 'package:riverpod_practices/src/simple_example/example1.dart';

import 'src/example3_stateprovider/weather_info_screen.dart';
import 'src/example4_stream_provider/example4.dart';
import 'src/example5_change_notifier/example5_student_form.dart';
import 'src/example6_state_notifier/example6_films.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomButton(
                text: "DateTime Listener",
                onPressed: DateTimeListener(),
              ),
              CustomButton(
                text: "Counter",
                onPressed: TestStateNotifier(),
              ),
              CustomButton(
                text: "Example 3 Weather Info",
                onPressed: WeatherInfoScreen(),
              ),
              CustomButton(
                text: "Example 3 Cities Info Stream provider",
                onPressed: Cities(),
              ),
              CustomButton(
                text: "Example 5 Persons ChangeNotifier",
                onPressed: PersonForm(),
              ),
              CustomButton(
                text: "Example 6 State ChangeNotifier Films",
                onPressed: DisplayFilmsScreen(),
              ),
            ],
          ),
        ));
  }
}

class CustomButton extends StatelessWidget {
  final dynamic onPressed;
  final String text;

  const CustomButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => onPressed));
        },
        child: Text(text));
  }
}
