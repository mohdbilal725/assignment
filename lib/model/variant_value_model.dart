class VariantValue {
  final String value;
  final double price;
  final int available;
  final String? imagePath;

  VariantValue({
    required this.value,
    this.price = 0.0,
    this.available = 0,
    this.imagePath,
  });

  VariantValue copyWith({
    String? value,
    double? price,
    int? available,
    String? imagePath,
  }) {
    return VariantValue(
      value: value ?? this.value,
      price: price ?? this.price,
      available: available ?? this.available,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
