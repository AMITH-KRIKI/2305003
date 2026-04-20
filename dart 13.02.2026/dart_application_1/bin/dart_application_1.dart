class Employee {
  // 1. Encapsulation: Private fields
  String _name;
  double _hourlyRate;

  // 2. Constructor
  Employee(this._name, double hourlyRate) {
    this.hourlyRate = hourlyRate; // use setter for validation
  }

  // 3. Getter for name
  String get name => _name;

  // 4. Getter for hourlyRate
  double get hourlyRate => _hourlyRate;

  // 5. Setter with validation
  set hourlyRate(double value) {
    if (value < 0) {
      throw ArgumentError("Hourly rate cannot be negative.");
    }
    _hourlyRate = value;
  }
}
