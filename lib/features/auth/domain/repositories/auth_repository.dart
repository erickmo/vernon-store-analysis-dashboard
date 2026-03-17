import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';

/// Abstract repository untuk auth.
abstract class AuthRepository {
  /// Login dengan username dan password.
  Future<Either<Failure, UserEntity>> login({
    required String username,
    required String password,
  });

  /// Logout user.
  Future<Either<Failure, void>> logout();

  /// Get current user dari local storage.
  Future<Either<Failure, UserEntity?>> getCurrentUser();
}
