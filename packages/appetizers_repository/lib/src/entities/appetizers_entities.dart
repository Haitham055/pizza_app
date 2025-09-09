class AppetizersEntities {
  String appetizersId;
  String picture;
  String name;
  String description;
  int price;
  int discount;

  AppetizersEntities({
    required this.appetizersId,
    required this.picture,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
  });

  Map<String, Object> toDocument() {
    return {
      'appetizersId': appetizersId,
      'picture': picture,
      'name': name,
      'description': description,
      'price': price,
      'discount': discount,
    };
  }

  static AppetizersEntities fromDocument(Map<String, dynamic> doc) {
    return AppetizersEntities(
      appetizersId: doc['appetizersId'],
      picture: doc['picture'],
      name: doc['name'],
      description: doc['description'],
      price: doc['price'],
      discount: doc['discount'],
    );
  }
}
