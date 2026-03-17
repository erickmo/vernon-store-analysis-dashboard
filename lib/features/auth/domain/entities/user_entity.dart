import 'package:equatable/equatable.dart';

/// User entity untuk domain layer.
class UserEntity extends Equatable {
  final String id;
  final String username;
  final String email;
  final String role;
  final String? avatar;

  const UserEntity({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
    this.avatar,
  });

  @override
  List<Object?> get props => [id, username, email, role, avatar];
}
