import 'package:cloud_firestore/cloud_firestore.dart';

class MpModel {
  final String id;
  final String name;
  final String image;
  final String clan;
  final String region;
  final String bio;
  final String seatNo;
  final String party;
  final String subClan;
  final int totalLike;
  final int totalComment;
  final int totalShare;
  final List<String>? phoneNumbers;
  final List<String>? emails;
  final List<String>? socialLinks;
  final String? gender;
  final String? votingLocation; // ✅ Added field

  MpModel({
    required this.id,
    required this.name,
    required this.image,
    required this.clan,
    required this.region,
    required this.party,
    required this.bio,
    required this.seatNo,
    required this.subClan,
    this.totalLike = 0,
    this.totalComment = 0,
    this.totalShare = 0,
    this.phoneNumbers,
    this.emails,
    this.socialLinks,
    this.gender = 'Male',
    this.votingLocation, // ✅ Added in constructor
  });

  /// ✅ copyWith method updated to include votingLocation
  MpModel copyWith({
    String? name,
    String? image,
    String? clan,
    String? region,
    String? seatNo,
    String? bio,
    String? party,
    String? subClan,
    int? totalLike,
    int? totalComment,
    int? totalShare,
    List<String>? phoneNumbers,
    List<String>? emails,
    List<String>? socialLinks,
    String? gender,
    String? votingLocation, // ✅
  }) {
    return MpModel(
      id: id,
      name: name ?? this.name,
      image: image ?? this.image,
      clan: clan ?? this.clan,
      region: region ?? this.region,
      party: party ?? this.party,
      bio: bio ?? this.bio,
      seatNo: seatNo ?? this.seatNo,
      subClan: subClan ?? this.subClan,
      totalLike: totalLike ?? this.totalLike,
      totalComment: totalComment ?? this.totalComment,
      totalShare: totalShare ?? this.totalShare,
      emails: emails ?? this.emails,
      phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      socialLinks: socialLinks ?? this.socialLinks,
      gender: gender ?? this.gender,
      votingLocation: votingLocation ?? this.votingLocation, // ✅
    );
  }

  /// ✅ Factory constructor updated to include votingLocation
  factory MpModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    List<String> _safeList(dynamic value) {
      if (value == null) return [];
      if (value is Iterable) {
        return value
            .map((e) => e?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList();
      }
      if (value is String && value.contains(',')) {
        return value.split(',').map((e) => e.trim()).toList();
      }
      return [value.toString()];
    }

    return MpModel(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      clan: data['clan'] ?? '',
      party: data['party'] ?? '',
      region: data['region'] ?? '',
      bio: data['bio'] ?? '',
      seatNo: data['seat_no'] ?? '',
      subClan: data['sub_clan'] ?? '',
      totalLike: data['total_like'] ?? 0,
      totalComment: data['total_comment'] ?? 0,
      totalShare: data['total_share'] ?? 0,
      emails: _safeList(data['emails']),
      phoneNumbers: _safeList(data['phone_numbers']),
      socialLinks: _safeList(data['social_links']),
      gender: data['gender'] ?? 'Male',
      votingLocation: data['voting_location'] ?? '', // ✅
    );
  }

  /// ✅ toMap method updated to include votingLocation
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'clan': clan,
      'party': party,
      'region': region,
      'bio': bio,
      'seat_no': seatNo,
      'sub_clan': subClan,
      'total_like': totalLike,
      'total_comment': totalComment,
      'total_share': totalShare,
      'emails': emails ?? [],
      'phone_numbers': phoneNumbers ?? [],
      'social_links': socialLinks ?? [],
      'gender': gender ?? '',
      'voting_location': votingLocation ?? '', // ✅
    };
  }
}



/* import 'package:cloud_firestore/cloud_firestore.dart';

class MpModel {
  final String id;
  final String name;
  final String image;
  final String clan;
  final String region;
  final String bio;
  final String seatNo;
  final String party;
  final String subClan;
  final int totalLike;
  final int totalComment;
  final int totalShare;
  final List<String>? phoneNumbers;
  final List<String>? emails;
  final List<String>? socialLinks;
  final String? gender;

  MpModel({
    required this.id,
    required this.name,
    required this.image,
    required this.clan,
    required this.region,
    required this.party,
    required this.bio,
    required this.seatNo,
    required this.subClan,
    this.totalLike = 0,
    this.totalComment = 0,
    this.totalShare = 0,
    this.phoneNumbers,
    this.emails,
    this.socialLinks,
    this.gender = 'Male',
  });

  MpModel copyWith({
    String? name,
    String? image,
    String? clan,
    String? region,
    String? seatNo,
    String? bio,
    String? party,
    String? subClan,
    int? totalLike,
    int? totalComment,
    int? totalShare,
    List<String>? phoneNumbers,
    List<String>? emails,
    List<String>? socialLinks,
    String? gender,
  }) {
    return MpModel(
      id: id,
      name: name ?? this.name,
      image: image ?? this.image,
      clan: clan ?? this.clan,
      region: region ?? this.region,
      party: party ?? this.party,
      bio: bio ?? this.bio,
      seatNo: seatNo ?? this.seatNo,
      subClan: subClan ?? this.subClan,
      totalLike: totalLike ?? this.totalLike,
      totalComment: totalComment ?? this.totalComment,
      totalShare: totalShare ?? this.totalShare,
      emails: emails ?? this.emails,
      phoneNumbers: phoneNumbers ?? this.phoneNumbers,
      socialLinks: socialLinks ?? this.socialLinks,
      gender: gender ?? this.gender,
    );
  }

  factory MpModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};

    List<String> _safeList(dynamic value) {
      if (value == null) return [];
      if (value is Iterable) {
        return value
            .map((e) => e?.toString() ?? '')
            .where((e) => e.isNotEmpty)
            .toList();
      }
      if (value is String && value.contains(',')) {
        return value.split(',').map((e) => e.trim()).toList();
      }
      return [value.toString()];
    }

    return MpModel(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      clan: data['clan'] ?? '',
      party: data['party'] ?? '',
      region: data['region'] ?? '',
      bio: data['bio'] ?? '',
      seatNo: data['seat_no'] ?? '',
      subClan: data['sub_clan'] ?? '',
      totalLike: data['total_like'] ?? 0,
      totalComment: data['total_comment'] ?? 0,
      totalShare: data['total_share'] ?? 0,
      emails: _safeList(data['emails']),
      phoneNumbers: _safeList(data['phone_numbers']),
      socialLinks: _safeList(data['social_links']),
      gender: data['gender'] ?? 'Male',
    );
  }

  /*  factory MpModel.fromDocument(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MpModel(
      id: doc.id,
      name: data['name'] ?? '',
      image: data['image'] ?? '',
      clan: data['clan'] ?? "",
      party: data["party"] ?? "",
      region: data['region'] ?? "",
      bio: data["bio"] ?? "",
      seatNo: data['seat_no'] ?? "",
      subClan: data['sub_clan'] ?? "",
      totalLike: data["total_like"] ?? 0,
      totalComment: data["total_comment"] ?? 0,
      totalShare: data["total_share"] ?? 0,
      emails: data["emails"] ?? <String>[],
      phoneNumbers: data["phone_numbers"] ?? <String>[],
      socialLinks: data["social_links"] ?? <String>[],
      gender: data["gender"] ?? 'Male',
    );
  } */
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'image': image,
      'clan': clan,
      'party': party,
      'region': region,
      'bio': bio,
      'seat_no': seatNo,
      'sub_clan': subClan,
      'total_like': totalLike ?? 0,
      'total_comment': totalComment ?? 0,
      'total_share': totalShare ?? 0,
      'emails': emails ?? [],
      'phone_numbers': phoneNumbers ?? [],
      'social_links': socialLinks ?? [],
      'gender': gender ?? '',
    };
  }
}
 */