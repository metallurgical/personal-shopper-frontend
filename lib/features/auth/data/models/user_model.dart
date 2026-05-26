import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.role,
    required super.phoneCountryCode,
    required super.phoneNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'].toString(),
        name: json['name'] as String,
        email: json['email'] as String,
        role: json['role'] as String? ?? 'customer',
        phoneCountryCode: json['phone_country_code'] as String? ?? '',
        phoneNumber: json['phone_number'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'phone_country_code': phoneCountryCode,
        'phone_number': phoneNumber,
      };
}
