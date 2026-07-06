import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/api/jwl_client.dart';
import 'package:flutter_web_test/model/account/request/patch_consent_model.dart';
import 'package:flutter_web_test/model/account/request/post_withdrawal_model.dart';
import 'package:flutter_web_test/model/account/request/put_consent_model.dart';
import 'package:flutter_web_test/model/account/request/put_fcm_token_model.dart';
import 'package:flutter_web_test/model/account/response/account_model.dart';
import 'package:flutter_web_test/model/account/response/put_consent_result_model.dart';
import 'package:flutter_web_test/model/auth/request/refresh_token_model.dart';
import 'package:flutter_web_test/model/auth/request/sign_in_model.dart';
import 'package:flutter_web_test/model/auth/request/sign_up_model.dart';
import 'package:flutter_web_test/model/auth/response/token_model.dart';
import 'package:flutter_web_test/model/jwl_boolean_response.dart';

import 'account_client.dart';
import 'account_repository.dart';

final accountApiProvider = Provider((ref) => AccountApi());

class AccountApi implements AccountRepository {
  final AccountClient _client = AccountClient(JwlClient.client);

  @override
  Future<Either<DioException, TokenModel>> signup(
      {required SignUpModel signUpModel}) async {
    try {
      final response = await _client.signup(signUpModel: signUpModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, void>> logout(
      {required RefreshTokenModel refreshTokenModel}) async {
    try {
      final response =
          await _client.logout(refreshTokenModel: refreshTokenModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, TokenModel>> login(
      {required SignInModel signInModel}) async {
    try {
      final response = await _client.login(signInModel: signInModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, TokenModel>> accessToken(
      {required RefreshTokenModel refreshTokenModel}) async {
    try {
      final response =
          await _client.accessToken(refreshTokenModel: refreshTokenModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, void>> patchFcmToken(
      {required PutFcmTokenModel fcmToken}) async {
    try {
      final response = await _client.patchFcmToken(fcmToken: fcmToken);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, PutConsentResultModel>> putConsent(
      {required PutConsentModel putConsentModel}) async {
    try {
      final response =
          await _client.putConsent(putConsentModel: putConsentModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, JwlBooleanResponse>> patchConsent(
      {required PatchConsentModel patchConsentModel}) async {
    try {
      final response =
          await _client.patchConsent(patchConsentModel: patchConsentModel);

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, AccountModel>> getMyAccount() async {
    try {
      final response = await _client.getMyAccount();

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, void>> withdrawal(
      {required List<String> reasons}) async {
    try {
      final response = await _client.withdrawal(
          postWithdrawalModel: PostWithdrawalModel(reasons: reasons));

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }

  @override
  Future<Either<DioException, TokenModel>> testLogin() async {
    try {
      final response = await _client.testLogin();

      return right(response);
    } on DioException catch (e) {
      return left(e);
    }
  }
}
