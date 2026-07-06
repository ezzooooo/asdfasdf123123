import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/api/account/account_api.dart';
import 'package:flutter_web_test/api/jwl_client.dart';
import 'package:flutter_web_test/constants/jwl_keys.dart';
import 'package:flutter_web_test/model/auth/request/refresh_token_model.dart';
import 'package:flutter_web_test/provider/token_provider.dart';
import 'package:flutter_web_test/sdk/storage_sdk.dart';
import 'package:flutter_web_test/utils/logger/logger.dart';

const inspectPathList = [];

class AuthInterceptor extends Interceptor {
  final WidgetRef ref;

  AuthInterceptor({required this.ref});

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    if (options.headers['accessToken'] == 'true') {
      options.headers.remove('accessToken');
      final accessToken = await StorageSdk.get(JwlKeys.ACCESS_TOKEN);

      options.headers.addAll({'authorization': 'Bearer $accessToken'});
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final refreshToken = await StorageSdk.get(JwlKeys.REFRESH_TOKEN);

    if (refreshToken == null) {
      return handler.reject(err);
    }

    final needRefreshToken = err.response?.statusCode == 401;

    final skipRefreshToken = inspectPathList.contains(err.requestOptions.path);

    if (needRefreshToken && !skipRefreshToken) {
      final dio = JwlClient.client;

      final result = await ref.read(accountApiProvider).accessToken(
          refreshTokenModel: RefreshTokenModel(refreshToken: refreshToken));

      return result.fold(
        (l) {
          Logging.log('Refresh token ->  error : $l');
          ref.read(tokenProvider.notifier).unAuth(withLogout: false);
          return handler.reject(l);
        },
        (r) async {
          await StorageSdk.put(key: JwlKeys.ACCESS_TOKEN, value: r.accessToken);

          err.requestOptions.headers['Authorization'] =
              'Bearer ${r.accessToken}';

          final response = await dio.fetch(err.requestOptions);

          return handler.resolve(response);
        },
      );
    }

    return handler.next(err);
  }
}
