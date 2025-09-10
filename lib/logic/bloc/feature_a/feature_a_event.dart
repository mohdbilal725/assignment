import 'package:flutter_application_1/model/variant_value_model.dart';



abstract class VariantsEvent {}

class AddOption extends VariantsEvent {}

class DeleteOption extends VariantsEvent {
  final int index;
  DeleteOption(this.index);
}

class UpdateOptionName extends VariantsEvent {
  final int index;
  final String name;
  UpdateOptionName(this.index, this.name);
}

class AddValue extends VariantsEvent {
  final int optionIndex;
  AddValue(this.optionIndex);
}

class DeleteValue extends VariantsEvent {
  final int optionIndex;
  final int valueIndex;
  DeleteValue(this.optionIndex, this.valueIndex);
}

class UpdateValue extends VariantsEvent {
  final int optionIndex;
  final int valueIndex;
  final VariantValue value;
  UpdateValue(this.optionIndex, this.valueIndex, this.value);
}

class UpdatePrice extends VariantsEvent {
  final int optionIndex;
  final int valueIndex;
  final double price;
  UpdatePrice(this.optionIndex, this.valueIndex, this.price);
}

class UpdateAvailable extends VariantsEvent {
  final int optionIndex;
  final int valueIndex;
  final int available;
  UpdateAvailable(this.optionIndex, this.valueIndex, this.available);
}

class UpdateImage extends VariantsEvent {
  final int optionIndex;
  final int valueIndex;
  final String imagePath;
  UpdateImage(this.optionIndex, this.valueIndex, this.imagePath);
}
