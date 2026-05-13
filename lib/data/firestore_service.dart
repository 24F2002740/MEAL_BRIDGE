import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference donations =
      FirebaseFirestore.instance.collection('donations');

  // ADD donation
  Future<void> addDonation({
    required String name,
    required String food,
    required int quantity,
    required String location,
  }) async {
    await donations.add({
      'name': name,
      'food': food,
      'quantity': quantity,
      'location': location,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // GET donations (LIVE)
  Stream<QuerySnapshot> getDonations() {
    return donations.orderBy('timestamp', descending: true).snapshots();
  }
}