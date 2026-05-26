import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class ResendOtpUseCase {
  final AuthRepository repository;
  const ResendOtpUseCase(this.repository);

  Future<Either<Failure, void>> call({required String email}) =>
      repository.resendOtp(email: email);
}
