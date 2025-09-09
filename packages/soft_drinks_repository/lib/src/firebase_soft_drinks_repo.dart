import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:soft_drinks_repository/soft_drinks_repository.dart';

class FirebaseSoftDrinksRepo extends SoftDrinksRepo {
  final softDrinksCollection =
      FirebaseFirestore.instance.collection('SoftDrinks');

  Future<List<SoftDrinks>> getSoftDrinks() async {
    try {
      return await softDrinksCollection.get().then((value) => value.docs
          .map((e) =>
              SoftDrinks.fromEntity(SoftDrinksEntities.fromDocument(e.data())))
          .toList());
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }
}
