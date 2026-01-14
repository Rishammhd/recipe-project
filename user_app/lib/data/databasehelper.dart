import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DatabaseHelper {
  final _db = FirebaseFirestore.instance;

  // SEARCHSCREEN
  Stream<QuerySnapshot> searchrecipe(String searched) {
    return _db
        .collection('recipes')
        .where('type', isEqualTo: searched.toLowerCase())
        .snapshots();
  }
  //GET ALL RECIPES

  Stream<QuerySnapshot> getallrecipes() {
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
}
