import 'package:flutter/material.dart';
import 'package:flutter_application_1/drawer1.dart';
import 'package:flutter_application_1/nextpage.dart';
import 'package:flutter_application_1/statefull.dart';

class Tab1 extends StatelessWidget {
  const Tab1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabs Demo'),
        bottom: const TabBar(
          tabs: [
            Tab(icon: Icon(Icons.directions_car), text: 'Car'),
            Tab(icon: Icon(Icons.directions_bike), text: 'Bike'),
            Tab(icon: Icon(Icons.directions_transit), text: 'Transit'),
          ],
        ),
      ),
      body: TabBarView(children: [Nextpage(), Statefull(), Drawer1()]),
    );
  }
}
