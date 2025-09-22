import 'package:filter_nearby_shops_client_enquiry_system/screens/sevice_screen.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:filter_nearby_shops_client_enquiry_system/model/shope_model.dart';
import 'package:filter_nearby_shops_client_enquiry_system/services/shop_service.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Shop>> futureShops;
  List<Shop> allShops = [];
  List<Shop> filteredShops = [];
  TextEditingController searchController = TextEditingController();
  TextEditingController filterController = TextEditingController();
  Position? currentPosition;

  bool showFilterInput = false;
  String currentFilter = ""; // "distance" or "rating"

  @override
  void initState() {
    super.initState();
    futureShops = ShopService.loadShops();
    // searchController.addListener(() {
    //   applyFilters();
    // });

    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // ✅ Check if location service is enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      print("⚠️ Location services are disabled.");
      return;
    }

    // ✅ Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("⚠️ Location permission denied");
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      print("⚠️ Location permission permanently denied.");
      return;
    }

    // ✅ Finally get current location
    try {
      currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print(
        "📍 Current Location: ${currentPosition!.latitude}, ${currentPosition!.longitude}",
      );

      setState(() {
        applyFilters(); // location मिळाल्यावर filters apply कर
      });
    } catch (e) {
      print("Location error: $e");
    }
  }

  void applyFilters() {
    String query = searchController.text.toLowerCase();
    List<Shop> temp = allShops.where((shop) {
      return shop.name.toLowerCase().contains(query);
    }).toList();

    if (showFilterInput && filterController.text.isNotEmpty) {
      double value = double.tryParse(filterController.text) ?? 0;
      if (currentFilter == "distance" && currentPosition != null) {
        temp = temp.where((shop) {
          double distanceInKm =
              Geolocator.distanceBetween(
                currentPosition!.latitude,
                currentPosition!.longitude,
                shop.latitude,
                shop.longitude,
              ) /
              1000;
          return distanceInKm <= value;
        }).toList();
      } else if (currentFilter == "rating") {
        temp = temp.where((shop) => shop.rating >= value).toList();
      }
    }

    setState(() {
      filteredShops = temp;
    });
  }

  void showFilterOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.location_on),
              title: Text("Filter by Distance"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  currentFilter = "distance";
                  showFilterInput = true;
                  filterController.clear();
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.star),
              title: Text("Filter by Rating"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  currentFilter = "rating";
                  showFilterInput = true;
                  filterController.clear();
                });
              },
            ),
            ListTile(
              leading: Icon(Icons.clear),
              title: Text("Clear Filters"),
              onTap: () {
                Navigator.pop(context);
                clearFilters();
              },
            ),
          ],
        );
      },
    );
  }

  void clearFilters() {
    setState(() {
      showFilterInput = false;
      currentFilter = "";
      filterController.clear();
      searchController.clear();
      filteredShops = allShops;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Shops")),
      body: FutureBuilder<List<Shop>>(
        future: futureShops,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator()); // ⏳ loader
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("No shops available"));
          }

          // ✅ Shops data loaded
          if (allShops.isEmpty) {
            allShops = snapshot.data!;
            filteredShops = allShops;
            _getCurrentLocation();
          }

          return Column(
            children: [
              // Search TextField
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: "Search by shop name",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              // Filter + Services buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.filter_list),
                        label: Text("Filter"),
                        onPressed: showFilterOptions,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: Icon(Icons.build),
                        label: Text("Services"),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ServicesPage(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Dynamic Filter Input
              if (showFilterInput)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    controller: filterController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: currentFilter == "distance"
                          ? "Enter max distance (km)"
                          : "Enter minimum rating",
                      prefixIcon: Icon(Icons.filter_alt),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (_) => applyFilters(),
                  ),
                ),

              // Shop list
              Expanded(
                child: filteredShops.isEmpty
                    ? Center(child: Text("No shops found"))
                    : ListView.builder(
                        itemCount: filteredShops.length,
                        itemBuilder: (context, index) {
                          final shop = filteredShops[index];
                          double distanceInKm = 0;
                          if (currentPosition != null) {
                            distanceInKm =
                                Geolocator.distanceBetween(
                                  currentPosition!.latitude,
                                  currentPosition!.longitude,
                                  shop.latitude,
                                  shop.longitude,
                                ) /
                                1000;
                          }
                          return ListTile(
                            leading: Text(shop.category),
                            title: Text(shop.name),
                            subtitle: Text(
                              "${shop.address}\n⭐ ${shop.rating}\n📍 ${distanceInKm.toStringAsFixed(2)} km away",
                            ),
                            isThreeLine: true,
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    filterController.dispose();
    super.dispose();
  }
}
