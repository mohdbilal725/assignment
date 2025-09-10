import 'package:flutter_application_1/model/variant_value_model.dart';



class VariantOption {
  final String name;
  final List<VariantValue> values;

  VariantOption({required this.name, this.values = const []});

  VariantOption copyWith({
    String? name,
    List<VariantValue>? values,
  }) {
    return VariantOption(
      name: name ?? this.name,
      values: values ?? this.values,
    );
  }
}

