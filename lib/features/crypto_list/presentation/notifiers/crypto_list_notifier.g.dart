// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crypto_list_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$cryptoRepositoryHash() => r'1409584283d51ef8c5391acdd1535f1425549cd7';

/// See also [cryptoRepository].
@ProviderFor(cryptoRepository)
final cryptoRepositoryProvider = AutoDisposeProvider<CryptoRepository>.internal(
  cryptoRepository,
  name: r'cryptoRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$cryptoRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CryptoRepositoryRef = AutoDisposeProviderRef<CryptoRepository>;
String _$dioHash() => r'35464ff4b9547c2a68e38173fb6458221a6aba07';

/// See also [dio].
@ProviderFor(dio)
final dioProvider = AutoDisposeProvider<Dio>.internal(
  dio,
  name: r'dioProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dioHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DioRef = AutoDisposeProviderRef<Dio>;
String _$cryptoListHash() => r'2a897cb98679d82c84ef624d561314a759666a3e';

/// See also [CryptoList].
@ProviderFor(CryptoList)
final cryptoListProvider =
    AutoDisposeAsyncNotifierProvider<CryptoList, List<CryptoModel>>.internal(
      CryptoList.new,
      name: r'cryptoListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$cryptoListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CryptoList = AutoDisposeAsyncNotifier<List<CryptoModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
