import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/contact_model.dart';

class ContactService {
  final CollectionReference contacts =
      FirebaseFirestore.instance.collection("contacts");

  Stream<List<ContactModel>> getContacts() {
    return contacts.orderBy("createdAt", descending: true).snapshots().map(
      (snapshot) {
        return snapshot.docs.map((doc) {
          return ContactModel.fromMap(
            doc.id,
            doc.data() as Map<String, dynamic>,
          );
        }).toList();
      },
    );
  }

  Future<void> addContact(ContactModel contact) async {
    await contacts.add(contact.toMap());
  }

  Future<void> updateContact(ContactModel contact) async {
    await contacts.doc(contact.id).update({
      "name": contact.name,
      "phone": contact.phone,
      "email": contact.email,
      "address": contact.address,
      "updatedAt": DateTime.now(),
    });
  }

  Future<void> deleteContact(String id) async {
    await contacts.doc(id).delete();
  }
}