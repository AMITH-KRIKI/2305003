// Exception Handling
/*
void checkAge(int age) {
  if (age < 18) {
    throw Exception("Children and teens are not allowed");
  }
  print("You are an adult of age: $age");
}

void main() {
  try {
    checkAge(55);
  } on Exception catch (e) {
    // handle a specific Exception type
    print("Error: $e");
  } catch (e, s) {
    // handle any other exception and get stack trace
    print("An unknown error occurred: $e");
    print("Stack trace: $s");
  } finally {
    print("Exception finished"); // Always runs
  }
}
*/


// Division by zero exception
class Test {
  void div() {
    try {
      int x = 5 ~/ 0; // Integer division
      print(x);
    } on IntegerDivisionByZeroException {
      print("The number cannot be divided by zero");
    }
  }
}

void main() {
  Test t = Test();
  t.div();
}
