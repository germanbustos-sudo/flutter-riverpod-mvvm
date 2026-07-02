import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifiers/crypto_list_notifier.dart';

class CryptoListScreen extends ConsumerWidget {
  const CryptoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cryptoListAsync = ref.watch(cryptoListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Crypto Tracker')),
      body: cryptoListAsync.when(
        data: (cryptos) => ListView.builder(
          itemCount: cryptos.length,
          itemBuilder: (context, index) {
            final crypto = cryptos[index];
            return ListTile(
              leading: Text(crypto.symbol.toUpperCase()),
              title: Text(crypto.name),
              subtitle: Text('\$${crypto.currentPrice.toStringAsFixed(2)}'),
              trailing: Text(
                '${crypto.priceChange24h.toStringAsFixed(2)}%',
                style: TextStyle(
                  color: crypto.priceChange24h >= 0 ? Colors.green : Colors.red,
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
