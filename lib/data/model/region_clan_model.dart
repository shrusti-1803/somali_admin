import 'package:cloud_firestore/cloud_firestore.dart';

class RegionClanModel {
  final String id;
  final String name;

  const RegionClanModel({required this.id, required this.name});

  RegionClanModel copyWith({String? name}) {
    return RegionClanModel(id: id, name: name ?? this.name);
  }

  factory RegionClanModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RegionClanModel(id: doc.id, name: data['name'] ?? '');
  }

  factory RegionClanModel.fromJson(Map<String, dynamic> json) {
    return RegionClanModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
