import 'package:cloud_firestore/cloud_firestore.dart';

class FmsModel {
  String? id;
  String? name;

  FmsModel({required this.id, required this.name});

  FmsModel copyWith({String? id, String? name}) {
    return FmsModel(id: id ?? this.id, name: name ?? this.name);
  }

  FmsModel.fromDocument({required DocumentSnapshot doc}) {
    final data = doc.data() as Map<String, dynamic>;
    id = doc.id;
    name = data["name"] ?? "";
  }
}
