// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/common/entities/user_entity.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// User data transfer object for JSON serialization.
@freezed
sealed class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserModel;
  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  /// Converts to domain entity.
  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );

  /// Creates from domain entity.
  static UserModel fromEntity(UserEntity entity) => UserModel(
    id: entity.id,
    email: entity.email,
    createdAt: entity.createdAt,
    updatedAt: entity.updatedAt,
  );
}
