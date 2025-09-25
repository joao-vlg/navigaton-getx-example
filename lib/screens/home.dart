import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_navigation/screens/second.dart';
import 'package:getx_navigation/screens/third.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // Normal navigation instead of Getx
  goToNext(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Second()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Get Package | Home"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Normal Navigation, no Getx
            ElevatedButton(
              child: Text("Go to Second Page"),
              onPressed: () => goToNext(context)
            ),
            // Navigation using Getx
            // Note: it's much simpler than using Navigator.push(...)
            ElevatedButton(
              child: Text("Go to Third Page"),
              onPressed: () => Get.to(Third()),
            ),
            // 
            ElevatedButton(
              child: Text("Named Route: /fourth"),
              onPressed: () {
                Get.toNamed("/fourth");
              },
            )
          ],
        ),
      )
    );
  }
}