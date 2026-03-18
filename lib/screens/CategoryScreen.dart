import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';

class Categoryscreen extends StatelessWidget {
  final String name;
  const Categoryscreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 238, 232, 232),
      body: SafeArea(
        child: Column(
          children: [
            CategoryHeadericon(context),
            const SizedBox(height: 10),
            // Expanded zaroori hai taake GridView poori bachi hui jagah le le
            Expanded(child: imagesGrid()), 
          ],
        ),
      ),
    );
  }

  Widget CategoryHeadericon(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, size: 30),
          ),
          Text(
            name,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          Neumorphic(
            style: NeumorphicStyle(
              shape: NeumorphicShape.flat,
              color: Colors.white,
              intensity: 1,
              lightSource: LightSource.bottom,
              boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(15)),
            ),
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.shopping_cart, size: 28),
            ),
          )
        ],
      ),
    );
  }
Widget imagesGrid() {
  Map<String, List<String>> productData = {
    'Chair': ["assets/images/Chair1.jpg", "assets/images/Chair2.jpg", "assets/images/Chair3.jpg", "assets/images/Chair4.jpg", "assets/images/Chair5.jpg", "assets/images/Chair6.jpg"],
    'Sofa': ["assets/images/Sofa1.jpg", "assets/images/Sofa2.jpg", "assets/images/Sofa3.jpg", "assets/images/Sofa4.jpg", "assets/images/Sofa5.jpg", "assets/images/Sofa6.jpg"],
  };

  List<String> currentList = productData[name] ?? [];

  return GridView.builder(
    padding: const EdgeInsets.all(15),
    itemCount: currentList.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 0.7, // Isse cards ki base height set hogi
    ),
    itemBuilder: (context, index) {
      // Masonry effect ke liye: Har dusre card ko thora niche push karein
      double topPadding = (index % 2 == 0) ? 0 : 30;
      double bottomPadding = (index % 2 == 0) ? 30 : 0;

      return Padding(
        padding: EdgeInsets.only(top: topPadding, bottom: bottomPadding),
        child: Neumorphic(
          style: NeumorphicStyle(
            shape: NeumorphicShape.flat,
            color: Colors.white,
            intensity: 1,
            depth: 8,
            boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(20)),
          ),
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Image.asset(
                    currentList[index],
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  children: [
                    Text(
                      "$name ${index + 1}",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const Text(
                      "Rs. 25,000", // Example Price
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}}