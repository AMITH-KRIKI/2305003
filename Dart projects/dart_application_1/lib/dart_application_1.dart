import 'dart:io';

void main() {
  stdout.write('Enter your name: ');

  // Read input from the user (nullable)
  String? name = stdin.readLineSync();

  stdout.write('Hello, $name');
  print('\n\nWelcome $name for Dart Programming');
}
