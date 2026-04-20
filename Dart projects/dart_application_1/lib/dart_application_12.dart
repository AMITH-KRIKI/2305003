/*This program demonstrates:

How to create a class in Dart.

How to create a method inside the class.

How to create and manipulate a list (add elements).

How to print the updated list.

class Test {
  void list() {
    List<dynamic> listcontent = [1, 2, 3, 4]; // allow any type
    listcontent.add('amith');
    print(listcontent);
  }
}

void main() {
  Test obj = Test();
  obj.list();
}

//error one

class Test {
  list() {
    List<int> listcontent = [1, 2, 3, 4];
    listcontent.add('amith');
    print(listcontent);
  }
}

void main() {
  Test obj = Test();
  obj.list();
}

*/

/*
//calllable classes
//Direct class excess

class Test {
  void call() {
    print("Callable object called"); // simple example
  }
}

void main() {
  Test obj = Test();
  obj(); // directly call the object
}


//dart async await
//synchronous execution of programe

class test {
  Add() {
    print("\n 1");
    print("\n 2");
    print("\n 3");
  }
}

void main() {
  test obj = test();
  obj.Add();
}


//asynchronous execution of programe
class test {
  add() async {
    Future.delayed(Duration(seconds: 5), () => print("line2"));
  }
}

void main() {
  test obj = test();
  obj.add();
  print("line1");
  print("line3");
}
*/


