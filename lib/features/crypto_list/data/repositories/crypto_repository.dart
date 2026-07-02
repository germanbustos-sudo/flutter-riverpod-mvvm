import 'package:dio/dio.dart';
import '../models/crypto_model.dart';

class CryptoRepository {
  final Dio _dio;

  const CryptoRepository(this._dio);

  Future<List<CryptoModel>> fetchCryptoList() async {
    final response = await _dio.get(
      'https://api.coingecko.com/api/v3/coins/markets',
      queryParameters: {
        'vs_currency': 'usd',
        'order': 'market_cap_desc',
        'per_page': 50,
        'page': 1,
        'sparkline': false,
      },
    );

    final list = response.data as List;
    return list.map((e) => CryptoModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}
