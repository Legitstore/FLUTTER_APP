import 'dart:io';

import 'package:e_commerce_app/Widgets/my_button.dart';
import 'package:e_commerce_app/Widgets/show_snackbar.dart';
import 'package:e_commerce_app/views/Role_based_login/Admin/Controler/add_items_controler.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AddItems extends ConsumerWidget {
  AddItems({super.key});

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _sizeController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _discountPercentageController =
      TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addItemProvider);
    final notifier = ref.read(addItemProvider.notifier);

    // if (state.categories.isEmpty) {
    //   return const CircularProgressIndicator(); // show loader until data arrives
    // }

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Add New Items")),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    border: Border.all(),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: state.imagePath != null
                      ? ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(10),
                          child: Image.file(
                            File(state.imagePath!),
                            fit: BoxFit.cover,
                          ),
                        )
                      : state.isLoading
                      ? CircularProgressIndicator()
                      : GestureDetector(
                          onTap: notifier.pickImage,
                          child: Icon(Icons.camera_alt, size: 30),
                        ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),

              SizedBox(height: 10),
              TextField(
                controller: _priceController,
                decoration: InputDecoration(
                  labelText: "Price",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),

              DropdownButtonFormField<String>(
                initialValue: state.selectedCategory,
                decoration: InputDecoration(
                  labelText: "Select Category",
                  border: OutlineInputBorder(),
                ),
                onChanged: notifier.setSelectedCategory,
                items: state.categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
              ),

              SizedBox(height: 10),
              TextField(
                controller: _sizeController,
                decoration: InputDecoration(
                  labelText: "Size (coma separated)",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  notifier.addSize(value);
                  _sizeController.clear();
                },
              ),
              Wrap(
                spacing: 8,
                children: state.sizes
                    .map(
                      (size) => Chip(
                        onDeleted: () => notifier.removeSize(size),
                        label: Text(size),
                      ),
                    )
                    .toList(),
              ),

              SizedBox(height: 10),
              TextField(
                controller: _colorController,
                decoration: InputDecoration(
                  labelText: "Color (coma separated)",
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (value) {
                  notifier.addColor(value);
                  _colorController.clear();
                },
              ),
              Wrap(
                spacing: 8,
                children: state.colors
                    .map(
                      (color) => Chip(
                        onDeleted: () => notifier.removeColor(color),
                        label: Text(color),
                      ),
                    )
                    .toList(),
              ),

              Row(
                children: [
                  Checkbox(
                    value: state.isDiscounted,
                    onChanged: notifier.toggleDiscount,
                  ),

                  Text("Apply Discount"),
                ],
              ),
              // SizedBox(height: 10),
              if (state.isDiscounted)
                Column(
                  children: [
                    TextField(
                      controller: _discountPercentageController,
                      decoration: InputDecoration(
                        labelText: "Discount Percentage (%)",
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: (value) {
                        notifier.setDiscountedPercentage(value);
                        _discountPercentageController.clear();
                      },
                    ),
                  ],
                ),

              SizedBox(height: 10),
              state.isLoading
                  ? Center(child: CircularProgressIndicator())
                  : Center(
                      child: MyButton(
                        onTapped: () async {
                          try {
                            await notifier.uploadAndSaveItem(
                              _nameController.text,
                              _priceController.text,
                            );
                            showSnackBar(context, "Item added successfully!");
                            Navigator.of(context).pop();
                          } catch (e) {
                            showSnackBar(context, "Error: $e)");
                          }
                        },
                        buttonText: "Save Item",
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
