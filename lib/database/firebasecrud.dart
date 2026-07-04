import 'package:cloud_firestore/cloud_firestore.dart';

class Firebasecrud {
  final CollectionReference object = FirebaseFirestore.instance.collection(
    'notes',
  );

  Future<void> add(String Title, String Details) {
    return object.add({"title": Title, "detail": Details});
  }

  Stream<QuerySnapshot> Reading() {
    return object.snapshots();
  }

  Future<void> update(String Title, String Details, String id) {
    return object.doc(id).update({"title": Title, "detail": Details});
  }

  Future<void> deleteData(String id) {
    return object.doc(id).delete();
  }
}
