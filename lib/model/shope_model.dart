class Shop {
  final String id;
  final String name;
  final String category;
  final double latitude;
  final double longitude;
  final double rating;
  final String address;
  final String phone;

  Shop({
    required this.id,
    required this.name,
    required this.category,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.address,
    required this.phone,
  });

  // Factory to create from JSON
  factory Shop.fromJson(Map<String, dynamic> json) {
    return Shop(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      address: json['address'],
      phone: json['phone'],
    );
  }

  // Convert to JSON (optional)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'address': address,
      'phone': phone,
    };
  }
}
