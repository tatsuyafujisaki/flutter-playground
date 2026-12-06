import 'dart:io';

class _MyClass() {
  final _myFinalString = '🍎';
  // Trying to replace myFinalString itself outside the class will cause a
  // build error.
  // myClass.myFinalString = '🍏'; // causes a build error.
  String get myFinalString => _myFinalString;

  final _myList = ['🍎'];

  // Trying to replace myList itself outside the class will cause a build error.
  // myClass.myList = ['🍏']; // causes a build error.
  //
  // Adding, deleting, or replacing items in myList outside of the class will
  // work.
  // myClass.myList.clear();
  // myClass.myList.addAll(['🍏']);
  List<String> get myList => _myList;

  // Trying to replace myUnmodifiableList itself outside the class will cause a
  // build error.
  // myClass.myUnmodifiableList = ['🍏']; // causes a build error.
  //
  // Trying to add, delete, or replace items in myUnmodifiableList outside the
  // class will throw a runtime exception.
  // myClass.myUnmodifiableList.clear();
  // myClass.myUnmodifiableList.addAll(['🍏']);
  List<String> get myUnmodifiableList => .unmodifiable(_myList);
}

void main() {
  final myClass = _MyClass();

  // myClass.myFinalString = '🍏'; // causes a build error.
  stdout.writeln(myClass.myFinalString);

  // myClass.myList = ['🍏']; // causes a build error.
  myClass.myList
    ..clear()
    ..addAll(['🍏']);
  stdout
    ..writeln(myClass.myList)
    // myClass.myUnmodifiableList = ['🍏']; // causes a build error.
    // myClass.myUnmodifiableList.clear(); // throws a runtime exception.
    // myClass.myUnmodifiableList.addAll(['🍏']); // throws a runtime exception.
    ..writeln(myClass.myUnmodifiableList);
}
