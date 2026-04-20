//Single Inheritance
/*
class A {
  void a() {
    print("A is called");
  }
}

class B extends A {
  void b() {
    print("B is called");
  }
}

void main() {
  B obj = B();
  obj.a();
  obj.b();
}
*/


//Single inheritance with constructor called as implicit super
class A {
  A() {
    print("parent constructor");
  }
}

class B extends A {
  B() {
    print("child constructor");
  }
}

void main() {
  B obj = B();
}
