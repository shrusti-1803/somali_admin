class ManagementModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? token;
  final bool isVerified;

  ManagementModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.token,
    required this.isVerified,
  });

  ManagementModel copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    String? token,
    bool? isVerified,
  }) {
    return ManagementModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      token: token ?? this.token,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      "is_verified": isVerified,
    };
  }

  factory ManagementModel.fromJson(Map<String, dynamic> json) {
    return ManagementModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      isVerified: json['is_verified'] ?? false,
    );
  }
}
