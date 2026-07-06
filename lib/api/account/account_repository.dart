import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_web_test/model/account/request/patch_consent_model.dart';
import 'package:flutter_web_test/model/account/request/put_consent_model.dart';
import 'package:flutter_web_test/model/account/request/put_fcm_token_model.dart';
import 'package:flutter_web_test/model/account/response/account_model.dart';
import 'package:flutter_web_test/model/account/response/put_consent_result_model.dart';
import 'package:flutter_web_test/model/auth/request/refresh_token_model.dart';
import 'package:flutter_web_test/model/auth/request/sign_in_model.dart';
import 'package:flutter_web_test/model/auth/response/token_model.dart';
import 'package:flutter_web_test/model/jwl_boolean_response.dart';
import 'package:flutter_web_test/model/auth/request/sign_up_model.dart';

abstract class AccountRepository {
  Future<Either<DioException, TokenModel>> signup(
      {required SignUpModel signUpModel});

  Future<Either<DioException, void>> logout(
      {required RefreshTokenModel refreshTokenModel});

  Future<Either<DioException, TokenModel>> login(
      {required SignInModel signInModel});

  Future<Either<DioException, TokenModel>> accessToken(
      {required RefreshTokenModel refreshTokenModel});

  Future<Either<DioException, void>> patchFcmToken(
      {required PutFcmTokenModel fcmToken});

  Future<Either<DioException, PutConsentResultModel>> putConsent(
      {required PutConsentModel putConsentModel});

  Future<Either<DioException, JwlBooleanResponse>> patchConsent(
      {required PatchConsentModel patchConsentModel});

  Future<Either<DioException, AccountModel>> getMyAccount();

  Future<Either<DioException, void>> withdrawal(
      {required List<String> reasons});

  Future<Either<DioException, TokenModel>> testLogin();
}
