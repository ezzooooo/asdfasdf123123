import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter/foundation.dart';
part 'patch_consent_model.freezed.dart';
part 'patch_consent_model.g.dart';

enum ConsentType {
  ALL,
  SUBSCRIBED_ADS,
  NOTIFY_PROPOSAL,
  NOTIFY_CHAT,
  NOTIFY_REVIEW,
}

@freezed
class PatchConsentModel with _$PatchConsentModel {
  const factory PatchConsentModel({
    @JsonKey(name: 'consentType') required ConsentType consentType,
  }) = _PatchConsentModel;

  factory PatchConsentModel.fromJson(Map<String, Object?> json) =>
      _$PatchConsentModelFromJson(json);
}
