import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

extension InfixToNull<T extends num> on T? {
  T? operator +(T? secondNumber) {
    final shadow = this;
    if (shadow != null) {
      return shadow + (secondNumber ?? 0) as T?;
    }
    return null;
  }
}

class Counter extends StateNotifier<int?> {
  Counter() : super(null);

  void increment() => state = state == null ? 1 : state + 1;
}

final counterProvider = StateNotifierProvider<Counter, int?>((ref) => Counter());

class TestStateNotifier extends ConsumerWidget {
  const TestStateNotifier({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer(builder: (context, ref, child) {
          final txt = ref.watch(counterProvider) ?? "Press button";
          return Text("$txt");
        }),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextButton(
              onPressed: ref.read(counterProvider.notifier).increment,
              child: const Text("Increment")),
        ],
      ),
    );
  }
}
