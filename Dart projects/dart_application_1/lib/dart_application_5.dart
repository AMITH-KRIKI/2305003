//This keyword to access global value
import 'dart:io';

class demo {
  int x = 100;
  void display(int x) {
    print(this.x);
  }
}

void main() {
  demo obj = demo();
  obj.display(40);
}

