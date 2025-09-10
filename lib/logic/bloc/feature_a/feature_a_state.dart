import 'package:flutter_application_1/model/value.dart';


class VariantsState {
  final List<VariantOption> options;

  VariantsState({this.options = const []});

  VariantsState copyWith({List<VariantOption>? options}) {
    return VariantsState(
      options: options ?? this.options,
    );
  }
}
