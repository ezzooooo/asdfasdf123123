import 'package:dio/dio.dart' hide Headers;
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
import 'package:retrofit/retrofit.dart';

import 'account_end_point.dart';
part 'account_client.g.dart';

@RestApi()
abstract class AccountClient {
  factory AccountClient(
    Dio dio,
  ) = _AccountClient;

  @POST(AccountEndPoint.signup)
  Future<TokenModel> signup({@Body() required SignUpModel signUpModel});

  @POST(AccountEndPoint.logout)
  @Headers({'accessToken': 'true'})
  Future<void> logout({@Body() required RefreshTokenModel refreshTokenModel});

  @POST(AccountEndPoint.login)
  @Headers({'accessToken': 'true'})
  Future<TokenModel> login({@Body() required SignInModel signInModel});

  @POST(AccountEndPoint.accessToken)
  Future<TokenModel> accessToken(
      {@Body() required RefreshTokenModel refreshTokenModel});

  @PATCH(AccountEndPoint.fcmToken)
  @Headers({'accessToken': 'true'})
  Future<void> patchFcmToken({@Body() required PutFcmTokenModel fcmToken});

  @PUT(AccountEndPoint.consent)
  @Headers({'accessToken': 'true'})
  Future<PutConsentResultModel> putConsent(
      {@Body() required PutConsentModel putConsentModel});

  @PATCH(AccountEndPoint.consent)
  @Headers({'accessToken': 'true'})
  Future<JwlBooleanResponse> patchConsent(
      {@Body() required PatchConsentModel patchConsentModel});

  @GET(AccountEndPoint.my)
  @Headers({'accessToken': 'true'})
  Future<AccountModel> getMyAccount();

  @POST(AccountEndPoint.withdrawal)
  @Headers({'accessToken': 'true'})
  Future<void> withdrawal(
      {@Body() required PostWithdrawalModel postWithdrawalModel});

  @POST(AccountEndPoint.testLogin)
  Future<TokenModel> testLogin();
}
