import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_shopper/core/error/failures.dart';
import 'package:personal_shopper/features/auth/domain/entities/user_entity.dart';
import 'package:personal_shopper/features/auth/domain/usecases/login_usecase.dart';
import 'package:personal_shopper/features/auth/presentation/cubits/login/login_cubit.dart';
import 'package:personal_shopper/features/auth/presentation/cubits/login/login_state.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

void main() {
  setUpAll(() {
    registerFallbackValue(const LoginParams(email: '', password: ''));
  });

  late MockLoginUseCase mockUseCase;
  late LoginCubit cubit;

  setUp(() {
    mockUseCase = MockLoginUseCase();
    cubit = LoginCubit(mockUseCase);
  });

  tearDown(() => cubit.close());

  const tUser = UserEntity(id: '1', name: 'Test User', email: 'a@b.com', role: 'shopper', phoneCountryCode: '', phoneNumber: '');
  const tEmail = 'a@b.com';
  const tPassword = 'password123';

  test('initial state is LoginInitial', () {
    expect(cubit.state, const LoginInitial());
  });

  blocTest<LoginCubit, LoginState>(
    'emits [Loading, Success] when login succeeds',
    build: () {
      when(() => mockUseCase(any())).thenAnswer((_) async => const Right(tUser));
      return cubit;
    },
    act: (c) => c.login(email: tEmail, password: tPassword),
    expect: () => [const LoginLoading(), const LoginSuccess(tUser)],
  );

  blocTest<LoginCubit, LoginState>(
    'emits [Loading, Failure] when login fails',
    build: () {
      when(() => mockUseCase(any()))
          .thenAnswer((_) async => const Left(ServerFailure('Invalid credentials')));
      return cubit;
    },
    act: (c) => c.login(email: tEmail, password: tPassword),
    expect: () => [
      const LoginLoading(),
      const LoginFailure('Invalid credentials'),
    ],
  );
}
