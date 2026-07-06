import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
part 'jwl_boolean_response.freezed.dart';
part 'jwl_boolean_response.g.dart';

@freezed
class JwlBooleanResponse with _$JwlBooleanResponse {
  const factory JwlBooleanResponse({
    @JsonKey(name: 'result') required bool result,
  }) = _JwlBooleanResponse;

  factory JwlBooleanResponse.fromJson(Map<String, Object?> json) =>
      _$JwlBooleanResponseFromJson(json);
}
