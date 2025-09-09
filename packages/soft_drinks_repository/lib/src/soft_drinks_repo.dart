import 'models/models.dart';

abstract class SoftDrinksRepo {
  Future<List<SoftDrinks>> getSoftDrinks();
}
