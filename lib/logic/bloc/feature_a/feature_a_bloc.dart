import 'package:flutter_application_1/logic/bloc/feature_a/feature_a_event.dart';
import 'package:flutter_application_1/logic/bloc/feature_a/feature_a_state.dart';
import 'package:flutter_application_1/model/value.dart';
import 'package:flutter_application_1/model/variant_value_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class VariantsBloc extends Bloc<VariantsEvent, VariantsState> {
  VariantsBloc() : super(VariantsState()) {
    on<AddOption>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options)
        ..add(VariantOption(name: "", values: []));
      emit(state.copyWith(options: newOptions));
    });

    on<DeleteOption>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options)
        ..removeAt(event.index);
      emit(state.copyWith(options: newOptions));
    });

    on<UpdateOptionName>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      newOptions[event.index] =
          newOptions[event.index].copyWith(name: event.name);
      emit(state.copyWith(options: newOptions));
    });

    on<AddValue>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values)
        ..add(VariantValue(value: ""));
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });

    on<DeleteValue>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values)
        ..removeAt(event.valueIndex);
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });

    on<UpdateValue>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values);
      values[event.valueIndex] = event.value;
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });

    on<UpdatePrice>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values);
      values[event.valueIndex] =
          values[event.valueIndex].copyWith(price: event.price);
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });

    on<UpdateAvailable>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values);
      values[event.valueIndex] =
          values[event.valueIndex].copyWith(available: event.available);
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });

    on<UpdateImage>((event, emit) {
      final newOptions = List<VariantOption>.from(state.options);
      final values = List<VariantValue>.from(newOptions[event.optionIndex].values);
      values[event.valueIndex] =
          values[event.valueIndex].copyWith(imagePath: event.imagePath);
      newOptions[event.optionIndex] =
          newOptions[event.optionIndex].copyWith(values: values);
      emit(state.copyWith(options: newOptions));
    });
  }
}
