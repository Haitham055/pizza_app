class SoftDrinksEntities {
  String softDrinksId;
  String picture;
  bool isfreeSugar;
  String name;
  String description;
  int price;
  int discount;

  SoftDrinksEntities({
    required this.softDrinksId,
    required this.picture,
    required this.isfreeSugar,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
  });

  Map<String, Object> toDocument() {
    return {
      'softDrinksId': softDrinksId,
      'picture': picture,
      'isfreeSugar': isfreeSugar,
      'name': name,
      'description': description,
      'price': price,
      'discount': discount,
    };
  }

  static SoftDrinksEntities fromDocument(Map<String, dynamic> doc) {
    return SoftDrinksEntities(
      softDrinksId: doc['softDrinksId'],
      picture: doc['picture'],
      isfreeSugar: doc['isfreeSugar'],
      name: doc['name'],
      description: doc['description'],
      price: doc['price'],
      discount: doc['discount'],
    );
  }
}
