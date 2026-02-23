import 'package:equatable/equatable.dart';


/// User entity representing authenticated user data.
class UserEntity extends Equatable {
  const UserEntity({
    required this.id,
    required this.email,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String email;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  
  UserEntity copyWith({
    String? id,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserEntity(
      id: id ?? this.id,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    id,
    email,
    createdAt,
    updatedAt,
  ];

  /// Mock user for testing.
  static UserEntity mock() => UserEntity(
    id: 'mock-user-id',
    email: 'john.doe@example.com',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}
