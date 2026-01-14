import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DataHelper {
  final _db = FirebaseFirestore.instance;
  //ADD RECIPE
  Future<void> addrecipe({
    required String name,
    required String imageurl,
    required profilepicture,
    required description,
    required authorname,
    required type,
  }) async {
    await _db.collection('recipes').add({
      'name': name,
      'imageurl': imageurl,
      'profilepicture': profilepicture,
      'description': description,
      'authorname': authorname,
      'createdat': FieldValue.serverTimestamp(),
      'likescount': 0,
      'likedby': [],
      'type': type,
    });
  }

  // SEARCHSCREEN
  Stream<QuerySnapshot> searchrecipe(String searched) {
    return _db
        .collection('recipes')
        .where('type', isEqualTo: searched.toLowerCase())
        .snapshots();
  }

  //GET RECIPES
  Stream<QuerySnapshot> getrecipes() {
    return _db
        .collection('recipes')
        .orderBy('createdat', descending: true)
        .snapshots();
  }

  //LIKE COUNT
  Future<void> likecount(String recipeid, List likedby) async {
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final data = _db.collection('recipes').doc(recipeid);
    //unlike
    if (likedby.contains(userId)) {
      await data.update({
        'likescount': FieldValue.increment(-1),
        'likedby': FieldValue.arrayRemove([userId]),
      });
    } else {
      //like
      await data.update({
        'likescount': FieldValue.increment(1),
        'likedby': FieldValue.arrayUnion([userId]),
      });
    }
  }

  // UPDATE RECIPE
  Future<void> updaterecipe({
    required String id,
    required String name,
    required String imageurl,
    required profilepicture,
    required description,
    required authorname,
    required type,
  }) async {
    await _db.collection('recipes').doc(id).update({
      'name': name,
      'imageurl': imageurl,
      'profilepicutre': profilepicture,
      'description': description,
      "authorname": authorname,
      "type": type,
    });
  }

  Future<void> deleterecipe(String id) async {
    await _db.collection('recipes').doc(id).delete();
  }
}
