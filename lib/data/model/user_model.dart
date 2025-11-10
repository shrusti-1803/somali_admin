class UserModel {
  final String userId;
  final String name;
  final String image;
  final String email;
  final String phone;
  final bool? isMale;
  final String dob;
  final String clan;

  UserModel({
    required this.userId,
    required this.name,
    required this.image,
    required this.email,
    required this.phone,
    required this.isMale,
    required this.dob,
    required this.clan,
  });

  UserModel copyWith({
    String? userId,
    String? name,
    String? image,
    String? email,
    String? phone,
    bool? isMale,
    String? dob,
    String? clan,
  }) {
    return UserModel(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      image: image ?? this.image,
      phone: phone ?? this.phone,
      isMale: isMale ?? this.isMale,
      dob: dob ?? this.dob,
      clan: clan ?? this.clan,
    );
  }

  UserModel updateWithMapData(Map<String, dynamic> data, UserModel userData) {
    return UserModel(
      userId: userData.userId,
      name: data['name'] ?? userData.name,
      email: userData.email,
      image: userData.image,
      phone: data['phone'] ?? userData.phone,
      isMale: data['is_male'] ?? userData.isMale,
      dob: data['dob'] ?? userData.dob,
      clan: data['clan'] ?? userData.clan,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map["id"] ?? "",
      name: map['name'] ?? '',
      email: map['email'] ?? "",
      image: map['image'] ?? '',
      phone: map['phone'] ?? '',
      isMale: map['is_male'],
      dob: map['dob'] ?? '',
      clan: map['clan'] ?? '',
    );
  }
}
