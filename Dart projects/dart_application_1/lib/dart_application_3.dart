// Example of class and object: Addition program
class Calculator {
  // Method to add two numbers
  int add(int num1, int num2) {
    return num1 + num2;
  }
}

void main() {
  // Create an object (instance) of the 'Calculator' class
  Calculator myCalculator = Calculator();

  // Numbers to add
  int number1 = 10;
  int number2 = 40;

  // Call the 'add' method
  int sum = myCalculator.add(number1, number2);

  // Print the result
  print("The sum of $number1 and $number2 is: $sum");
}
