import 'package:cloud_firestore/cloud_firestore.dart';

class ContactModel {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String address;

  ContactModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.address,
  });

  factory ContactModel.fromMap(String id, Map<String, dynamic> data) {
    return ContactModel(
      id: id,
      name: data["name"] ?? "",
      phone: data["phone"] ?? "",
      email: data["email"] ?? "",
      address: data["address"] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "name": name,
      "phone": phone,
      "email": email,
      "address": address,
      "createdAt": FieldValue.serverTimestamp(),
    };
  }
}