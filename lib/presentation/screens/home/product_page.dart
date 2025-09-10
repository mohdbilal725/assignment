import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/logic/bloc/feature_a/feature_a_bloc.dart';
import 'package:flutter_application_1/logic/bloc/feature_a/feature_a_event.dart';
import 'package:flutter_application_1/logic/bloc/feature_a/feature_a_state.dart';
import 'package:flutter_application_1/model/value.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';



class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VariantsBloc(),
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
         appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          title: const Text("Add product", style: TextStyle(color: Colors.black87)),
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
        body: BlocBuilder<VariantsBloc, VariantsState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Each option card
                  for (int i = 0; i < state.options.length; i++)
                    _buildOptionCard(context, i, state),

                  const SizedBox(height: 12),

                  // Add another option
              Card(
  child: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title "Variants"
        const Text(
          "Variants",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16), // Add some spacing
        
        // Button
        OutlinedButton.icon(
          onPressed: () {
            context.read<VariantsBloc>().add(AddOption());
          },
          icon: const Icon(Icons.add_circle_outline),
          label: const Text("Add another option"),
        ),
      ],
    ),
  ),
),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildOptionCard(BuildContext context, int i, VariantsState state) {
    final option = state.options[i];

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Option name field
            TextField(
              decoration: const InputDecoration(
                labelText: "Option name",
                border: OutlineInputBorder(),
              ),
              controller: TextEditingController(text: option.name),
              onChanged: (val) {
                context.read<VariantsBloc>().add(UpdateOptionName(i, val));
              },
            ),
            const SizedBox(height: 16),

            // Option values section
            const Text("Option values",
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            for (int j = 0; j < option.values.length; j++) ...[
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        hintText: "Enter value",
                        border: OutlineInputBorder(),
                      ),
                      controller:
                          TextEditingController(text: option.values[j].value),
                      onChanged: (val) {
                        context.read<VariantsBloc>().add(UpdateValue(
                              i,
                              j,
                              option.values[j].copyWith(value: val),
                            ));
                      },
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<VariantsBloc>().add(DeleteValue(i, j));
                    },
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],

            TextButton.icon(
              onPressed: () =>
                  context.read<VariantsBloc>().add(AddValue(i)),
              icon: const Icon(Icons.add),
              label: const Text("Add another value"),
            ),

            const SizedBox(height: 16),

            // Variant table for price, available, and image
            _buildVariantTable(context, i, option),

            const SizedBox(height: 12),

            // Action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () =>
                      context.read<VariantsBloc>().add(DeleteOption(i)),
                  child: const Text("Delete",
                      style: TextStyle(color: Colors.red)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    FocusScope.of(context).unfocus();
                  },
                  child: const Text("Done"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVariantTable(
      BuildContext context, int optionIndex, VariantOption option) {
    if (option.values.isEmpty) return const SizedBox.shrink();

int totalAvailable = option.values.fold<int>(
  0,
  (sum, v) => sum + v.available,
);


    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              // Header row
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  border: Border(
                      bottom: BorderSide(color: Colors.grey.shade300)),
                ),
                child: Row(
                  children: const [
                    Expanded(flex: 2, child: Text("Variant")),
                    Expanded(flex: 2, child: Text("Price")),
                    Expanded(flex: 1, child: Text("Available")),
                  ],
                ),
              ),

              // Rows for each value
              for (int j = 0; j < option.values.length; j++)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  child: Row(
                    children: [
                      // Image + Variant name
                      Expanded(
                        flex: 2,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                final picker = ImagePicker();
                                final pickedFile = await picker.pickImage(
                                    source: ImageSource.gallery);

                                if (pickedFile != null) {
                                  context.read<VariantsBloc>().add(
                                        UpdateImage(
                                            optionIndex, j, pickedFile.path),
                                      );
                                }
                              },
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: Colors.grey.shade300),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: option.values[j].imagePath != null
                                    ? ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(6),
                                        child: Image.file(
                                          File(option.values[j].imagePath!),
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : const Icon(Icons.image_outlined,
                                        size: 20, color: Colors.grey),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(option.values[j].value),
                          ],
                        ),
                      ),

                      // Price input
                      Expanded(
                        flex: 2,
                        child: TextField(
                          keyboardType:
                              const TextInputType.numberWithOptions(
                                  decimal: true),
                          decoration: const InputDecoration(
                            prefixText: "₹ ",
                            border: OutlineInputBorder(),
                          ),
                          controller: TextEditingController(
                              text: option.values[j].price.toStringAsFixed(2)),
                          onChanged: (val) {
                            final price = double.tryParse(val) ?? 0.0;
                            context.read<VariantsBloc>().add(
                                  UpdatePrice(optionIndex, j, price),
                                );
                          },
                        ),
                      ),

                      const SizedBox(width: 12),

                      // Available input
                      Expanded(
                        flex: 1,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          controller: TextEditingController(
                              text: option.values[j].available.toString()),
                          onChanged: (val) {
                            final available = int.tryParse(val) ?? 0;
                            context.read<VariantsBloc>().add(
                                  UpdateAvailable(optionIndex, j, available),
                                );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),

        // Total inventory line
        Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            "Total inventory at Shop location: $totalAvailable available",
            style: const TextStyle(color: Colors.black87),
          ),
        ),
      ],
    );
  }
}
