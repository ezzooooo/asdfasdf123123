import 'package:bootpay/bootpay.dart';
import 'package:bootpay/model/extra.dart';
import 'package:bootpay/model/item.dart';
import 'package:bootpay/model/payload.dart';
import 'package:bootpay/model/user.dart';
import 'package:bootpay/widget/bootpay_widget.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_test/components/tab/jwl_tab.dart';
import 'package:flutter_web_test/pages/home/provider/home_provider.dart';
import 'package:flutter_web_test/widgets/jwl_error_widget.dart';
import 'package:flutter_web_test/widgets/jwl_loading_widget.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  Payload payload = Payload();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: state.when(
        data: (data) {
          _tabController =
              TabController(length: data.menuList.length, vsync: this);

          return Column(
            children: [
              JwlTabBar(
                divider: JwlTabDivider.vertical,
                controller: _tabController,
                onTap: (index) {
                  print(data.menuList[index].name);
                },
                showBorder: true,
                tabs: data.menuList.map((e) {
                  return JwlTab(
                    label: e.name,
                  );
                }).toList(),
              ),
              Center(
                child: GestureDetector(
                  onTap: () {
                    bootpayReqeustDataInit();
                    goBootpayPayment(context);
                  },
                  child: Text(
                    'Home',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge!
                        .copyWith(color: Colors.black),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () {
          return const JwlLoadingWidget();
        },
        error: (error, stack) {
          print(error);
          print(stack);

          return JwlErrorWidget(error: error, stack: stack);
        },
      ),
    );
  }

  //결제 정보를 초기화합니다.
  void bootpayReqeustDataInit() {
    Item item1 = Item();
    item1.name = "충전 쿠폰 1장"; // 주문정보에 담길 상품명
    item1.qty = 1; // 해당 상품의 주문 수량
    item1.id = "PHONE_CHARGE"; // 해당 상품의 고유 키
    item1.price = 1000; // 상품의 가격

    List<Item> itemList = [item1];

    payload.webApplicationId = '674945fb31d38115ba3fc868';
    payload.androidApplicationId = '674945fb31d38115ba3fc869';
    payload.iosApplicationId = '674945fb31d38115ba3fc86a';

    payload.pg = 'nicepay';
    payload.method = 'card';
    // payload.methods = ['카드', '휴대폰', '가상계좌', '계좌이체', '카카오페이'];
    payload.orderName = "충전 쿠폰"; //결제할 상품명
    payload.price = 1000.0; //정기결제시 0 혹은 주석

    payload.orderId = DateTime.now()
        .millisecondsSinceEpoch
        .toString(); //주문번호, 개발사에서 고유값으로 지정해야함

    // payload.metadata = {
    //   "callbackParam1": "value12",
    //   "callbackParam2": "value34",
    //   "callbackParam3": "value56",
    //   "callbackParam4": "value78",
    // }; // 전달할 파라미터, 결제 후 되돌려 주는 값
    payload.items = itemList; // 상품정보 배열

    User user = User(); // 구매자 정보
    user.id = "1111";
    user.username = "이주원";
    user.email = "dkreka11@gmail.com";
    user.area = "서울";
    user.phone = "010-4463-3474";
    user.addr = 'null';

    Extra extra = Extra(); // 결제 옵션
    extra.openType = 'iframe';

    payload.user = user;
    payload.items = itemList;
    payload.extra = extra;
  }

  void goBootpayPayment(BuildContext context) {
    Bootpay().requestPayment(
      context: context,
      payload: payload,
      showCloseButton: true,

      // closeButton: Icon(Icons.close, size: 35.0, color: Colors.black54),
      onCancel: (String data) {
        print('------- onCancel 1 : $data');
      },
      onError: (String data) {
        print('------- onError: $data');
      },
      onClose: () {
        print('------- onClose');
        if (!kIsWeb) {
          Bootpay().dismiss(context); //명시적으로 부트페이 뷰 종료 호출
        }
      },
      onIssued: (String data) {
        print('------- onIssued: $data');
      },
      onConfirm: (String data) {
        print('------- onConfirm: $data');
        // checkQtyFromServer(data);
        return true;
      },
      onConfirmAsync: (String data) async {
        print('------- onConfirmAsync: $data');
        return true;
      },
      onDone: (String data) {
        print('------- onDone: $data');
      },
    );
  }
}
