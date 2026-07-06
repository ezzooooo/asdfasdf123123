// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jwl_boolean_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

JwlBooleanResponse _$JwlBooleanResponseFromJson(Map<String, dynamic> json) {
  return _JwlBooleanResponse.fromJson(json);
}

/// @nodoc
mixin _$JwlBooleanResponse {
  @JsonKey(name: 'result')
  bool get result => throw _privateConstructorUsedError;

  /// Serializes this JwlBooleanResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of JwlBooleanResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $JwlBooleanResponseCopyWith<JwlBooleanResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $JwlBooleanResponseCopyWith<$Res> {
  factory $JwlBooleanResponseCopyWith(
          JwlBooleanResponse value, $Res Function(JwlBooleanResponse) then) =
      _$JwlBooleanResponseCopyWithImpl<$Res, JwlBooleanResponse>;
  @useResult
  $Res call({@JsonKey(name: 'result') bool result});
}

/// @nodoc
class _$JwlBooleanResponseCopyWithImpl<$Res, $Val extends JwlBooleanResponse>
    implements $JwlBooleanResponseCopyWith<$Res> {
  _$JwlBooleanResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of JwlBooleanResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
  }) {
    return _then(_value.copyWith(
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$JwlBooleanResponseImplCopyWith<$Res>
    implements $JwlBooleanResponseCopyWith<$Res> {
  factory _$$JwlBooleanResponseImplCopyWith(_$JwlBooleanResponseImpl value,
          $Res Function(_$JwlBooleanResponseImpl) then) =
      __$$JwlBooleanResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'result') bool result});
}

/// @nodoc
class __$$JwlBooleanResponseImplCopyWithImpl<$Res>
    extends _$JwlBooleanResponseCopyWithImpl<$Res, _$JwlBooleanResponseImpl>
    implements _$$JwlBooleanResponseImplCopyWith<$Res> {
  __$$JwlBooleanResponseImplCopyWithImpl(_$JwlBooleanResponseImpl _value,
      $Res Function(_$JwlBooleanResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of JwlBooleanResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? result = null,
  }) {
    return _then(_$JwlBooleanResponseImpl(
      result: null == result
          ? _value.result
          : result // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$JwlBooleanResponseImpl
    with DiagnosticableTreeMixin
    implements _JwlBooleanResponse {
  const _$JwlBooleanResponseImpl(
      {@JsonKey(name: 'result') required this.result});

  factory _$JwlBooleanResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$JwlBooleanResponseImplFromJson(json);

  @override
  @JsonKey(name: 'result')
  final bool result;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'JwlBooleanResponse(result: $result)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'JwlBooleanResponse'))
      ..add(DiagnosticsProperty('result', result));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$JwlBooleanResponseImpl &&
            (identical(other.result, result) || other.result == result));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, result);

  /// Create a copy of JwlBooleanResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$JwlBooleanResponseImplCopyWith<_$JwlBooleanResponseImpl> get copyWith =>
      __$$JwlBooleanResponseImplCopyWithImpl<_$JwlBooleanResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$JwlBooleanResponseImplToJson(
      this,
    );
  }
}

abstract class _JwlBooleanResponse implements JwlBooleanResponse {
  const factory _JwlBooleanResponse(
          {@JsonKey(name: 'result') required final bool result}) =
      _$JwlBooleanResponseImpl;

  factory _JwlBooleanResponse.fromJson(Map<String, dynamic> json) =
      _$JwlBooleanResponseImpl.fromJson;

  @override
  @JsonKey(name: 'result')
  bool get result;

  /// Create a copy of JwlBooleanResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$JwlBooleanResponseImplCopyWith<_$JwlBooleanResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
