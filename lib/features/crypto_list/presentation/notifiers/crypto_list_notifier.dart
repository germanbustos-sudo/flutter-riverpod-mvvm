import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/crypto_model.dart';
import '../../data/repositories/crypto_repository.dart';

part 'crypto_list_notifier.g.dart';

@riverpod
class CryptoList extends _$CryptoList {
  @override
  Future<List<CryptoModel>> build() async {
    final repository = ref.watch(cryptoRepositoryProvider);
    return repository.fetchCryptoList();
  }
}

@riverpod
CryptoRepository cryptoRepository(CryptoRepositoryRef ref) {
  return CryptoRepository(ref.watch(dioProvider));
}

@riverpod
Dio dio(DioRef ref) {
  return Dio(BaseOptions(baseUrl: 'https://api.coingecko.com/api/v3'));
}
