import 'dart:io';

void main() {
  // Prompt the user to enter the first number
  stdout.write('Enter the first number: ');
  String? input1 = stdin.readLineSync();

  // Prompt the user to enter the second number
  stdout.write('Enter the second number: ');
  String? input2 = stdin.readLineSync();

  // Check if inputs are not null
  if (input1 != null && input2 != null) {
    try {
      // Parse the input strings into integers
      int num1 = int.parse(input1);
      int num2 = int.parse(input2);

      // Calculate the sum
      int sum = num1 + num2;

      // Print the result
      print('The sum of $num1 and $num2 is: $sum');
    } catch (e) {
      // Handle invalid number input
      print('Invalid input. Please enter valid integers.');
    }
  } else {
    print('Error reading input. One or more inputs were null.');
  }
}