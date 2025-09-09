import 'package:appetizers_repository/src/entities/entities.dart';

class Appetizers {
  String appetizersId;
  String picture;

  String name;
  String description;
  int price;
  int discount;

  Appetizers({
    required this.appetizersId,
    required this.picture,
    required this.name,
    required this.description,
    required this.price,
    required this.discount,
  });

  AppetizersEntities toEntity() {
    return AppetizersEntities(
      appetizersId: appetizersId,
      picture: picture,
      name: name,
      description: description,
      price: price,
      discount: discount,
    );
  }

  static Appetizers fromEntity(AppetizersEntities entity) {
    return Appetizers(
      appetizersId: entity.appetizersId,
      picture: entity.picture,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      discount: entity.discount,
    );
  }
}
