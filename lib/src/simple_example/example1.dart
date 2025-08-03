import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

final dateTime = Provider<DateTime>(
  (ref) => DateTime.now(),
);

class DateTimeListener extends ConsumerWidget {
  const DateTimeListener({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(dateTime);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Datetime listener"),
      ),
      body: Text("Datetime is : $date"),
    );
  }
}
