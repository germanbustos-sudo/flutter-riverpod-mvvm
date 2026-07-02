import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/crypto_model.dart';
import '../notifiers/crypto_list_notifier.dart';

part 'crypto_list_viewmodel.g.dart';

@riverpod
class CryptoListViewModel extends _$CryptoListViewModel {

  @override
  Future<List<CryptoModel>> build() async {
    final repository = ref.watch(cryptoRepositoryProvider);
    return repository.fetchTopCryptos();
  }

  Future<void> refreshCryptoList() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => build());
  }
}
