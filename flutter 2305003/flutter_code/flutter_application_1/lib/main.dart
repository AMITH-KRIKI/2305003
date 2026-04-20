import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Whatsapp",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
              letterSpacing: 5,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.blue,
          actions: [
            Icon(Icons.home),
            Icon(Icons.search),
            Icon(Icons.heart_broken),
          ],
          leading: CircleAvatar(
            child: Text(
              "W",
              style: TextStyle(
                color: Colors.red,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),

        body: Column(
          children: [
            Text("Welcome"),
            CircleAvatar(child: Text("W")),
            Container(
              margin: EdgeInsets.all(40),
              padding: EdgeInsets.all(20),
              width: 200,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(20.0),
              ),

              child: Text(
                "Welcome",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 5,
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              width: 250,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(20.0),
              ),

              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.0),

                /* child: Image.asset(
                  "image/amith.jpg",
                  width: 100.0,
                  height: 100.0,
                  fit: BoxFit.cover,
                ),*/
                child: Image.network(
                  "https://imgd.aeplcdn.com/1920x1080/n/cw/ec/192747/m5-exterior-right-front-three-quarter-10.jpeg?isig=0&q=80&q=80",
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            ElevatedButton(
              onPressed: () {},
              child: Text("Click elevated button"),
            ),
            TextButton(onPressed: () {}, child: Text("Click Text button")),
            IconButton(onPressed: () {}, icon: Icon(Icons.home)),
          ],
        ),

        /*body: Center(
          child: Container(
            margin: EdgeInsets.all(40),
            padding: EdgeInsets.all(20),
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.pink,
              borderRadius: BorderRadius.circular(20.0),
            ),

            child: Text(
              "Welcome",
              style: TextStyle(
                color: Colors.white,
                fontSize: 50,
                fontWeight: FontWeight.bold,
                letterSpacing: 5,
              ),
            ),

          ),
        ),*/
      ),
    );
  }
}
