import 'dart:convert';
import 'package:filter_nearby_shops_client_enquiry_system/model/shope_model.dart';
import 'package:flutter/services.dart' show rootBundle;

class ShopService {
  static Future<List<Shop>> loadShops() async {
    // Load file as string
    String jsonString = await rootBundle.loadString(
      'assets/data/shops_indian.json',
    );

    // Decode JSON
    final List<dynamic> jsonData = json.decode(jsonString);

    // Convert to List<Shop>
    return jsonData.map((item) => Shop.fromJson(item)).toList();
  }
}
