import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_web_test/pages/home/model/response/menu_model.dart';

abstract class HomeRepository {
  Future<Either<DioException, List<MenuModel>>> menu();
}
