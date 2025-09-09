import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:appetizers_repository/appetizers_repository.dart';

class FirebaseAppetizersRepo extends AppetizersRepo {
  final appetizersCollection =
      FirebaseFirestore.instance.collection('Appetizers');

  Future<List<Appetizers>> getAppetizers() async {
    try {
      return await appetizersCollection.get().then((value) => value.docs
          .map((e) =>
              Appetizers.fromEntity(AppetizersEntities.fromDocument(e.data())))
          .toList());
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
