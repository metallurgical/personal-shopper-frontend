import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  const AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> login({required String email, required String password}) async {
    try {
      final result = await remoteDataSource.login(email: email, password: password);
      return Right(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({required String name, required String email, required String password}) async {
    try {
      final result = await remoteDataSource.register(name: name, email: email, password: password);
      return Right(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected'));
    }
  }

  @override
  Future<Either<Failure, String>> forgotPassword({required String email}) async {
    try {
      final msg = await remoteDataSource.forgotPassword(email: email);
      return Right(msg);
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected'));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyOtp({required String email, required String code}) async {
    try {
      final ok = await remoteDataSource.verifyOtp(email: email, code: code);
      return Right(ok);
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected'));
    }
  }
}
