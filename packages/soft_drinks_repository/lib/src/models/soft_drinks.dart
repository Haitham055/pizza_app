import 'package:soft_drinks_repository/src/entities/soft_drinks_entities.dart';

class SoftDrinks {
  String softDrinksId;
  String picture;
  bool isfreeSugar;
  String name;
  String description;
  int price;
  int discount;

  SoftDrinks({
    required this.softDrinksId,
    required this.picture,
    required this.isfreeSugar,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
  });

  SoftDrinksEntities toEntity() {
    return SoftDrinksEntities(
      softDrinksId: softDrinksId,
      picture: picture,
      isfreeSugar: isfreeSugar,
      name: name,
      description: description,
      price: price,
      discount: discount,
    );
  }

  static SoftDrinks fromEntity(SoftDrinksEntities entity) {
    return SoftDrinks(
      softDrinksId: entity.softDrinksId,
      picture: entity.picture,
      isfreeSugar: entity.isfreeSugar,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      discount: entity.discount,
    );
  }
}
