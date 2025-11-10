import 'package:cloud_firestore/cloud_firestore.dart';

class PresidentModel {
  final String id;
  final String name;
  final String image;
  final String clan;
  final String region;
  final String party;
  final int votes;

  PresidentModel({
    required this.id,
    required this.name,
    required this.image,
    required this.clan,
    required this.region,
    required this.party,
    required this.votes,
  });

  PresidentModel copyWith({
    String? name,
    String? image,
    String? clan,
    String? region,
    String? party,
    int? votes,
  }) {
    return PresidentModel(
      id: id,
      name: name ?? this.name,
      image: image ?? this.image,
      clan: clan ?? this.clan,
      region: region ?? this.region,
      party: party ?? this.party,
      votes: votes ?? this.votes,
    );
  }

  factory PresidentModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PresidentModel(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      clan: data['clan'] ?? "",
      region: data['region'] ?? "",
      party: data['party'] ?? "",
      votes: data["total_votes"] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'clan': clan,
      'region': region,
      'party': party,
      "image": image,
    };
  }
}
