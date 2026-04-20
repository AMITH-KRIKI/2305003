import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  //create new user using app
  Map<String, dynamic> newUserData = {"name": "Tom", "email": "tom@gmail.com"};

  //to add record or document in to user collection
  await FirebaseFirestore.instance.collection("user").add(newUserData);

  //retrieving data from Firestore
  QuerySnapshot snapshot = await FirebaseFirestore.instance
      .collection("user")
      .get();

  for (var doc in snapshot.docs) {
    print(doc.data().toString());
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Login());
  }
}
