class TreeModel {
  final String id;
  final String name;
  final String scientificName;
  final String description;
  final double price;
  final String imageUrl;
  final double co2Absorption; // kg CO2 per year
  final double oxygenProduction; // kg O2 per year
  final String location;
  final double latitude;
  final double longitude;
  final String category;
  final int minAge;
  final int maxAge;
  final List<String> benefits;
  final bool isAvailable;
  final String perhutaniId;

  TreeModel({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.co2Absorption,
    required this.oxygenProduction,
    required this.location,
    required this.latitude,
    required this.longitude,
    required this.category,
    required this.minAge,
    required this.maxAge,
    required this.benefits,
    required this.isAvailable,
    required this.perhutaniId,
  });

  factory TreeModel.fromJson(Map<String, dynamic> json) {
    return TreeModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientific_name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      imageUrl: json['image_url'] ?? '',
      co2Absorption: (json['co2_absorption'] ?? 0).toDouble(),
      oxygenProduction: (json['oxygen_production'] ?? 0).toDouble(),
      location: json['location'] ?? '',
      latitude: (json['latitude'] ?? 0).toDouble(),
      longitude: (json['longitude'] ?? 0).toDouble(),
      category: json['category'] ?? '',
      minAge: json['min_age'] ?? 0,
      maxAge: json['max_age'] ?? 0,
      benefits: List<String>.from(json['benefits'] ?? []),
      isAvailable: json['is_available'] ?? true,
      perhutaniId: json['perhutani_id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'scientific_name': scientificName,
      'description': description,
      'price': price,
      'image_url': imageUrl,
      'co2_absorption': co2Absorption,
      'oxygen_production': oxygenProduction,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'category': category,
      'min_age': minAge,
      'max_age': maxAge,
      'benefits': benefits,
      'is_available': isAvailable,
      'perhutani_id': perhutaniId,
    };
  }
}

class TreeCategory {
  final String id;
  final String name;
  final String icon;
  final String description;

  TreeCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
  });
}