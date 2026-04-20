// Dart typedef
// Creating user-defined function alias

typedef Temp = void Function(int a); // added return type

// Functions
void First(int a) { // added void
  print("First function is called: ${a + 1}");
}

void Second(int a) { // added void
  print("Second function is called: ${a + 2}");
}

void main() {
  Temp obj = First; // Assign first function
  obj(2);           // Call it

  obj = Second;     // Assign second function
  obj(3);           // Call it
}
