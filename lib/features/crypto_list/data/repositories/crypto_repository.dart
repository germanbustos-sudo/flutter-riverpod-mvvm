import '../models/crypto_model.dart';

abstract class CryptoRepository {
  Future<List<CryptoModel>> fetchTopCryptos();
}
