import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_shopper/core/error/failures.dart';
import 'package:personal_shopper/features/auth/domain/entities/user_entity.dart';
import 'package:personal_shopper/features/auth/domain/repositories/auth_repository.dart';
import 'package:personal_shopper/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository mockRepo;
  late LoginUseCase useCase;

  setUp(() {
    mockRepo = MockAuthRepository();
    useCase = LoginUseCase(mockRepo);
  });

  const tParams = LoginParams(email: 'test@test.com', password: 'password123');
  const tUser = UserEntity(id: '1', name: 'Test User', email: 'test@test.com', role: 'shopper', phoneCountryCode: '', phoneNumber: '');

  test('returns UserEntity on successful login', () async {
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Right(tUser));

    final result = await useCase(tParams);

    expect(result, const Right<Failure, UserEntity>(tUser));
    verify(() => mockRepo.login(email: tParams.email, password: tParams.password)).called(1);
  });

  test('returns ServerFailure on failed login', () async {
    const tFailure = ServerFailure('Invalid credentials');
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Left(tFailure));

    final result = await useCase(tParams);

    expect(result, const Left<Failure, UserEntity>(tFailure));
  });
}
