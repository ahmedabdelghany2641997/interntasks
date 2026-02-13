class SilverModel {
  final String? name;
  final String? symbol;
  final String? updatedAt;
  final String? updatedAtReadable;
  final num? price;

  SilverModel({
    this.name,
    this.symbol,
    this.updatedAt,
    this.updatedAtReadable,
    this.price,
  });

  factory SilverModel.fromJson(Map<String, dynamic> json) {
    return SilverModel(
      name: json["name"],
      price: json["price"],
      symbol: json["symbol"],
      updatedAtReadable: json["updatedAtReadable"],
      updatedAt: json["updatedAt"],
    );
  }
}
