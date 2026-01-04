class CartSummaryModel {
  final double total;
  final double discountedTotal;
  final int totalQuantity;

  CartSummaryModel({
    required this.total,
    required this.discountedTotal,
    required this.totalQuantity,
  });

  factory CartSummaryModel.fromJson(Map<String, dynamic> json) {
    return CartSummaryModel(
      total: (json['discountedTotal'] as num?)?.toDouble() ?? 0.0,
      discountedTotal: (json['total'] as num?)?.toDouble() ?? 0.0,
      totalQuantity: (json['totalQuantity'] as int?) ?? 0,
    );
  }
}