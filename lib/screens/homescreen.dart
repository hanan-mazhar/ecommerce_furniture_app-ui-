import 'package:ecommerce_furniture_app/screens/CategoryScreen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';


class Homescreen extends StatelessWidget{
  const Homescreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 238, 232, 232),
      body: SafeArea(child: SingleChildScrollView(
        child: Column(
          children: [
            Header(),
            SizedBox(height: 10,),
            Tapbar(),
            Category(context),
            SizedBox(height: 6,),
            _Products()



















          
          ],
        ),
      )),

    );
  }

Widget Header(){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Our Product',style: TextStyle(
          fontSize: 30,
          color: Colors.black54,
          fontWeight: FontWeight.bold
        ),),
        Neumorphic(
          padding: EdgeInsets.symmetric(horizontal: 5,vertical: 4),
          style: NeumorphicStyle(
            
            shape: NeumorphicShape.flat,
            color: Colors.white,
            intensity:1,
            boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(10))
          ),
          child: Icon(Icons.search,size: 40,),
        )
    
    
      ],
    ),
  );
}
Widget Tapbar(){
  return DefaultTabController(
      length: 4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            unselectedLabelColor: Colors.black54,
            labelColor: Colors.black,
            indicatorColor: Colors.black87,
            indicatorSize: TabBarIndicatorSize.label,
            dividerColor: Colors.transparent,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            tabs:  [
              Tab(text: 'Chair'),
              Tab(text: 'Sofa'),
              Tab(text: 'Bed'),
              Tab(text: 'Table'),
            ],
          ),
          // This is where your furniture items will be displayed
           SizedBox(
            height: 350, // Give it a specific height or use Expanded
            child: TabBarView(
              children: [
                ChairSection(),
               
                SofaSection(),
                Center(child: Text("Bed List")),
                Center(child: Text("Table List")),
              ],
            ),
          ),
        ],
      ),
    );
  }


Widget ChairSection() {
  List<Map<String, dynamic>> chairs = [
    {
      "name": "Eiffel Manager Chair",
      "image": "assets/images/Chair1.jpg",
      "price": "35,000",
    },
    {
      "name": "Nordic Velvet Armchair",
      "image": "assets/images/Chair2.jpg",
      "price": "22,500",
    },
    {
      "name": "Onyx Executive Chair",
      "image": "assets/images/Chair3.jpg",
      "price": "48,000",
    },
    {
      "name": "Scandi Easy Chair",
      "image": "assets/images/Chair4.jpg",
      "price": "42,000",
    },
    {
      "name": "Cuddle Cloud Lounge",
      "image": "assets/images/Chair5.jpg",
      "price": "55,000",
    },
    {
      "name": "Modern Task Chair",
      "image": "assets/images/Chair6.jpg",
      "price": "18,500",
    },
  ];

  return SizedBox(
  height: 380, // Height thori barhai hai taake button niche se cut na ho
  child: ListView.builder(
    itemCount: chairs.length,
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
    itemBuilder: (context, index) {
      final chair = chairs[index];
      return Stack(
        children: [
          // Main Card
          Container(
            width: 260,
            margin: const EdgeInsets.only(right: 25, bottom: 15), // Right aur bottom margin button ke liye
            child: Neumorphic(
              style: NeumorphicStyle(
                shape: NeumorphicShape.flat,
                boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(20)),
                depth: 8,
                lightSource: LightSource.topLeft,
                color: Colors.white,
                intensity: 1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      child: Image.asset(chair['image'], fit: BoxFit.contain),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chair['name'],
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Rs. ${chair['price']}",
                            style: TextStyle(fontSize: 16, color: Colors.grey[800], fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Cart Button Positioned
          Positioned(
            bottom: 2, // Card ke edge se thora upar
            right: 46, // Card ke edge par
            child: Neumorphic(
              style: NeumorphicStyle(
                depth: 4,
                boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(12)),
                color: const Color(0xFF353545), // Dark color jaisa aapki image mein hai
              ),
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ),
          ),
        ],
      );
    },
  ),
);
}

Widget SofaSection() {
  List<Map<String, dynamic>> chairs = [
    {
      "name": "Eiffel Manager Sofa",
      "image": "assets/images/Sofa1.jpg",
      "price": "35,000",
    },
    {
      "name": "Nordic Velvet Sofa",
      "image": "assets/images/Sofa2.jpg",
      "price": "22,500",
    },
    {
      "name": "Onyx Executive Sofa",
      "image": "assets/images/Sofa3.jpg",
      "price": "48,000",
    },
    {
      "name": "Scandi Easy Sofa",
      "image": "assets/images/Sofa4.jpg",
      "price": "42,000",
    },
    {
      "name": "Cuddle Cloud Sofa",
      "image": "assets/images/Sofa5.jpg",
      "price": "55,000",
    },
    {
      "name": "Modern Task Sofa",
      "image": "assets/images/Sofa6.jpg",
      "price": "18,500",
    },
  ];

  return SizedBox(
  height: 380, // Height thori barhai hai taake button niche se cut na ho
  child: ListView.builder(
    itemCount: chairs.length,
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
    itemBuilder: (context, index) {
      final chair = chairs[index];
      return Stack(
        children: [
          // Main Card
          Container(
            width: 260,
            margin: const EdgeInsets.only(right: 25, bottom: 15), // Right aur bottom margin button ke liye
            child: Neumorphic(
              style: NeumorphicStyle(
                shape: NeumorphicShape.flat,
                boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(20)),
                depth: 8,
                lightSource: LightSource.topLeft,
                color: Colors.white,
                intensity: 1,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      child: Image.asset(chair['image'], fit: BoxFit.contain),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            chair['name'],
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            "Rs. ${chair['price']}",
                            style: TextStyle(fontSize: 16, color: Colors.grey[800], fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Cart Button Positioned
          Positioned(
            bottom: 2, // Card ke edge se thora upar
            right: 46, // Card ke edge par
            child: Neumorphic(
              style: NeumorphicStyle(
                depth: 4,
                boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(12)),
                color: const Color(0xFF353545), // Dark color jaisa aapki image mein hai
              ),
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.add_shopping_cart,
                  color: Colors.white,
                  size: 25,
                ),
              ),
            ),
          ),
        ],
      );
    },
  ),
);
}
Widget Category(BuildContext context){
  List Category=[
    'Chair',
    'Sofa',
    'Bed',
    'Table'
  ];
  return SizedBox(height: 70,
  child: ListView.builder(
    itemCount: Category.length,
    scrollDirection: Axis.horizontal,
    itemBuilder: (context,index){
    final  Cate=Category[index];
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Categoryscreen(name: Cate,)));
        },
        child: SizedBox(
        height: MediaQuery.of(context).size.height/20,
        width: MediaQuery.of(context).size.width/4,
        child: Neumorphic(
          
          style: NeumorphicStyle(
            
            shape: NeumorphicShape.flat,
            intensity: 1,
            depth: 4,
            lightSource: LightSource.top,
            color: Colors.white,
            boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(20))
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(Cate,style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black54
              
              
            ),textAlign: TextAlign.center,
            
            ),
          ),
        ),
          ),
      ),
    );
  })
  );
}

Widget _Products(){
  List Productlist=[
    {
      "name": "Eiffel Manager Sofa",
      "image": "assets/images/Sofa1.jpg",
      "price": "35,000",
    },
    {
      "name": "Nordic Velvet Sofa",
      "image": "assets/images/Sofa2.jpg",
      "price": "22,500",
    },
    {
      "name": "Onyx Executive Sofa",
      "image": "assets/images/Sofa3.jpg",
      "price": "48,000",
    },
     {
      "name": "Scandi Easy Chair",
      "image": "assets/images/Chair4.jpg",
      "price": "42,000",
    },
    {
      "name": "Cuddle Cloud Lounge",
      "image": "assets/images/Chair5.jpg",
      "price": "55,000",
    },
    {
      "name": "Modern Task Chair",
      "image": "assets/images/Chair6.jpg",
      "price": "18,500",
    },
    {
      "name": "Scandi Easy Sofa",
      "image": "assets/images/Sofa4.jpg",
      "price": "42,000",
    },
    {
      "name": "Cuddle Cloud Sofa",
      "image": "assets/images/Sofa5.jpg",
      "price": "55,000",
    },
    {
      "name": "Modern Task Sofa",
      "image": "assets/images/Sofa6.jpg",
      "price": "18,500",
    },
    


  ];
  return  ListView.builder(
    itemCount: Productlist.length,
    shrinkWrap: true,
    itemBuilder: (context,index){
    final Product=Productlist[index];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 9),
  
      child: ListTile(
        
        leading: Neumorphic(
          style: NeumorphicStyle(
            shape: NeumorphicShape.flat,
            color: Colors.white,
            boxShape: NeumorphicBoxShape.roundRect(BorderRadius.circular(20))
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,),
            child: Image.asset(Product['image'],fit: BoxFit.cover,height: 100,width: 70,),
          ),
        ),
        title: Text(Product['name'],style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700
        ),),
        subtitle: Text('Chair'),
        trailing: Text( "Rs. ${Product['price']}",style: TextStyle(fontSize: 16, color: Colors.grey[800], fontWeight: FontWeight.w600),
                          
                      ),
      ),
    );
  
  });
}
}