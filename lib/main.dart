import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "FindIt AI",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController controller = TextEditingController();
  TextEditingController locationController = TextEditingController();
  List results = [];

  double userLat = 13.0827;
  double userLng = 80.2707;

  @override
  void initState() {
    super.initState();
    getLocation();
  }

  Future<void> getLocation() async {
    LocationPermission permission = await Geolocator.requestPermission();

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    userLat = position.latitude;
    userLng = position.longitude;
  }

  Map<String, String> processQuery(String query) {
    query = query.toLowerCase();

    String category = "general";

    if (query.contains("milk") ||
        query.contains("cheese") ||
        query.contains("curd") ||
        query.contains("yakult") ||
        query.contains("paneer")) {
      category = "dairy";
    } else if (query.contains("water") || query.contains("bottle")) {
      category = "beverages";
    } else if (query.contains("coke") ||
        query.contains("pepsi") ||
        query.contains("7up") ||
        query.contains("campa") ||
        query.contains("cavin's") ||
        query.contains("bovonto") ||
        query.contains("drink")) {
      category = "beverages";
    } else if (query.contains("chips") || query.contains("snacks")) {
      category = "snacks";
    } else if (query.contains("medicine") ||
        query.contains("sanitary napkins") ||
        query.contains("tablet")) {
      category = "pharmacy";
    } else if (query.contains("phone") ||
        query.contains("power bank") ||
        query.contains("earphones") ||
        query.contains("laptop")) {
      category = "electronics";
    }

    String subtype = "";

    if (query.contains("water")) subtype = "Water";
    if (query.contains("coke") || query.contains("pepsi")) {
      subtype = "Soft Drinks";
    }
    if (query.contains("milk")) subtype = "Milk";

    return {"category": category, "subtype": subtype};
  }

  List<Map<String, dynamic>> stores = [
    {"name": "Snack Zone", "type": "snacks", "area": "Anna Nagar", "distance": 0.8, "rating": 4.2},
    {"name": "Reliance Smart", "type": "general", "area": "Anna Nagar", "distance": 1.1, "rating": 4.3},
    {"name": "Aavin Store", "type": "dairy", "area": "Anna Nagar", "distance": 0.9, "rating": 4.5},
    {"name": "Cool Drinks Hub", "type": "beverages", "area": "Anna Nagar", "distance": 1.3, "rating": 4.1},
    {"name": "Apollo Pharmacy", "type": "pharmacy", "area": "Anna Nagar", "distance": 1.0, "rating": 4.4},

    {"name": "Saravana Stores", "type": "general", "area": "T Nagar", "distance": 0.7, "rating": 4.2},
    {"name": "more supermarket", "type": "dairy", "area": "T Nagar", "distance": 1.2, "rating": 4.3},
    {"name": "juice kadai", "type": "beverages", "area": "T Nagar", "distance": 0.9, "rating": 4.3},
    {"name": "MedPlus", "type": "pharmacy", "area": "T Nagar", "distance": 1.0, "rating": 4.5},
    {"name": "Poorvika Mobiles", "type": "electronics", "area": "T Nagar", "distance": 1.4, "rating": 4.4},

    {"name": "sriram Pharmacy", "type": "pharmacy", "area": "Adyar", "distance": 1.1, "rating": 4.6},
    {"name": "kowshik's corner", "type": "beverages", "area": "Adyar", "distance": 1.3, "rating": 4.2},
    {"name": "singapore hub", "type": "general", "area": "Adyar", "distance": 0.8, "rating": 4.2},
    {"name": "Crunchy Bites", "type": "snacks", "area": "Adyar", "distance": 1.0, "rating": 4.2},
    {"name": "Aavin Store", "type": "dairy", "area": "Adyar", "distance": 1.2, "rating": 4.5},

    {"name": "Croma", "type": "electronics", "area": "Velachery", "distance": 1.5, "rating": 4.3},
    {"name": "Reliance Digital", "type": "electronics", "area": "Velachery", "distance": 1.7, "rating": 4.5},
    {"name": "Tasty Treats", "type": "snacks", "area": "Velachery", "distance": 1.3, "rating": 4.3},
    {"name": "Coca Cola Corner", "type": "beverages", "area": "Velachery", "distance": 1.1, "rating": 4.1},
    {"name": "Aavin Store", "type": "dairy", "area": "Velachery", "distance": 0.9, "rating": 4.5},

    {"name": "Koyambedu market", "type": "general", "area": "Koyambedu", "distance": 0.5, "rating": 4.2},
    {"name": "krishna stores", "type": "general", "area": "Koyambedu", "distance": 0.6, "rating": 4.3},
    {"name": "Juice Junction", "type": "beverages", "area": "Koyambedu", "distance": 0.9, "rating": 4.2},
    {"name": "cake point", "type": "snacks", "area": "Koyambedu", "distance": 1.0, "rating": 4.1},
  ];

  void search() {
    String query = controller.text.trim().toLowerCase();
    String location = locationController.text.toLowerCase();

    Map<String, String> ai = processQuery(query);

    var filtered = stores.where((store) {
      bool matchesLocation = location.isEmpty
          ? true
          : store["area"].toLowerCase().contains(location);

      bool matchesCategory = query.isEmpty
          ? true
          : store["type"] == ai["category"];

      return matchesLocation && matchesCategory;
    }).toList();

    filtered.sort((a, b) => a["distance"].compareTo(b["distance"]));

    setState(() {
      results = filtered;
    });
  }

  Widget y2kCard(var store) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFE6D9FF),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade200,
            offset: Offset(4, 4),
            blurRadius: 6,
          )
        ],
      ),
      child: ListTile(
        leading: Icon(Icons.store, color: Colors.purple),
        title: Text(
          store["name"],
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          "${store["area"]} • ${store["distance"]} km • ⭐ ${store["rating"]}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFDCCBFF),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Text(
                "FindIt AI",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              SizedBox(height: 15),

            
              TextField(
  controller: locationController,
  onChanged: (value) {
    search();
  },
  decoration: InputDecoration(
    hintText: "Enter location...",
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    prefixIcon: Icon(Icons.location_on),
  ),
),

              SizedBox(height: 10),

              
              TextField(
  controller: controller,
  onChanged: (value) {
    search();
  },
  decoration: InputDecoration(
    hintText: "Search products....",
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    suffixIcon: Icon(Icons.search),
  ),
),

              SizedBox(height: 15),

              Expanded(
                child: ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    return y2kCard(results[index]);
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}