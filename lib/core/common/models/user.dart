// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

/// User model representing authenticated user data.
@freezed
sealed class User with _$User {
  const factory User({
    required String id,
    required String email,
    
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  /// Mock user for testing.
  static User mock() => User(
    id: 'mock-user-id',
    email: 'john.doe@example.com',

    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );
}
