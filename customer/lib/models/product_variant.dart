class ProductVariant {
  final int id;
  final String name;
  final double price;
  final double mrp;
  final int stock;
  final bool isDefault;

  const ProductVariant({
    required this.id,
    required this.name,
    required this.price,
    this.mrp = 0,
    this.stock = 0,
    this.isDefault = false,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> j) => ProductVariant(
        id: j['id'] is int ? j['id'] : int.tryParse('${j['id']}') ?? 0,
        name: j['name'] ?? '',
        price: double.tryParse('${j['price']}') ?? 0,
        mrp: double.tryParse('${j['mrp']}') ?? 0,
        stock: j['stock'] is int ? j['stock'] : int.tryParse('${j['stock']}') ?? 0,
        isDefault: j['is_default'] == 1 || j['is_default'] == true,
      );
}
