import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/data/model/user_model.dart';

class ClaimModel {
  String? id;
  String? mpId;
  String? userId;
  String? name;
  String? email;
  String? status; // pending, approved, rejected
  DateTime? claimedAt;
  MpModel? mp;
  UserModel? claimedBy;

  ClaimModel({
    this.id,
    this.mpId,
    this.userId,
    this.name,
    this.email,
    this.status,
    this.claimedAt,
    this.mp,
    this.claimedBy,
  });

  ClaimModel copyWith({
    String? id,
    String? mpId,
    String? userId,
    String? name,
    String? email,
    String? status,
    DateTime? claimedAt,
    MpModel? mp,
    UserModel? claimedBy,
  }) {
    return ClaimModel(
      id: id ?? this.id,
      mpId: mpId ?? this.mpId,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      status: status ?? this.status,
      claimedAt: claimedAt ?? this.claimedAt,
      mp: mp ?? this.mp,
      claimedBy: claimedBy ?? this.claimedBy,
    );
  }

  ClaimModel.fromDocument({
    required DocumentSnapshot doc,
    required MpModel? mp,
    required UserModel? user,
  }) {
    final data = doc.data() as Map<String, dynamic>;
    id = doc.id;
    mpId = data['claimed_id'];
    userId = data['user_id'];
    name = data['name'];
    email = data['email'];
    status = data['status'] ?? 'pending';
    claimedAt = (data['claimed_at'] as Timestamp?)?.toDate();
    mp = mp;
    claimedBy = user;
  }

  Map<String, dynamic> toMap() {
    return {
      'claimed_id': mpId,
      'user_id': userId,
      'name': name,
      'email': email,
      'status': status ?? "pending",
      'claimed_at': claimedAt ?? DateTime.now(),
    };
  }
}
