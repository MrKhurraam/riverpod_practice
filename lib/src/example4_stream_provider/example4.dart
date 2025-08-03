import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

List<String> cities = [
  "Lahore",
  "Gujrat",
  "Rawalpindi",
  "Islamabad",
  "Karachi",
  "Faisalabad",
  "Talagang",
  "Sahiwal",
  "Naran",
  "Sakhar",
  "Kaghan",
  "Dir",
  "Babusar",
  "Mandra",
  "Dina",
  "Mianwali",
  "Khanewal",
  "Multan",
];

final secondsProvider = StreamProvider.autoDispose<int?>((ref) {
  return Stream.periodic(
    Duration(seconds: 1),
    (computationCount) {
      return computationCount + 1;
    },
  );
});

final nameProvider = StreamProvider.autoDispose((ref) {
  return ref.watch(secondsProvider.stream).map(
    (int? event) {
      print("event: $event");
      return cities.getRange(0, event ?? 1);
    },
  );
});

class Cities extends StatelessWidget {
  const Cities({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reactive cities per seconds"),
      ),
      body: Consumer(builder: (context, ref, child) {
        final seconds = ref.watch(nameProvider);
        return Column(
          children: [
            seconds.when(
              data: (data) => Text('seconds: $data'),
              error: (error, stackTrace) => Text('error: $error'),
              loading: () => CircularProgressIndicator(),
            ),
          ],
        );
      }),
    );
  }
}
