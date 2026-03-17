import '../../domain/entities/user_entity.dart';

/// User model untuk serialization/deserialization.
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.username,
    required super.email,
    required super.role,
    super.avatar,
  });

  /// Create from JSON.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? 'user',
      avatar: json['avatar'] as String?,
    );
  }

  /// Convert to JSON.
  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'email': email,
    'role': role,
    'avatar': avatar,
  };

  /// Convert to entity.
  UserEntity toEntity() => UserEntity(
    id: id,
    username: username,
    email: email,
    role: role,
    avatar: avatar,
  );
}
