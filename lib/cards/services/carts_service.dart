import 'package:dio/dio.dart';

import '../models/carts_response.dart';

class CartsService {
  CartsService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 15),
            ),
          );

  final Dio _dio;

  Future<CartsResponse> fetchCarts({int skip = 0, int limit = 30}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      'https://dummyjson.com/carts',
      queryParameters: {'limit': limit, 'skip': skip},
    );
    final data = response.data;
    
    if (data == null) throw const FormatException('Boş API yanıtı');
    try {
      return CartsResponse.fromJson(data);
    } on TypeError {
      throw const FormatException('Geçersiz sepet verisi');
    }
  }

  void dispose() => _dio.close(force: true);
}
