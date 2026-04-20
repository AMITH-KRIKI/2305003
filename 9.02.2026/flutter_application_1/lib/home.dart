import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> names = [
      "Amith",
      "Tom",
      "Ayush",
      "Abel",
      "Amith",
      "Tom",
      "Ayush",
      "Abel",
      "Amith",
      "Tom",
      "Ayush",
      "Abel",
    ];

    return Scaffold(
      backgroundColor: Colors.deepPurple.shade200,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('My Home Page!'),
      ),
      body: //const Center(child: Text('Welcome to home page!')),
          /*Column(
        mainAxisAlignment: MainAxisAlignment.center,
        //crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [Container(width: 100, height: 100, color: Colors.white)],
          ),
        ],
      ),*/
          /*Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(width: 100, height: 100, color: Colors.white),
                ],
              ),
            ],
          ),*/
          /*Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: names.map((name) {
              return Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Text(name),
              );
            }).toList(),
          ),*/
          /*ListView(
            children: names.map((name) {
              return Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Text(name),
              );
            }).toList(),
          ),*/
          /*SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: names.map((name) {
                return Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  color: Colors.white,
                  child: Text(name),
                );
              }).toList(),
            ),
          ),*/
          /*
          GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            
            children: names.map((name) {
              return Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                color: Colors.white,
                child: Text(name),
              );
            }).toList(),*/
          /*
          GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 10,
              mainAxisSpacing: 30,
            ),
            children: names
                .map(
                  (name) => Container(
                    width: 100,
                    height: 100,
                    color: Colors.white,
                    child: Center(child: Text(name)),
                  ),
                )
                .toList(),
          ),*/
          GridView.builder(
            itemCount: names.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              return Container(child: Text(names[index]), color: Colors.white);
            },
          ),
    );
  }
}
