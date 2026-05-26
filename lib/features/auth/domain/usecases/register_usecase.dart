import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterParams extends Equatable {
  final String name;
  final String email;
  final String phoneCountryCode;
  final String phoneNumber;
  final String password;
  final String passwordConfirmation;

  const RegisterParams({
    required this.name,
    required this.email,
    required this.phoneCountryCode,
    required this.phoneNumber,
    required this.password,
    required this.passwordConfirmation,
  });

  @override
  List<Object?> get props => [name, email, phoneCountryCode, phoneNumber, password, passwordConfirmation];
}

class RegisterUseCase {
  final AuthRepository repository;
  const RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call(RegisterParams p) => repository.register(
        name: p.name,
        email: p.email,
        phoneCountryCode: p.phoneCountryCode,
        phoneNumber: p.phoneNumber,
        password: p.password,
        passwordConfirmation: p.passwordConfirmation,
      );
}
