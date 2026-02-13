class GoldModel {
  final String? name;
  final String? symbol;
  final String? updatedAt;
  final String? updatedAtReadable;
  final num? price;

  GoldModel({
    this.name,
    this.symbol,
    this.updatedAt,
    this.updatedAtReadable,
    this.price,
  });

  factory GoldModel.fromJson(Map<String, dynamic> json) {
    return GoldModel(
      name: json["name"],
      price: json["price"],
      symbol: json["symbol"],
      updatedAtReadable: json["updatedAtReadable"],
      updatedAt: json["updatedAt"],
    );
  }
}
