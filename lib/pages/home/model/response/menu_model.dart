import 'package:freezed_annotation/freezed_annotation.dart';
part 'menu_model.freezed.dart';
part 'menu_model.g.dart';

@freezed
class MenuModel with _$MenuModel {
  const factory MenuModel({
    @JsonKey(name: 'idx') required int idx,
    @JsonKey(name: 'name') required String name,
    @JsonKey(name: 'url') required String url,
  }) = _MenuModel;

  factory MenuModel.fromJson(Map<String, Object?> json) =>
      _$MenuModelFromJson(json);
}
