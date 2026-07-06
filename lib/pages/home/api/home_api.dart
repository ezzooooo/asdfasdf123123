import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/api/jwl_client.dart';
import 'package:flutter_web_test/pages/home/api/home_client.dart';
import 'package:flutter_web_test/pages/home/api/home_repository.dart';
import 'package:flutter_web_test/pages/home/model/response/menu_model.dart';

final homeApiProvider = Provider<HomeApi>((ref) => HomeApi());

class HomeApi implements HomeRepository {
  final HomeClient _client = HomeClient(JwlClient.client);

  @override
  Future<Either<DioException, List<MenuModel>>> menu() async {
    try {
      // final response = await _client.menu();

      return right(
        [
          MenuModel(idx: 0, name: '사진', url: 'photo'),
          MenuModel(idx: 1, name: '일러스트', url: 'illustration'),
          MenuModel(idx: 2, name: '영상', url: 'video'),
          MenuModel(idx: 3, name: '자연', url: 'nature'),
          MenuModel(idx: 4, name: '3D렌더링', url: '3d_rendering'),
          MenuModel(idx: 5, name: '캐릭터', url: 'character'),
          MenuModel(idx: 6, name: '패키지', url: 'package'),
          MenuModel(idx: 7, name: '건축 및 인테리어', url: 'architecture'),
          MenuModel(idx: 8, name: '디자인', url: 'design'),
          MenuModel(idx: 9, name: '미디어', url: 'media'),
          MenuModel(idx: 10, name: '디지털 콘텐츠', url: 'digital_content'),
          MenuModel(idx: 11, name: '실험적인', url: 'experimental'),
          MenuModel(idx: 12, name: '필름', url: 'film'),
          MenuModel(idx: 13, name: '패션 & 뷰티', url: 'fashion'),
          MenuModel(idx: 14, name: '포토그래피', url: 'photography'),
          MenuModel(idx: 15, name: '포토샵', url: 'photoshop'),
          MenuModel(idx: 16, name: '사람', url: 'people'),
          MenuModel(idx: 17, name: '식음료', url: 'food'),
          MenuModel(idx: 18, name: '영화', url: 'movie'),
          MenuModel(idx: 19, name: '음악', url: 'music'),
          MenuModel(idx: 20, name: '미술', url: 'art'),
          MenuModel(idx: 21, name: '문화', url: 'culture'),
          MenuModel(idx: 22, name: '거리 사진', url: 'street_photography'),
          MenuModel(idx: 23, name: '미디어 아트', url: 'media_art'),
          MenuModel(idx: 24, name: '미디어 디자인', url: 'media_design'),
          MenuModel(idx: 25, name: '미디어 콘텐츠', url: 'media_content'),
          MenuModel(idx: 26, name: '사진', url: 'photo'),
          MenuModel(idx: 27, name: '일러스트', url: 'illustration'),
          MenuModel(idx: 28, name: '영상', url: 'video'),
          MenuModel(idx: 29, name: '자연', url: 'nature'),
          MenuModel(idx: 30, name: '3D렌더링', url: '3d_rendering'),
          MenuModel(idx: 31, name: '캐릭터', url: 'character'),
          MenuModel(idx: 32, name: '패키지', url: 'package'),
          MenuModel(idx: 33, name: '건축 및 인테리어', url: 'architecture'),
          MenuModel(idx: 34, name: '디자인', url: 'design'),
          MenuModel(idx: 35, name: '미디어', url: 'media'),
          MenuModel(idx: 36, name: '디지털 콘텐츠', url: 'digital_content'),
          MenuModel(idx: 37, name: '실험적인', url: 'experimental'),
          MenuModel(idx: 38, name: '필름', url: 'film'),
          MenuModel(idx: 39, name: '패션 & 뷰티', url: 'fashion'),
          MenuModel(idx: 40, name: '포토그래피', url: 'photography'),
          MenuModel(idx: 41, name: '포토샵', url: 'photoshop'),
          MenuModel(idx: 42, name: '사람', url: 'people'),
          MenuModel(idx: 43, name: '식음료', url: 'food'),
          MenuModel(idx: 44, name: '영화', url: 'movie'),
          MenuModel(idx: 45, name: '음악', url: 'music'),
          MenuModel(idx: 46, name: '미술', url: 'art'),
          MenuModel(idx: 47, name: '문화', url: 'culture'),
          MenuModel(idx: 48, name: '거리 사진', url: 'street_photography'),
          MenuModel(idx: 49, name: '미디어 아트', url: 'media_art'),
          MenuModel(idx: 50, name: '미디어 디자인', url: 'media_design'),
          MenuModel(idx: 51, name: '미디어 콘텐츠', url: 'media_content'),
        ],
      );
    } on DioException catch (e) {
      return left(e);
    }
  }
}
