import 'package:flutter/material.dart';
import 'package:gmap/location/get_current_location.dart';

void main() {
  runApp(const CurrentLocationFinder());
}

class CurrentLocationFinder extends StatelessWidget {
  const CurrentLocationFinder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      title:'Location Finder App',
      theme:ThemeData(
        primarySwatch:Colors.blue
      ),
      home:MapScreen(),
    );
  }
}