class Human {
  void eyes() {
    print("Eyes function");
  }
}

class Male extends Human {
  @override
  void eyes() {
    print("For watching TV");
  }
}

class Female extends Human {
  @override
  void eyes() {
    print("For cooking");
  }
}

void main() {
  Human obj1 = Male();
  obj1.eyes();

  Human obj2 = Female();
  obj2.eyes();
}
