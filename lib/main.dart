import 'package:ecommerce_furniture_app/screens/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart'; // Import the package

void main() {
  runApp(
    DevicePreview(
      enabled: true, // Set to false to disable preview
      builder: (context) => const FurnitureApp(), 
    ),
  );
}

class FurnitureApp extends StatelessWidget {
  const FurnitureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // These three lines are required for Device Preview to work correctly
      useInheritedMediaQuery: true, 
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      
      debugShowCheckedModeBanner: false,
      title: 'Furniture App',
      home: Homescreen(),
    );
  }
}

