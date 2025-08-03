import 'dart:collection';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class Person {
  final int? id;
  final String name;
  final int age;

  Person({required this.name, required this.age, int? id})
      : id = id ?? (Random().nextInt(10).toInt());

  @override
  bool operator ==(covariant Person other) => id == other.id;

  @override
  int get hashCode => id.hashCode;
}

class PersonController extends ChangeNotifier {
  final List<Person> _persons = [];

  int get count => _persons.length;

  UnmodifiableListView<Person> get persons => UnmodifiableListView(_persons);

  void add(Person person) {
    _persons.add(person);
    notifyListeners();
  }

  void sumSameIds(Person person) {
    int sum = 0;
    for (final p in _persons) {
      if (p == person) sum += p.id!;
    }

    print('sum: $sum');
  }
}

final personsProvider = ChangeNotifierProvider.autoDispose<PersonController>((_) {
  return PersonController();
});

class PersonForm extends ConsumerWidget {
  const PersonForm({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Person Form"),
      ),
      body: Consumer(builder: (context, ref, _) {
        final PersonController controller = ref.watch(personsProvider);
        return ListView.builder(
          itemCount: controller.count,
          itemBuilder: (context, index) {
            final person = controller.persons[index];
            return ListTile(
              title: Text("${person.id},  ${person.name} is ${person.age} years old"),
              onTap: () {
                controller.sumSameIds(person);
              },
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(personsProvider).add(Person(name: 'asad', age: 23));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
