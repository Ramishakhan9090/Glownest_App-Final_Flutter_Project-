class ServiceModel {
  final String? id;
  String name;
  String description;
  double price;
  int duration;
  String? imageUrl;

  ServiceModel({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    this.imageUrl,
  });

  void updatePrice(double newPrice) {
    price = newPrice;
  }

  void updateDuration(int newDuration) {
    duration = newDuration;
  }

  void updateDetails({String? newName, String? newDescription}) {
    if (newName != null) name = newName;
    if (newDescription != null) description = newDescription;
  }

  // Getters
  String get priceText => "৳$price";
  String get durationText => "$duration min";
}
