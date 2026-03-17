import 'package:dartz/dartz.dart';

/// Extension untuk Either agar lebih mudah digunakan di Cubit.
extension EitherX<L, R> on Either<L, R> {
  /// Mengambil Right value, throw jika Left.
  R getRight() => (this as Right<L, R>).value;

  /// Mengambil Left value, throw jika Right.
  L getLeft() => (this as Left<L, R>).value;

  /// True jika Right.
  bool get isRight => fold((_) => false, (_) => true);

  /// True jika Left.
  bool get isLeft => fold((_) => true, (_) => false);

  /// Map value jika Right.
  Either<L, T> map<T>(T Function(R) f) {
    return fold((l) => Left(l), (r) => Right(f(r)));
  }

  /// FlatMap value jika Right.
  Either<L, T> flatMap<T>(Either<L, T> Function(R) f) {
    return fold((l) => Left(l), (r) => f(r));
  }
}
