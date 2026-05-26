import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role; // 'customer' | 'shopper'
  final String phoneCountryCode;
  final String phoneNumber;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.phoneCountryCode,
    required this.phoneNumber,
  });

  @override
  List<Object?> get props => [id, name, email, role, phoneCountryCode, phoneNumber];
}
