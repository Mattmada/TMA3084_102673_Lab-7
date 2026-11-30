import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('services');

  Stream<List<ServiceItem>> streamServices() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (QuerySnapshot<Map<String, dynamic>> snapshot) => snapshot.docs
              .map(
                (QueryDocumentSnapshot<Map<String, dynamic>> doc) =>
                    ServiceItem.fromFirestore(doc),
              )
              .toList(),
        );
  }

  Future<void> addService({
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _collection.add(<String, dynamic>{
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateService({
    required String id,
    required String title,
    required String description,
    required String iconKey,
  }) async {
    await _collection.doc(id).update(<String, dynamic>{
      'title': title.trim(),
      'description': description.trim(),
      'icon': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteService(String id) async {
    await _collection.doc(id).delete();
  }
}
