import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uludag_egitim/cards/cards.dart';
import 'package:uludag_egitim/cards/utils/cart_format.dart';
import 'package:uludag_egitim/main.dart';

Map<String, dynamic> page(int skip) => {
  'total': 2,
  'skip': skip,
  'limit': 1,
  'carts': [
    {
      'id': skip + 1,
      'userId': 142,
      'totalProducts': 1,
      'totalQuantity': 4,
      'total': 180,
      'discountedTotal': 159.32,
      'products': [
        {
          'id': 144,
          'title': 'Cricket Helmet',
          'price': 45,
          'quantity': 4,
          'total': 180,
          'discountPercentage': 11.49,
          'discountedTotal': 159.32,
          'thumbnail': '',
        },
      ],
    },
  ],
};

CartsService service(Map<String, dynamic>? Function(int skip) respond) {
  final dio = Dio();
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        final data = respond(options.queryParameters['skip'] as int);
        if (data == null) {
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
            ),
          );
        } else {
          handler.resolve(Response(requestOptions: options, data: data));
        }
      },
    ),
  );
  return CartsService(dio: dio);
}

void main() {
  testWidgets('Uygulama doğrudan Sepetler ekranıyla açılır', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(CartsPage), findsOneWidget);
    expect(find.text('Sepetler'), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });

  test('Dio sayfalama hatasında mevcut sepetleri korur ve aynı sayfayı tekrar ister', () async {
    final requests = <int>[];
    final state = CartsProvider(
      service((skip) {
        requests.add(skip);
        return requests.length == 2 ? null : page(skip);
      }),
    );
    addTearDown(state.dispose);
    await state.refresh();
    expect(state.carts.single.products.single.price, 45.0);
    expect(state.carts.single.discountedTotal, 159.32);
    expect(state.hasMore, isTrue);
    await state.loadMore();
    expect(state.error, isNotNull);
    expect(state.carts.single.id, 1);
    await state.retry();
    expect(state.error, isNull);
    expect(state.carts.map((cart) => cart.id), [1, 2]);
    expect(state.hasMore, isFalse);
    await state.loadMore();
    await state.refresh();
    expect(state.carts.single.id, 1);
    expect(requests, [0, 1, 1, 0]);
  });

  test(
    'Eksik yanıt hata, boş liste başarılı sonuç olarak ele alınır',
    () async {
      var invalid = true;
      final state = CartsProvider(
        service(
          (_) =>
              invalid ? {} : {'total': 0, 'limit': 0, 'skip': 0, 'carts': []},
        ),
      );
      addTearDown(state.dispose);
      await state.refresh();
      expect(state.error, isNotNull);
      invalid = false;
      await state.retry();
      expect(state.error, isNull);
      expect(state.carts, isEmpty);
      expect(state.hasMore, isFalse);
    },
  );

  test(
    'Bekleyen istek varken ikinci istek başlatılmaz ve sayfa kapanabilir',
    () async {
      final response = Completer<CartsResponse>();
      final state = CartsProvider(_DelayedService(response));
      var notifications = 0;
      state.addListener(() => notifications++);
      final loading = state.refresh();
      expect(state.loading, isTrue);
      await state.refresh();
      state.dispose();
      response.complete(CartsResponse.fromJson(page(0)));
      await loading;
      expect(notifications, 1);
    },
  );

  testWidgets('Hata, tekrar deneme, sepet ayrıntıları ve devam sayfası', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 680);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
    var first = true;
    await tester.pumpWidget(
      MaterialApp(
        home: CartsPage(
          createService: () => service((skip) {
            if (first) {
              first = false;
              return null;
            }
            return page(skip);
          }),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('İnternet bağlantınızı kontrol edin.'), findsOneWidget);
    await tester.tap(find.text('Tekrar dene'));
    await tester.pumpAndSettle();
    expect(find.text('Kullanıcı #142'), findsOneWidget);
    expect(find.text('1 / 2 sepet'), findsOneWidget);
    expect(find.text('Cricket Helmet'), findsOneWidget);
    expect(find.text(cartPrice(159.32)), findsNWidgets(2));
    await tester.tap(find.text('Sepet #1'));
    await tester.pumpAndSettle();
    expect(find.text('Cricket Helmet'), findsNothing);
    await tester.tap(find.text('Daha fazla yükle'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 2 sepet'), findsOneWidget);
    expect(find.text('Sepet #2'), findsOneWidget);
    expect(find.text('Daha fazla yükle'), findsNothing);
  });
}

class _DelayedService extends CartsService {
  _DelayedService(this.result);
  final Completer<CartsResponse> result;
  @override
  Future<CartsResponse> fetchCarts({int skip = 0, int limit = 30}) =>
      result.future;
}
