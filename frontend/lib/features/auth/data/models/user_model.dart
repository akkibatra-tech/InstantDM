import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  @override
  final String id;
  @override
  final String email;
  @override
  final String fullName;
  @override
  final String? avatarUrl;
  @override
  final bool isEmailVerified;

  const UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    this.avatarUrl,
    this.isEmailVerified = false,
  }) : super(
          id: id,
          email: email,
          fullName: fullName,
          avatarUrl: avatarUrl,
          isEmailVerified: isEmailVerified,
        );

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      fullName: json['full_name'] as String? ?? '',
      avatarUrl: json['avatar_url'] as String?,
      isEmailVerified: json['is_email_verified'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'avatar_url': avatarUrl,
      'is_email_verified': isEmailVerified,
    };
  }
}
