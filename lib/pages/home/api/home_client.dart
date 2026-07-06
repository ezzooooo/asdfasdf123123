import 'package:dio/dio.dart' hide Headers;
import 'package:flutter_web_test/pages/home/model/response/menu_model.dart';
import 'package:retrofit/retrofit.dart';

import 'home_end_point.dart';
part 'home_client.g.dart';

@RestApi()
abstract class HomeClient {
  factory HomeClient(
    Dio dio,
  ) = _HomeClient;

  @GET(HomeEndPoint.menu)
  @Headers({'accessToken': 'true'})
  Future<List<MenuModel>> menu();
}
