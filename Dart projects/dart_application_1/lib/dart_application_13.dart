/*
//craeting and listening to a stream

import 'dart:async';

void main() async {
  Stream<int> countStream(int max) async* {
    for (int i = 1; i <= max; i++) {
      await Future.delayed(Duration(seconds: 5));
      yield i; //emit next value
    }
  }

  final myStream = countStream(3);

  //listening to the stream

  myStream.listen(
    (data) => print("Data recived: $data"),
    onError: (err) => print('Error: $err'),
    onDone: () => print('Stream closed'),
  );
}


import 'dart:async';

void main() {
  // 1. Create a StreamController with broadcast so multiple listeners can subscribe
  final controller = StreamController<String>.broadcast();

  // 2. Get the stream from the controller and listen
  final subscription1 = controller.stream.listen(
    (data) => print("Listener 1 received: $data"),
    onError: (err) => print("Listener 1 error: $err"),
    onDone: () => print("Listener 1 stream closed"),
  );

  final subscription2 = controller.stream.listen(
    (data) => print("Listener 2 received: $data"),
    onError: (err) => print("Listener 2 error: $err"),
    onDone: () => print("Listener 2 stream closed"),
  );

  // 3. Add data to stream (broadcast to all listeners)
  controller.sink.add("Hello");
  controller.sink.add("World");

  // 4. Close the stream (triggers 'onDone' for listeners)
  controller.close();
}
*/

//manipulate the stream using operators
import 'dart:async';

void main() async {
  // 1. Create a raw stream from a list
  Stream<int> countStream = Stream.fromIterable([
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
  ]);

  // 2. Manipulate the stream: for example, filter even numbers and double them
  Stream<int> transformedStream = countStream
      .where((x) => x % 2 == 0) // only even numbers
      .map((x) => x * 2); // double each number

  // 3. Listen to the manipulated stream
  print("Starting stream processing...");
  await for (var event in transformedStream) {
    print(event);
  }
  print("Stream completed");
}
