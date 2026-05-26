import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterParams extends Equatable {
  final String name;
  final String email;
  final String password;
  const RegisterParams({required this.name, required this.email, required this.password});
  @override
  List<Object?> get props => [name, email, password];
}

class RegisterUseCase {
  final AuthRepository repository;
  const RegisterUseCase(this.repository);

  Future<Either<Failure, UserEntity>> call(RegisterParams p) =>
      repository.register(name: p.name, email: p.email, password: p.password);
}
