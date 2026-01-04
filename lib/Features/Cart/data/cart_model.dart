class CartModel {
  final String title;
  final int id;
  final String price; // سعر الوحدة (price)
  final String totalPrice; // السعر الإجمالي للعنصر (total)
  final String thumbnail; // رابط الصورة (thumbnail)
  final String quantity; // الكمية (quantity)

  CartModel({
    required this.id,
    required this.title,
    required this.price,
    required this.totalPrice,
    required this.thumbnail,
    required this.quantity,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    String thumbnailUrl = json['thumbnail']?.toString() ?? '';

    final dynamic priceValue = json['price'];
    String priceString = (priceValue is num)
        ? priceValue.toStringAsFixed(2)
        : '0.00';

    final dynamic totalValue = json['total'];
    String totalString = (totalValue is num)
        ? totalValue.toStringAsFixed(2)
        : '0.00';
    
    final dynamic quantityValue = json['quantity'];
    String quantityString = (quantityValue is num)
        ? quantityValue.toString()
        : '1'; 

    return CartModel(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      title: json['title'] ?? '',
      price: priceString,
      totalPrice: totalString, 
      thumbnail: thumbnailUrl, 
      quantity: quantityString, 
    );
  }
}
