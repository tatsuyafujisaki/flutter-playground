import 'dart:io';

import 'package:collection/collection.dart';

void main() {
  _sortInt();
  _sortIntDescending();
  _sortString();
  _sortStringDescending();
  _sortIntInObject();
  _sortIntInObjectDescending1();
  _sortIntInObjectDescending2();
  _sortStringInObject();
  _sortStringInObjectDescending();
}

class const _Person({required final String name, required final int age}) {
  @override
  String toString() => 'Person(name: $name, age: $age)';
}

List<_Person> _createPersonList() => [
  const _Person(name: 'c', age: 3),
  const _Person(name: 'a', age: 1),
  const _Person(name: 'b', age: 2),
];

void _sortInt() {
  final list = [3, 1, 2]..sort();
  stdout.writeln(list); // [1, 2, 3]
}

void _sortIntDescending() {
  final list = [3, 1, 2]..sort((a, b) => b.compareTo(a));
  stdout.writeln(list); // [3, 2, 1]
}

void _sortString() {
  final list = ['c', 'b', 'a']..sort();
  stdout.writeln(list); // [a, b, c]
}

void _sortStringDescending() {
  final list = ['c', 'b', 'a']..sort((a, b) => b.compareTo(a));
  stdout.writeln(list); // [c, b, a]
}

void _sortIntInObject() {
  final list = _createPersonList()..sortBy<num>((person) => person.age);
  stdout.writeln(list);
}

void _sortIntInObjectDescending1() {
  final list = _createPersonList()..sort((a, b) => b.age.compareTo(a.age));
  stdout.writeln(list);
}

void _sortIntInObjectDescending2() {
  final list = _createPersonList()..sortBy<num>((x) => x.age * -1);
  stdout.writeln(list);
}

void _sortStringInObject() {
  final list = _createPersonList()..sortBy((person) => person.name);
  stdout.writeln(list);
}

void _sortStringInObjectDescending() {
  final list = _createPersonList()..sort((a, b) => b.name.compareTo(a.name));
  stdout.writeln(list);
}
