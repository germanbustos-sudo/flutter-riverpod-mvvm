class CryptoModel {
  final String id;
  final String name;
  final String symbol;
  final double priceUsd;
  final double percentChange24h;

  const CryptoModel({
    required this.id,
    required this.name,
    required this.symbol,
    required this.priceUsd,
    required this.percentChange24h,
  });

  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      id: json['id'] as String,
      name: json['name'] as String,
      symbol: json['symbol'] as String,
      priceUsd: (json['current_price'] as num).toDouble(),
      percentChange24h: (json['price_change_percentage_24h'] as num).toDouble(),
    );
  }
}
