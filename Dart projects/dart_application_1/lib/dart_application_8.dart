//Getter and setter are specfic methods thst let u define
//how properties are accessed and modified

/*
class A {
  var name;

  void set name_method(String name) {
    this.name = name;
  }

  String get name_method {
    return name;
  }
}

void main() {
  A obj = A();
  obj.name_method = 'Rahul'; //setter
  print(obj.name_method); //getter
}

class Circle {
  double _radius = 5.0; // private data member

  // Getter: provides controlled read access
  double get radius => _radius;

  // Setter: provides controlled write access with validation
  set radius(double value) {
    if (value > 0) {
      _radius = value;
    } else {
      print("Radius must be positive");
    }
  }
}

void main() {
  Circle myCircle = Circle();

  // Accessing value using getter
  print("Initial radius: ${myCircle.radius}");

  // Updating value using setter (valid value)
  myCircle.radius = 65.0;
  print("New radius: ${myCircle.radius}");

  // Trying to update with invalid value
  myCircle.radius = -25.0;
  print("Radius after invalid attempt: ${myCircle.radius}");
}
*/

class Circle {
  double _radius; // private data member

  // Constructor
  Circle(this._radius);

  // Getter: provides controlled read access
  double get radius => _radius;

  // Setter: provides controlled write access with validation
  set radius(double value) {
    if (value > 0) {
      _radius = value;
    } else {
      print("Radius must be positive");
    }
  }
}

void main() {
  var myCircle = Circle(7);

  print("Initial radius: ${myCircle.radius}");

  // Updating value using setter (valid value)
  myCircle.radius = 65.0;
  print("New radius: ${myCircle.radius}");

  // Trying to update with invalid value
  myCircle.radius = -25.0;
  print("Radius after invalid attempt: ${myCircle.radius}");
}
