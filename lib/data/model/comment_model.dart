import 'package:cloud_firestore/cloud_firestore.dart';

import 'user_model.dart';

class CommentModel {
  final String id;
  final String userId;
  final String userName;
  final String userImage;
  final String comment;
  final String createdAt;
  final int totalLikes;

  const CommentModel({
    required this.id,
    required this.userId,
    required this.userImage,
    required this.userName,
    required this.comment,
    required this.createdAt,
    required this.totalLikes,
  });

  CommentModel copyWith({
    String? userId,
    String? userName,
    String? userImage,
    String? comment,
    String? createdAt,
    int? totalLikes,
  }) {
    return CommentModel(
      id: id,
      userId: userId ?? this.userId,
      userImage: userImage ?? this.userImage,
      userName: userName ?? this.userName,
      comment: comment ?? this.comment,
      createdAt: createdAt ?? this.createdAt,
      totalLikes: totalLikes ?? this.totalLikes,
    );
  }

  factory CommentModel.fromDocument({
    required DocumentSnapshot doc,
    UserModel? user,
  }) {
    final data = doc.data() as Map<String, dynamic>;
    return CommentModel(
      id: doc.id,
      userId: user?.userId ?? "",
      userImage: user?.image ?? "",
      userName: user?.name ?? "",
      comment: data['comment'] ?? '',
      createdAt: data['created_at'] ?? '',
      totalLikes: data['total_likes'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "user_id": userId,
      'comment': comment,
      'created_at': createdAt,
      'total_likes': totalLikes,
    };
  }
}
