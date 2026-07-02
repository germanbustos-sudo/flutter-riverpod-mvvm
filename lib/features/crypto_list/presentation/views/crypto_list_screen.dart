import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/crypto_list_viewmodel.dart';

class CryptoListScreen extends ConsumerWidget {
  const CryptoListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cryptoListAsync = ref.watch(cryptoListViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Crypto Vizualizer')),
      body: cryptoListAsync.when(
        data: (cryptos) => RefreshIndicator(
          onRefresh: () =>
              ref.read(cryptoListViewModelProvider.notifier).refreshCryptoList(),
          child: ListView.builder(
            itemCount: cryptos.length,
            itemBuilder: (context, index) {
              final crypto = cryptos[index];
              final trendColor =
                  crypto.percentChange24h >= 0 ? Colors.green : Colors.red;
              return ListTile(
                leading: CircleAvatar(
                  child: Text(crypto.symbol[0].toUpperCase()),
                ),
                title: Text(crypto.name),
                subtitle: Text(
                  '\$${crypto.priceUsd.toStringAsFixed(2)} usd',
                ),
                trailing: Text(
                  '${crypto.percentChange24h.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: trendColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Error al cargar las criptomonedas',
                  style: Theme.of(context).textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  '$error',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => ref
                      .read(cryptoListViewModelProvider.notifier)
                      .refreshCryptoList(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
