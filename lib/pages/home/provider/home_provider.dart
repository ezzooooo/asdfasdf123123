import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/pages/home/api/home_api.dart';
import 'package:flutter_web_test/pages/home/state/home_state.dart';

final homeProvider = AutoDisposeAsyncNotifierProvider<HomeNotifier, HomeState>(
    () => HomeNotifier());

class HomeNotifier extends AutoDisposeAsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    final result = await ref.read(homeApiProvider).menu();

    return result.fold((l) => throw AsyncError(l, l.stackTrace), (r) {
      r.sort(
        (a, b) => b.idx.compareTo(a.idx),
      );

      return HomeState(menuList: r);
    });
  }

  Future<void> refresh() async {
    state = await AsyncValue.guard(() => build());
  }
}
