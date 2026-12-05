
import 'package:flutter/material.dart';

void main() {
  runApp(MountainGearApp());
}

class MountainGearApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mountain Gear Guide',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Mountain Gear Guide"),
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Text(
                "Welcome to Mountain Gear Guide!",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Find the right equipment for your next hiking or mountaineering adventure.",
                style: TextStyle(fontSize: 16),
              ),

              SizedBox(height: 20),

              Text(
                "Choose Your Activity",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Wrap(
                spacing: 10,
                children: [

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedCategory = "All";
                      });
                    },
                    child: Text("All"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedCategory = "Hiking";
                      });
                    },
                    child: Text("Hiking"),
                  ),

                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        selectedCategory = "Mountaineering";
                      });
                    },
                    child: Text("Mountaineering"),
                  ),

                ],
              ),

              SizedBox(height: 20),

              Text(
                "Recommended Gear",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              if (selectedCategory == "All" ||
                  selectedCategory == "Hiking")
                gearCard(
                  "Hiking Backpack",
                  "A backpack that can carry food, water, clothing, and other supplies.",
                  Icons.backpack,
                ),

              if (selectedCategory == "All" ||
                  selectedCategory == "Hiking")
                gearCard(
                  "Hiking Boots",
                  "Comfortable boots with good grip for walking on trails.",
                  Icons.hiking,
                ),

              if (selectedCategory == "All" ||
                  selectedCategory == "Hiking")
                gearCard(
                  "Water Bottle",
                  "Bring enough water to stay hydrated during your hike.",
                  Icons.water_drop,
                ),

              if (selectedCategory == "All" ||
                  selectedCategory == "Mountaineering")
                gearCard(
                  "Climbing Helmet",
                  "A helmet helps protect your head while climbing.",
                  Icons.sports_martial_arts,
                ),

              if (selectedCategory == "All" ||
                  selectedCategory == "Mountaineering")
                gearCard(
                  "Mountaineering Boots",
                  "Special boots designed for cold weather and snowy terrain.",
                  Icons.terrain,
                ),

              if (selectedCategory == "All" ||
                  selectedCategory == "Mountaineering")
                gearCard(
                  "Ice Axe",
                  "A technical tool used on certain snow and ice routes. Learn to use it with a qualified instructor.",
                  Icons.ac_unit,
                ),

              if (selectedCategory == "All")
                gearCard(
                  "First Aid Kit",
                  "A useful item to bring on outdoor adventures.",
                  Icons.medical_services,
                ),

              SizedBox(height: 20),

              Text(
                "Outdoor Safety Tips",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              Text("• Check the weather before leaving."),
              Text("• Bring enough food and water."),
              Text("• Tell someone where you are going."),
              Text("• Choose a route that matches your experience."),
              Text("• Get proper training before technical climbing."),

              SizedBox(height: 30),

              Center(
                child: Text(
                  "Mountain Gear Guide",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget gearCard(String name, String description, IconData icon) {

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(15),

        child: Row(
          children: [

            Icon(
              icon,
              size: 40,
              color: Colors.green[800],
            ),

            SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(description),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
 
