import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String phoneCountryCode,
    required String phoneNumber,
    required String password,
    required String passwordConfirmation,
  });

  Future<Either<Failure, String>> forgotPassword({required String email});

  Future<Either<Failure, String>> verifyOtp({
    required String email,
    required String code,
  });

  Future<Either<Failure, void>> resendOtp({required String email});

  Future<Either<Failure, void>> resetPassword({
    required String resetToken,
    required String password,
    required String passwordConfirmation,
  });
}
