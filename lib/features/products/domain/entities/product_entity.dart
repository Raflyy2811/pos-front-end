class ProductEntity {
  final String id;
  final String sku;
  final String name;
  final String? description;
  final String? barcode;
  final double price;
  final double costPrice;
  final int stock;
  final int minStock;
  final String unit;
  final bool isActive;
  final String categoryId;
  final String? categoryName;
  final String? categoryColor;
  final String? categoryIcon;

  const ProductEntity({
    required this.id,
    required this.sku,
    required this.name,
    this.description,
    this.barcode,
    required this.price,
    required this.costPrice,
    required this.stock,
    required this.minStock,
    required this.unit,
    required this.isActive,
    required this.categoryId,
    this.categoryName,
    this.categoryColor,
    this.categoryIcon,
  });

  bool get isLowStock => stock <= minStock;
  bool get isOutOfStock => stock <= 0;
  double get margin => price > 0 ? ((price - costPrice) / price) * 100 : 0;
}
