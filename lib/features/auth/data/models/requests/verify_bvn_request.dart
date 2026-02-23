// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'verify_bvn_request.freezed.dart';
part 'verify_bvn_request.g.dart';

/// Request model for BVN verification.
@freezed
sealed class VerifyBvnRequest with _$VerifyBvnRequest {
  const factory VerifyBvnRequest({required String bvn}) = _VerifyBvnRequest;

  factory VerifyBvnRequest.fromJson(Map<String, dynamic> json) => _$VerifyBvnRequestFromJson(json);
}
