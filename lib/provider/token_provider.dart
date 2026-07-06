import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/constants/jwl_keys.dart';
import 'package:flutter_web_test/model/auth/response/token_model.dart';
import 'package:flutter_web_test/sdk/storage_sdk.dart';

final tokenProvider =
    AsyncNotifierProvider<TokenStateNotifier, TokenModel?>(() {
  return TokenStateNotifier();
});

class TokenStateNotifier extends AsyncNotifier<TokenModel?> {
  TokenStateNotifier();

  @override
  Future<TokenModel?> build() async {
    final String accessToken = await StorageSdk.get(JwlKeys.ACCESS_TOKEN) ?? '';
    final String refreshToken =
        await StorageSdk.get(JwlKeys.REFRESH_TOKEN) ?? '';

    return TokenModel(
      idx: -1,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<bool> isValidToken() async {
    while (!state.hasValue) {
      await Future.delayed(const Duration(milliseconds: 300));
    }

    return state.hasValue &&
        state.requireValue != null &&
        state.requireValue!.accessToken.isNotEmpty &&
        state.requireValue!.refreshToken.isNotEmpty;
  }

  Future<void> updateToken(TokenModel tokenModel) async {
    await StorageSdk.put(
        key: JwlKeys.ACCESS_TOKEN, value: tokenModel.accessToken);
    await StorageSdk.put(
        key: JwlKeys.REFRESH_TOKEN, value: tokenModel.refreshToken);

    state = AsyncData(tokenModel);
  }

  Future<void> unAuth({bool withLogout = true}) async {
    // if (withLogout) {
    //   await ref.read(accountApiProvider).logout(
    //         refreshTokenModel: RefreshTokenModel(
    //           refreshToken: state.requireValue!.refreshToken,
    //         ),
    //       );
    // }

    await StorageSdk.put(key: JwlKeys.ACCESS_TOKEN, value: null);
    await StorageSdk.put(key: JwlKeys.REFRESH_TOKEN, value: null);

    state = const AsyncData(null);
  }
}
