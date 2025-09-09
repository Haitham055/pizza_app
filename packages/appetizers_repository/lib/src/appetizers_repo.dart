import 'models/models.dart';

abstract class AppetizersRepo {
  Future<List<Appetizers>> getAppetizers();
}
