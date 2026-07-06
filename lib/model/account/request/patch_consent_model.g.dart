// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patch_consent_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PatchConsentModelImpl _$$PatchConsentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PatchConsentModelImpl(
      consentType: $enumDecode(_$ConsentTypeEnumMap, json['consentType']),
    );

Map<String, dynamic> _$$PatchConsentModelImplToJson(
        _$PatchConsentModelImpl instance) =>
    <String, dynamic>{
      'consentType': _$ConsentTypeEnumMap[instance.consentType]!,
    };

const _$ConsentTypeEnumMap = {
  ConsentType.ALL: 'ALL',
  ConsentType.SUBSCRIBED_ADS: 'SUBSCRIBED_ADS',
  ConsentType.NOTIFY_PROPOSAL: 'NOTIFY_PROPOSAL',
  ConsentType.NOTIFY_CHAT: 'NOTIFY_CHAT',
  ConsentType.NOTIFY_REVIEW: 'NOTIFY_REVIEW',
};
