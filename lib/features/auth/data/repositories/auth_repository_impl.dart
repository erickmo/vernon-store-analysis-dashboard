import 'package:dartz/dartz.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource _localDataSource;
  final NetworkInfo _networkInfo;

  AuthRepositoryImpl(this._localDataSource, this._networkInfo);

  @override
  Future<Either<Failure, UserEntity>> login({
    required String username,
    required String password,
  }) async {
    try {
      // Dev mode: hardcoded dummy credentials
      if (username == AppConstants.dummyUsername &&
          password == AppConstants.dummyPassword) {
        final user = UserModel(
          id: '1',
          username: username,
          email: username,
          role: 'admin',
          avatar: null,
        );

        // Save user dan token ke local storage
        await _localDataSource.saveUser(user);
        await _localDataSource.saveToken('dummy_token_${DateTime.now().millisecondsSinceEpoch}');

        return Right(user.toEntity());
      }

      return Left(
        ServerFailure('Username atau password salah'),
      );
    } on NetworkFailure {
      return const Left(NetworkFailure());
    } catch (e) {
      return Left(ServerFailure('Login gagal: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await _localDataSource.clearAuth();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Logout gagal: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, UserEntity?>> getCurrentUser() async {
    try {
      final user = await _localDataSource.getUser();
      return Right(user?.toEntity());
    } catch (e) {
      return Left(CacheFailure('Gagal mengambil user: ${e.toString()}'));
    }
  }
}
