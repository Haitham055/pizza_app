import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';
import 'package:user_repository/src/entities/user_entity.dart';
import 'package:user_repository/src/models/user.dart';
import 'package:user_repository/user_repository.dart';

class FirebaseUserRebo implements UserRepository {
  final FirebaseAuth _firebaseAuth;
  final usersCollection = FirebaseFirestore.instance.collection('users');

  /// 🆕 نخزن آخر مستخدم
  final BehaviorSubject<MyUser?> _userSubject =
      BehaviorSubject<MyUser?>.seeded(MyUser.empty);

  FirebaseUserRebo({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance {
    // Listen لمتابعة تغييرات المستخدم من FirebaseAuth
    _firebaseAuth.authStateChanges().listen((firebaseUser) async {
      if (firebaseUser == null) {
        _userSubject.add(MyUser.empty);
      } else {
        final doc = await usersCollection.doc(firebaseUser.uid).get();
        final myUser =
            MyUser.fromEntity(MyUserEntity.fromDocument(doc.data()!));
        _userSubject.add(myUser);
      }
    });
  }

  /// 🆕 getter للوصول لآخر مستخدم
  @override
  MyUser? get currentUser => _userSubject.value;

  @override
  Future<void> logOut() async {
    await _firebaseAuth.signOut();
    _userSubject.add(MyUser.empty); // نحدث القيم بعد الخروج
  }

  @override
  Future<void> setUserData(MyUser myUser) async {
    try {
      await usersCollection
          .doc(myUser.userId)
          .set(myUser.toEntity().toDocument());
      _userSubject.add(myUser); // تحديث آخر مستخدم
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<void> signIn(String email, String password) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Future<MyUser> signUp(MyUser myUser, String password) async {
    try {
      UserCredential user = await _firebaseAuth.createUserWithEmailAndPassword(
        email: myUser.email,
        password: password,
      );
      myUser.userId = user.user!.uid;
      _userSubject.add(myUser); // تحديث آخر مستخدم
      return myUser;
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  @override
  Stream<MyUser?> get user =>
      _userSubject.stream; // Stream دايمًا يحتفظ بالقيمة الأخيرة
}
