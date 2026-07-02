class CryptoModel {
  final String id;
  final String symbol;
  final String name;
  final double currentPrice;
  final double priceChange24h;

  const CryptoModel({
    required this.id,
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.priceChange24h,
  });

  factory CryptoModel.fromJson(Map<String, dynamic> json) {
    return CryptoModel(
      id: json['id'] as String,
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      currentPrice: (json['current_price'] as num).toDouble(),
      priceChange24h: (json['price_change_percentage_24h'] as num).toDouble(),
    );
  }
}
