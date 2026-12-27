import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../models/cart.dart';
import '../services/carts_service.dart';

class CartsProvider extends ChangeNotifier {
  CartsProvider(this._service);

  final CartsService _service;
  List<Cart> _carts = const [];
  int _total = 0;
  int _nextSkip = 0;
  bool _loading = false;
  bool _disposed = false;
  String? _error;
  int _lastSkip = 0;

  List<Cart> get carts => _carts;
  int get total => _total;
  bool get loading => _loading;
  String? get error => _error;
  bool get hasMore => _nextSkip < _total;
  bool get loadingFirstPage => _lastSkip == 0;

  Future<void> refresh() => _load(0);
  Future<void> retry() => _load(_lastSkip);

  Future<void> loadMore() async {
    if (hasMore) await _load(_nextSkip);
  }

  Future<void> _load(int skip) async {
    if (_loading || _disposed) return;
    _loading = true;
    _lastSkip = skip;
    _error = null;
    notifyListeners();

    try {
      final page = await _service.fetchCarts(skip: skip);
      if (_disposed) return;
      if (page.skip != skip || (page.carts.isEmpty && skip < page.total)) {
        throw const FormatException('Geçersiz sayfa');
      }
      _carts = skip == 0
          ? page.carts
          : List.unmodifiable([..._carts, ...page.carts]);
      _total = page.total;
      _nextSkip = page.skip + page.carts.length;
    } on DioException catch (e) {
      _error = switch (e.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.receiveTimeout => 'İstek zaman aşımına uğradı.',
        DioExceptionType.connectionError =>
          'İnternet bağlantınızı kontrol edin.',
        _ => 'Sepetler yüklenemedi.',
      };
    } on FormatException {
      _error = 'Sepet bilgileri okunamadı.';
    } finally {
      _loading = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _service.dispose();
    super.dispose();
  }
}
