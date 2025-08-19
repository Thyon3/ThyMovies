import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String name;
  final String email;
  final String phoneNumber;
  final String password;

  const User({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  User copyWith({
    final String? name,
    final String? email,
    final String? phoneNumber,
    final String? password,
  }) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      password: password ?? this.password,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [name, email, phoneNumber, password];
}

User user = User(
  name: 'Asnake',
  email: 'asnakemengesha79@gmail.com',
  phoneNumber: '0983099123',
  password: 'password',
);

List<String> category = [
  'All',
  'Men',
  'Women',
  'Children',
  'Electronics',
  'watches',
];
