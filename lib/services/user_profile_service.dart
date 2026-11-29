import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserProfileService {
  UserProfileService._();

  static Future<void> saveUserRecord(User user, {String? name}) async {
    final reference = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid);
    final existing = await reference.get();
    final timestamp = FieldValue.serverTimestamp();
    final data = <String, Object?>{
      'uid': user.uid,
      'email': user.email,
      'name': name ?? user.displayName,
      'photoUrl': user.photoURL,
      'phoneNumber': user.phoneNumber,
      'isAnonymous': user.isAnonymous,
      'providers': user.providerData
          .map((provider) => provider.providerId)
          .toSet()
          .toList(),
      'lastLoginAt': timestamp,
      'updatedAt': timestamp,
    };

    if (!existing.exists) {
      data['createdAt'] = timestamp;
    }

    await reference.set(data, SetOptions(merge: true));
  }
}
